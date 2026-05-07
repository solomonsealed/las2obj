FROM python:3.10

WORKDIR /notebook

# All geo packages (rasterio, shapely, pyproj, geopandas) ship manylinux
# pre-built wheels that bundle their own compiled libraries — no apt deps needed.
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Jupyter config: no token/password, listen on all interfaces
RUN jupyter lab --generate-config && \
    echo "c.ServerApp.token = ''"           >> /root/.jupyter/jupyter_lab_config.py && \
    echo "c.ServerApp.password = ''"        >> /root/.jupyter/jupyter_lab_config.py && \
    echo "c.ServerApp.allow_origin = '*'"   >> /root/.jupyter/jupyter_lab_config.py && \
    echo "c.ServerApp.ip = '0.0.0.0'"       >> /root/.jupyter/jupyter_lab_config.py && \
    echo "c.ServerApp.open_browser = False" >> /root/.jupyter/jupyter_lab_config.py

EXPOSE 8888

CMD ["jupyter", "lab", "--notebook-dir=/notebook", "--allow-root"]
