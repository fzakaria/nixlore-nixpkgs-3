From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv3: darwin compatibility
Date: Wed, 05 Oct 2016 14:53:38 +0000
Message-ID: <19261.patch.7d97459faf2f@nixpkgs.nixlore.dev>
In-Reply-To: <19261@nixpkgs.nixlore.dev>
References: <19261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19261/commits/7d97459faf2fe5621ff2b5bb76f2dbb4a72aa325
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bulk of this change is the addition of darwin framework dependencies,
and that the 3rd party image format libraries all build from the OpenCV
source tree on darwin by default. We must manually prevent this, as
the in-tree OpenEXR library (at least) does not work properly.

The added bzip2 dependency when building contrib (a non-default option)
affects non-darwin systems, but is, I think, necessary for all
platforms.
---
 pkgs/development/libraries/opencv/3.x.nix | 31 +++++++++++++++++++----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index 6a89a672b2c2..5914935d5ca1 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchurl, fetchFromGitHub, cmake, pkgconfig, unzip
-, zlib
+{ lib, stdenv, fetchurl, fetchpatch, fetchFromGitHub, cmake, pkgconfig, unzip
+, zlib, bzip2
 , enableIpp ? false
 , enableContrib ? false
 , enablePython ? false, pythonPackages
@@ -14,6 +14,7 @@
 , enableFfmpeg ? false, ffmpeg
 , enableGStreamer ? false, gst_all_1
 , enableEigen ? false, eigen
+, darwin
 }:
 
 let
@@ -58,6 +59,8 @@ stdenv.mkDerivation rec {
       ''
         mkdir -p $(dirname ${ippicvArchive})
         ln -s ${ippicv}    ${ippicvArchive}
+      '' + lib.optionalString stdenv.isDarwin ''
+        sed -i "s|    INSTALL_NAME_DIR lib|    INSTALL_NAME_DIR $out/lib|" ./cmake/OpenCVModule.cmake
       '';
 
   buildInputs =
@@ -74,14 +77,27 @@ stdenv.mkDerivation rec {
     ++ lib.optional enableFfmpeg ffmpeg
     ++ lib.optionals enableGStreamer (with gst_all_1; [ gstreamer gst-plugins-base ])
     ++ lib.optional enableEigen eigen
+    ++ lib.optional enableContrib bzip2
     ;
 
   propagatedBuildInputs = lib.optional enablePython pythonPackages.numpy;
 
-  nativeBuildInputs = [ cmake pkgconfig unzip ];
+  nativeBuildInputs = [ cmake pkgconfig unzip ] ++
+    lib.optionals stdenv.isDarwin
+                  (with darwin.apple_sdk.frameworks;
+                   [AVFoundation OpenCL QuartzCore QTKit AppKit Cocoa
+                    VideoDecodeAcceleration]);
 
   NIX_CFLAGS_COMPILE = lib.optional enableEXR "-I${ilmbase.dev}/include/OpenEXR";
 
+  # Address a bug that causes highgui applications built with
+  # OpenCV-3.1 to eventually crash on darwin.
+  patches = lib.optional stdenv.isDarwin
+    (fetchpatch {
+       url = https://github.com/opencv/opencv/commit/a2bda999211e8be9fbc5d40038fdfc9399de31fc.patch;
+       sha256 = "1dmq6gqsy1rzf57acr6kn4xy03vdmmk9b9kn1s0sv5ck9kgc2rfl";
+  });
+
   cmakeFlags = [
     "-DWITH_IPP=${if enableIpp then "ON" else "OFF"}"
     (opencvFlag "TIFF" enableTIFF)
@@ -90,7 +106,12 @@ stdenv.mkDerivation rec {
     (opencvFlag "JPEG" enableJPEG)
     (opencvFlag "PNG" enablePNG)
     (opencvFlag "OPENEXR" enableEXR)
-  ] ++ lib.optionals enableContrib [ "-DOPENCV_EXTRA_MODULES_PATH=${contribSrc}/modules" ];
+  ] ++ lib.optionals enableContrib [ "-DOPENCV_EXTRA_MODULES_PATH=${contribSrc}/modules"
+  ] ++ lib.optionals stdenv.isDarwin [
+     "-DWITH_QT=OFF" "-DWITH_QUICKTIME=OFF" "-DWITH_AVFOUNDATION=ON"
+     "-DBUILD_ZLIB=OFF" "-DBUILD_TIFF=OFF" "-DBUILD_JASPER=OFF"
+     "-DBUILD_JPEG=OFF" "-DBUILD_PNG=OFF" "-DBUILD_OPENEXR=OFF"
+  ];
 
   enableParallelBuilding = true;
 
@@ -103,6 +124,6 @@ stdenv.mkDerivation rec {
     homepage = http://opencv.org/;
     license = stdenv.lib.licenses.bsd3;
     maintainers = with stdenv.lib.maintainers; [viric flosse];
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = with stdenv.lib.platforms; unix;
   };
 }
