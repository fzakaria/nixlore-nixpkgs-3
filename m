From: "o1lo01ol1o" <tim.pierson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libgeotiff 1.4.3 -> 1.5.1
Date: Fri, 14 Jun 2019 17:46:05 +0000
Message-ID: <63134.patch.6ad510ebc09a@nixpkgs.nixlore.dev>
In-Reply-To: <63134@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134/commits/6ad510ebc09aab8c63cb679a204f10b1d3d0fe16
X-GitHub-Login: o1lo01ol1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgeotiff/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libgeotiff/default.nix b/pkgs/development/libraries/libgeotiff/default.nix
index 33b9e7830e71..8d545239e722 100644
--- a/pkgs/development/libraries/libgeotiff/default.nix
+++ b/pkgs/development/libraries/libgeotiff/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, libtiff, libjpeg, proj, zlib}:
 
 stdenv.mkDerivation rec {
-  version = "1.4.3";
+  version = "1.5.1";
   name = "libgeotiff-${version}";
 
   src = fetchurl {
-    url = "https://download.osgeo.org/geotiff/libgeotiff/${name}.tar.gz";
-    sha256 = "0rbjqixi4c8yz19larlzq6jda0px2gpmpp9c52cyhplbjsdhsldq";
+    url = "https://github.com/OSGeo/libgeotiff/releases/download/${version}/${name}.tar.gz";
+    sha256 = "0b31mlzcv5b1y7jdvb7p0pa3xradrg3x5g32ym911lbhq4rrgsgr";
   };
 
   configureFlags = [
@@ -15,8 +15,6 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [ libtiff proj ];
 
-  hardeningDisable = [ "format" ];
-
   meta = {
     description = "Library implementing attempt to create a tiff based interchange format for georeferenced raster imagery";
     homepage = https://github.com/OSGeo/libgeotiff;
