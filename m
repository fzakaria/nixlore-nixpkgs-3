From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geos: 3.7.3 -> 3.8.0
Date: Tue, 31 Mar 2020 08:36:08 +0000
Message-ID: <71607.c606481938@nixpkgs.nixlore.dev>
In-Reply-To: <71607@nixpkgs.nixlore.dev>
References: <71607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71607#issuecomment-606481938
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `LC_ALL=C.utf8 nix run nixpkgs.nix-review -c nix-review pr 71607`

terminal output (click to expand)
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/71607/head:refs/nixpkgs-review/1
remote: Enumerating objects: 870, done.
remote: Counting objects: 100% (870/870), done.
remote: Compressing objects: 100% (47/47), done.
remote: Total 1473 (delta 837), reused 834 (delta 817), pack-reused 603
Receiving objects: 100% (1473/1473), 883.16 KiB | 1.83 MiB/s, done.
Resolving deltas: 100% (1034/1034), completed with 387 local objects.
From https://github.com/NixOS/nixpkgs
   9344204b92b..8ef96116456  master     -> refs/nixpkgs-review/0
$ git worktree add /home/das-g/.cache/nixpkgs-review/pr-71607-1/nixpkgs 8ef96116456236d5b94480ac084454058d18bb5e
Preparing worktree (detached HEAD 8ef96116456)
Updating files: 100% (21348/21348), done.
HEAD is now at 8ef96116456 nix-script: 2015-09-22 -> 2020-03-23
$ git merge --no-commit 6937213e4a6fb52bfb791b3a63ebbc27a9ff967b
warning: inexact rename detection was skipped due to too many files.
warning: you may want to set your merge.renamelimit variable to at least 1994 and retry the command.
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/das-g/.cache/nixpkgs-review/pr-71607-1/build.nix
[37 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/71607
12 package marked as broken and skipped:
gazebo gazebo-headless gazeboSimulator.gazebo6 gazeboSimulator.gazebo6-headless gazeboSimulator.gazebo7 gazeboSimulator.gazebo7-headless gplates openspace python27Packages.basemap python27Packages.cartopy python27Packages.geopandas python27Packages.pyspread

64 package built:
apache-airflow buku cura curaLulzbot gdal gdal_1_11 gdal_2 geos grass libLAS libspatialite mapnik merkaartor mysql-workbench openorienteering-mapper perl528Packages.Tirex perl530Packages.Tirex postgresqlPackages.postgis python27Packages.descartes python27Packages.fiona python27Packages.flask-admin python27Packages.gdal python27Packages.geoalchemy2 python27Packages.labelbox python27Packages.python-mapnik python27Packages.rasterio python27Packages.shapely python27Packages.tilestache python27Packages.worldengine python37Packages.aplpy python37Packages.basemap python37Packages.cartopy python37Packages.descartes python37Packages.fiona python37Packages.flask-admin python37Packages.geoalchemy2 python37Packages.geopandas python37Packages.labelbox python37Packages.osmnx python37Packages.python-mapnik python37Packages.rasterio python37Packages.shapely python37Packages.uranium worldengine-cli python38Packages.basemap python38Packages.cartopy python38Packages.descartes python38Packages.fiona python38Packages.flask-admin python38Packages.gdal python38Packages.geoalchemy2 python38Packages.labelbox python38Packages.python-mapnik python38Packages.rasterio python38Packages.shapely python38Packages.uranium python38Packages.worldengine qgis qgis-unwrapped qlandkartegt qmapshack readosm saga spatialite_tools

$ nix-shell /home/das-g/.cache/nixpkgs-review/pr-71607-1/shell.nix
```
12 package marked as broken and skipped (click to expand):
* `gazebo`
 * `gazebo-headless`
 * `gazeboSimulator.gazebo6`
 * `gazeboSimulator.gazebo6-headless`
 * `gazeboSimulator.gazebo7`
 * `gazeboSimulator.gazebo7-headless`
 * `gplates`
 * `openspace`
 * `python27Packages.basemap`
 * `python27Packages.cartopy`
 * `python27Packages.geopandas`
 * `python27Packages.pyspread`

64 package built (click to expand):
* `apache-airflow`
 * `buku`
 * `cura`
 * `curaLulzbot`
 * `gdal`
 * `gdal_1_11`
 * `gdal_2`
 * `geos`
 * `grass`
 * `libLAS`
 * `libspatialite`
 * `mapnik`
 * `merkaartor`
 * `mysql-workbench`
 * `openorienteering-mapper`
 * `perl528Packages.Tirex`
 * `perl530Packages.Tirex`
 * `postgresqlPackages.postgis`
 * `python27Packages.descartes`
 * `python27Packages.fiona`
 * `python27Packages.flask-admin`
 * `python27Packages.gdal`
 * `python27Packages.geoalchemy2`
 * `python27Packages.labelbox`
 * `python27Packages.python-mapnik`
 * `python27Packages.rasterio`
 * `python27Packages.shapely`
 * `python27Packages.tilestache`
 * `python27Packages.worldengine`
 * `python37Packages.aplpy`
 * `python37Packages.basemap`
 * `python37Packages.cartopy`
 * `python37Packages.descartes`
 * `python37Packages.fiona`
 * `python37Packages.flask-admin`
 * `python37Packages.geoalchemy2`
 * `python37Packages.geopandas`
 * `python37Packages.labelbox`
 * `python37Packages.osmnx`
 * `python37Packages.python-mapnik`
 * `python37Packages.rasterio`
 * `python37Packages.shapely`
 * `python37Packages.uranium`
 * `worldengine-cli`
 * `python38Packages.basemap`
 * `python38Packages.cartopy`
 * `python38Packages.descartes`
 * `python38Packages.fiona`
 * `python38Packages.flask-admin`
 * `python38Packages.gdal`
 * `python38Packages.geoalchemy2`
 * `python38Packages.labelbox`
 * `python38Packages.python-mapnik`
 * `python38Packages.rasterio`
 * `python38Packages.shapely`
 * `python38Packages.uranium`
 * `python38Packages.worldengine`
 * `qgis`
 * `qgis-unwrapped`
 * `qlandkartegt`
 * `qmapshack`
 * `readosm`
 * `saga`
 * `spatialite_tools`
