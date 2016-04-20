From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: fix NixOS build, build with lzma from nix, update homepage url
Date: Wed, 20 Apr 2016 05:44:29 +0000
Message-ID: <14843.patch.f2200369e511@nixpkgs.nixlore.dev>
In-Reply-To: <14843@nixpkgs.nixlore.dev>
References: <14843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14843/commits/f2200369e511e9818cde1446056ab8013eaf3606
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/root/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 9795604bab14..583ba397487c 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, fetchpatch, cmake, pkgconfig, python
-, libX11, libXpm, libXft, libXext, zlib }:
+, libX11, libXpm, libXft, libXext, zlib, lzma }:
 
 stdenv.mkDerivation rec {
   name = "root-${version}";
@@ -10,14 +10,17 @@ stdenv.mkDerivation rec {
     sha256 = "0f58dg83aqhggkxmimsfkd1qyni2vhmykq4qa89cz6jr9p73i1vm";
   };
 
-  buildInputs = [ cmake pkgconfig python libX11 libXpm libXft libXext zlib ];
+  buildInputs = [ cmake pkgconfig python libX11 libXpm libXft libXext zlib lzma ];
 
-  cmakeFlags = "-Drpath=ON";
+  cmakeFlags = [
+    "-Drpath=ON"
+  ]
+  ++ stdenv.lib.optional (stdenv.cc.libc != null) "-DC_INCLUDE_DIRS=${stdenv.cc.libc}/include";
 
   enableParallelBuilding = true;
 
   meta = {
-    homepage = "http://root.cern.ch/drupal/";
+    homepage = "https://root.cern.ch/";
     description = "A data analysis framework";
     platforms = stdenv.lib.platforms.linux;
   };
