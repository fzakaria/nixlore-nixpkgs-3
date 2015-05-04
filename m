From: "William Giokas" <1007380@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't use default /lib64/ when searching for libs
Date: Mon, 04 May 2015 17:15:44 +0000
Message-ID: <7698.patch.33e5309b4a92@nixpkgs.nixlore.dev>
In-Reply-To: <7698@nixpkgs.nixlore.dev>
References: <7698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7698/commits/33e5309b4a92269d05548255a24dd350620068d4
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencv/default.nix b/pkgs/development/libraries/opencv/default.nix
index e0b8dcca1af3..547bd42244f0 100644
--- a/pkgs/development/libraries/opencv/default.nix
+++ b/pkgs/development/libraries/opencv/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, cmake, gtk, libjpeg, libpng, libtiff, jasper, ffmpeg
 , fetchpatch, pkgconfig, gstreamer, xineLib, glib, python27, python27Packages, unzip
-, enableBloat ? false }:
+, zlib, enableBloat ? false }:
 
 let v = "2.4.11"; in
 
@@ -22,6 +22,11 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
+    "-DZLIB_LIBRARY=${zlib}/lib/libz.so"
+    "-DTIFF_LIBRARY=${libtiff}/lib/libtiff.so"
+    "-DPNG_LIBRARY_RELEASE=${libpng}/lib/libpng.so"
+    "-DJPEG_LIBRARY=${libjpeg}/lib/libjpeg.so"
+    "-DJASPER_LIBRARY_RELEASE=${jasper}/lib/libjasper.so"
   ];
 
   meta = {
