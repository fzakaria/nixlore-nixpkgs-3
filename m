From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/83] grass: use wxGTK_3
Date: Thu, 12 Apr 2018 15:55:43 +0000
Message-ID: <38858.patch.3343296ab79e@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/3343296ab79e83cb916a816d08fda17782ad37c9
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/grass/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index b2404df8e56e..df237d3da5c1 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -1,20 +1,23 @@
 { stdenv, fetchurl, flex, bison, pkgconfig, zlib, libtiff, libpng, fftw
-, cairo, readline, ffmpeg, makeWrapper, wxGTK30, netcdf, blas
+, cairo, readline, ffmpeg, makeWrapper, wxGTK_3, netcdf, blas
 , proj, gdal, geos, sqlite, postgresql, mysql, python2Packages, libLAS
+, wrapGAppsHook
 }:
 
-stdenv.mkDerivation {
-  name = "grass-7.2.2";
+stdenv.mkDerivation rec {
+  name = "grass-${version}";
+  version = "7.2.2";
+
   src = fetchurl {
-    url = http://grass.osgeo.org/grass72/source/grass-7.2.2.tar.gz;
+    url = "http://grass.osgeo.org/grass72/source/${name}.tar.gz";
     sha256 = "0yzljbrxlqp4wbw08n1dvmm4vmwkg8glf1ff4xyh589r5ryb7gxv";
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo
-  readline ffmpeg makeWrapper wxGTK30 netcdf geos postgresql mysql.connector-c blas
+  buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo wrapGAppsHook
+  readline ffmpeg makeWrapper wxGTK_3 netcdf geos postgresql mysql.connector-c blas
   libLAS ]
-    ++ (with python2Packages; [ python dateutil wxPython30 numpy ]);
+    ++ (with python2Packages; [ python dateutil wxPython30_gtk3 numpy ]);
 
   # On Darwin the installer tries to symlink the help files into a system
   # directory
