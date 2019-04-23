From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Tue, 23 Apr 2019 14:41:28 +0000
Message-ID: <59842.c485832623@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-485832623
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sources mentioned so far in [that mailing list thread](https://lists.osgeo.org/pipermail/qgis-developer/2019-April/thread.html#57103):
* dependencies of `python3-qgis` https://github.com/qgis/QGIS/blob/master/debian/control.in#L370
* `setup.hint` files of OSGeo4W's `qgis-full`: http://download.osgeo.org/osgeo4w/x86_64/release/qgis/
* packaged Python 3 modules of lutraconsulting's Mac OS installer: https://lutraconsulting.github.io/qgis-mac-packager/

Even taking into account that some of the latter might be build-only dependencies and that packaging granularity might be different, there seems to be quite some discrepancy:

| [`qgis` `Build-Depends:`](https://github.com/qgis/QGIS/blob/master/debian/control.in#L47-L62) | [`python3-qgis` `Depends:`](https://github.com/qgis/QGIS/blob/master/debian/control.in#L370-L398)      | OSGeo4W's [`qgis-full/setup.hint`](http://download.osgeo.org/osgeo4w/x86_64/release/qgis/qgis-full/setup.hint)  | "Used Python3 modules" of [lutraconsulting's MacOS packages of QGIS](https://lutraconsulting.github.io/qgis-mac-packager/) |
|-------------------------|--------------------------------|-------------------------|------------------------|
| python3-all-dev         |                                |                         |                        |
|                         |                                |                         | asn1crypto 0.24.0      |
|                         |                                |                         | attr 19.1.0            |
|                         |                                |                         | attrs 19.1.0           |
|                         |                                |                         | cairo                  |
|                         |                                |                         | certifi 2019.3.9       |
|                         |                                |                         | cffi 1.12.2            |
|                         |                                |                         | chardet 3.0.4          |
|                         |                                |                         | coverage 4.5.3         |
|                         |                                |                         | cryptography 2.6.1     |
|                         |                                |                         | Cython 0.29.6          |
|                         | python3-dateutil               | python3-python-dateutil | dateutil 2.8.0         |
|                         |                                |                         | decorator 4.4.0        |
|                         |                                |                         | descartes 1.1.0        |
| python3-dev             |                                |                         |                        |
|                         |                                |                         | ExifRead 2.1.2         |
|                         |                                | python3-exifread        | exifread 2.1.2         |
|                         |                                |                         | funcsigs 1.0.2         |
| python3-future          | python3-future                 | python3-future          | future 0.17.1          |
| python3-gdal            | python3-gdal1       |                         | GDAL 2.4.0             |
|                         |                                |                         | geos                   |
|                         |                                |                         | gi 3.32.0              |
|                         |                                |                         | git 2.1.11             |
|                         |                                |                         | gitdb 2.0.5            |
|                         |                                |                         | gitdb2 2.0.5           |
|                         |                                |                         | GitPython 2.1.11       |
|                         |                                |                         | h5py 2.9.0             |
|                         | python3-httplib2               | python3-httplib2        | httplib2 0.12.1        |
|                         |                                |                         | idna 2.8               |
|                         |                                |                         | ipython_genutils 0.2.0 |
|                         |                                |                         | Jinja2 2.10            |
|                         | python3-jinja2                 | python3-jinja2          | jinja2 2.10            |
|                         |                                |                         | jsonschema 3.0.1       |
|                         |                                |                         | jupyter_core 4.4.0     |
|                         |                                |                         | libfuturize            |
|                         |                                |                         | libpasteurize          |
|                         |                                |                         | lxml 4.3.3             |
|                         | python3-lxml                   |                         | MarkupSafe 1.1.1       |
|                         | python3-markupsafe             | python3-markupsafe      | markupsafe 1.1.1       |
|                         | python3-matplotlib1 | python3-matplotlib      | matplotlib 3.0.3       |
| python3-mock            |                                | python3-mock            | mock 2.0.0             |
|                         |                                |                         | mpl_toolkits           |
|                         |                                |                         | nbformat 4.4.0         |
|                         |                                | python3-networkx        | networkx 2.2           |
| python3-nose2           |                                | python3-nose2           | nose2 0.9.0            |
|                         |                                |                         | numpy 1.16.2           |
|                         |                                |                         | oauthlib 3.0.1         |
|                         |                                |                         | OpenSSL 19.0.0         |
|                         |                                |                         | osgeo 2.4.1            |
|                         |                                |                         | OWSLib 0.17.1          |
| python3-owslib          | python3-owslib                 |                         | owslib 0.17.1          |
|                         |                                |                         | palettable 3.1.1       |
|                         |                                |                         | pandas 0.24.2          |
|                         |                                |                         | past 0.17.1            |
|                         |                                |                         | pbr 5.1.3              |
|                         |                                | python3-pillow          |                        |
|                         |                                | python3-pip             | pip 19.0.3             |
|                         |                                |                         | pkg_resources          |
|                         | python3-plotly                 |                         | plotly 3.7.1           |
|                         |                                |                         | _plotly_utils          |
|                         |                                |                         | plotlywidget           |
|                         |                                |                         | ply 3.11               |
| python3-psycopg2        | python3-psycopg2               |                         | psycopg2 2.7.7         |
|                         |                                |                         | pubsub 4.0.3           |
|                         |                                |                         | pycairo 1.18.0         |
|                         |                                |                         | pycparser 2.19         |
|                         |                                |                         | Pygments 2.3.1         |
|                         | python3-pygments               | python3-pygments        | pygments 2.3.1         |
|                         |                                |                         | pygtkcompat            |
|                         |                                | python3-pyodbc          | pyodbc 4.0.26          |
|                         |                                |                         | pyOpenSSL 19.0.0       |
|                         |                                | python3-pyparsing       |                        |
|                         |                                | python3-pypiwin32       |                        |
|                         | python3-pyproj                 |                         | pyproj 2.1.2           |
|                         |                                |                         | Pypubsub 4.0.3         |
| python3-pyqt5           | python3-pyqt5                  |                         | PyQt5                  |
| python3-pyqt5.qsci      | python3-pyqt5.qsci             |                         |                        |
| python3-pyqt5.qtsql     | python3-pyqt5.qtsql            |                         |                        |
| python3-pyqt5.qtsvg     | python3-pyqt5.qtsvg            |                         |                        |
|                         | python3-pyqt5.qtwebkit         |                         |                        |
|                         | python3-requests               |                         |                        |
|                         |                                |                         | pyrsistent 0.14.11     |
|                         |                                |                         | pysal 2.0.0            |
|                         |                                |                         | python_dateutil 2.8.0  |
|                         |                                |                         | pytils 0.3             |
|                         |                                |                         | pytz 2018.9            |
|                         |                                |                         | pyximport              |
|                         |                                |                         | PyYAML 5.1             |
|                         |                                |                         | requests 2.21.0        |
|                         |                                |                         | retrying 1.3.3         |
|                         |                                | python3-scipy           | scipy 1.2.1            |
|                         |                                |                         | script                 |
|                         |                                |                         | seaborn 0.9.0          |
|                         |                                |                         | setuptools 40.8.0      |
|                         |                                |                         | Shapely 1.6.4.post2    |
|                         |                                | python3-shapely         | shapely 1.6.4.post2    |
|                         |                                | python3-simplejson      | simplejson 3.16.0      |
| python3-sip-dev         |                                |                         |                        |
| python3-sip             | python3-sip                    |                         |                        |
|                         | python3-six                    |                         | six 1.12.0             |
|                         |                                |                         | smmap 2.0.5            |
|                         |                                |                         | smmap2 2.0.5           |
| python3-termcolor       |                                |                         | termcolor 1.1.0        |
|                         |                                |                         | test 2.3.4.5           |
|                         |                                |                         | tools 0.1.9            |
|                         |                                |                         | traitlets 4.3.2        |
|                         | python3-tz                     | python3-pytz            |                        |
|                         |                                |                         | urllib3 1.24.1         |
|                         |                                |                         | wheel 0.33.1           |
|                         |                                |                         | xlrd 1.2.0             |
|                         |                                |                         | xlwt 1.3.0             |
| python3-yaml            | python3-yaml                   |                         | yaml 5.1               |
|                         |                                | python3-xlrd            |                        |
|                         |                                | python3-xlwt            |                        |

---

1 through `python3-qgis-common`

Maybe the list for the Mac OS installer includes transitive dependencies, too?
