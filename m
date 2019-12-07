From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geos: 3.7.3 -> 3.8.0
Date: Sat, 07 Dec 2019 15:49:22 +0000
Message-ID: <71607.c562862346@nixpkgs.nixlore.dev>
In-Reply-To: <71607@nixpkgs.nixlore.dev>
References: <71607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71607#issuecomment-562862346
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.osgeo.org/gitea/geos/geos/src/branch/master/NEWS

seems to break: python37Packages.shapely

Result of `nix-review pr 71607` [1](https://github.com/Mic92/nix-review)

  11 package are marked as broken and were skipped:
- gazebo (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - gazebo-headless (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - gazeboSimulator.gazebo6 (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - gazeboSimulator.gazebo6-headless (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - gazeboSimulator.gazebo7 (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - gazeboSimulator.gazebo7-headless (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - gplates (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - openspace (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.aplpy (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.geopandas (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.osmnx (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)

  21 package failed to build:
- cura (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - curaLulzbot (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - mysql-workbench (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.cartopy (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.descartes (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.geoalchemy2 (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.geopandas (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.shapely (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.aplpy (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.cartopy (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.descartes (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.geoalchemy2 (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.geopandas (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.osmnx (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.shapely (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.uranium (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.cartopy (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.descartes (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.geoalchemy2 (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.shapely (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.uranium (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)

  37 package were build:
- gdal (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - gdal_1_11 (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - gdal_2 (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - geos (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - grass (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - libLAS (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - libspatialite (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - mapnik (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - merkaartor (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - openorienteering-mapper (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - postgresqlPackages.postgis (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.basemap (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.fiona (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.pyspread (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.python-mapnik (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.rasterio (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.tilestache (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python27Packages.worldengine (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.basemap (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.fiona (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.gdal (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.python-mapnik (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python37Packages.rasterio (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - worldengine-cli (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.basemap (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.fiona (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.gdal (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.python-mapnik (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.rasterio (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - python38Packages.worldengine (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - qgis (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - qgis-unwrapped (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - qlandkartegt (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - qmapshack (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - readosm (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - saga (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
  - spatialite_tools (postgresql11Packages.postgis ,python27Packages.gdal ,python37Packages.worldengine)
