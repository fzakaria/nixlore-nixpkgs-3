From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: disable python support on darwin
Date: Wed, 12 Oct 2016 08:49:20 +0000
Message-ID: <19474.patch.5368a7920c7d@nixpkgs.nixlore.dev>
In-Reply-To: <19474@nixpkgs.nixlore.dev>
References: <19474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19474/commits/5368a7920c7d714f41fcfc2234b89dd45919fba2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index d710c7357bc5..79d2b8941977 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -3,7 +3,8 @@
 , libpng
 , netcdf, hdf5 , curl
 , netcdfSupport ? true
- }:
+, pythonSupport ? !stdenv.isDarwin
+}:
 
 composableDerivation.composableDerivation {} (fixed: rec {
   version = "2.1.1";
@@ -33,7 +34,7 @@ composableDerivation.composableDerivation {} (fixed: rec {
     "--with-pg=${postgresql}/bin/pg_config"
     "--with-mysql=${mysql.lib.dev}/bin/mysql_config"
     "--with-geotiff=${libgeotiff}"
-    "--with-python"               # optional
+    "--with-python${if pythonSupport then "" else "=no"}"
     "--with-static-proj4=${proj}" # optional
     "--with-geos=${geos}/bin/geos-config"# optional
     (if netcdfSupport then "--with-netcdf=${netcdf}" else "")
@@ -60,6 +61,6 @@ composableDerivation.composableDerivation {} (fixed: rec {
     homepage = http://www.gdal.org/;
     license = stdenv.lib.licenses.mit;
     maintainers = [ stdenv.lib.maintainers.marcweber ];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 })
