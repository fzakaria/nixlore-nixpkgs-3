From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avidemux: fix evaluation
Date: Sat, 02 Jan 2016 21:28:18 +0000
Message-ID: <12100.patch.c290da33e2fb@nixpkgs.nixlore.dev>
In-Reply-To: <12100@nixpkgs.nixlore.dev>
References: <12100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12100/commits/c290da33e2fbdff0bcd5cf706cad80970dabc8fe
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/avidemux/default.nix | 42 +++++++++++++-------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/video/avidemux/default.nix b/pkgs/applications/video/avidemux/default.nix
index 89773be9adaf..aaf3aa5529f5 100644
--- a/pkgs/applications/video/avidemux/default.nix
+++ b/pkgs/applications/video/avidemux/default.nix
@@ -1,11 +1,25 @@
-{stdenv, fetchurl, cmake, pkgconfig, libxml2, qt4, gtk, gettext, SDL,
+{stdenv, fetchurl, cmake, pkgconfig, libxml2, qt4Support ? true,
+gtkSupport ? false, qt4, gtk ? null, gettext, SDL,
 libXv, pixman, libpthreadstubs, libXau, libXdmcp, libxslt, x264,
-alsaLib, lame, faad2, libvorbis, yasm, libvpx, xvidcore, libva,
+alsaLib, lame, faad2, libvorbis, yasm, libvpx, xvidcore, libva, sqlite,
 faac ? null, faacSupport ? false }:
 
 assert stdenv ? glibc;
 assert faacSupport -> faac != null;
 
+let 
+  additional = folder: ''
+    cd $NIX_BUILD_TOP/$sourceRoot
+    mkdir -p build_${folder}
+    cd build_${folder}
+    cmake $cmakeFlags -DAVIDEMUX_INSTALL_PREFIX=$out \
+      -DAVIDEMUX_SOURCE_DIR=$NIX_BUILD_TOP/$sourceRoot \
+      -DAVIDEMUX_CORECONFIG_DIR=$NIX_BUILD_TOP/$sourceRoot/build/config $NIX_BUILD_TOP/$sourceRoot/${folder} 
+    make
+    cmake -P cmake_install.cmake
+  '';
+in
+
 stdenv.mkDerivation {
   name = "avidemux-2.6.9";
 
@@ -16,27 +30,27 @@ stdenv.mkDerivation {
 
   buildInputs = [ cmake pkgconfig libxml2 qt4 gtk gettext SDL libXv
     pixman libpthreadstubs libXau libXdmcp libxslt x264 alsaLib
-    lame faad2 libvorbis yasm libvpx xvidcore libva
-  ] ++ stdenv.lib.optional faacSupport faac;
+    lame faad2 libvorbis yasm libvpx xvidcore libva sqlite
+  ] ++ stdenv.lib.optional faacSupport faac
+  ++ stdenv.lib.optional gtkSupport gtk
+  ++ stdenv.lib.optional qt4Support qt4;
+
+  preConfigure = "cd $NIX_BUILD_TOP/$sourceRoot/avidemux_core";
 
   cmakeFlags = "-DPTHREAD_INCLUDE_DIR=${stdenv.glibc}/include" +
     " -DGETTEXT_INCLUDE_DIR=${gettext}/include" +
+    " -DPLUGIN_UI=${if (gtkSupport && qt4Support) then "ALL" else (if gtkSupport then "GTK" else (if qt4Support then "QT4" else "COMMON"))}" + 
     " -DSDL_INCLUDE_DIR=${SDL}/include/SDL";
 
   NIX_LDFLAGS="-lpthread";
 
-  postInstall = ''
-    cd $NIX_BUILD_TOP/$sourceRoot
-    mkdir build_plugins
-    cd build_plugins
-    cmake $cmakeFlags -DAVIDEMUX_INSTALL_PREFIX=$out \
-      -DAVIDEMUX_SOURCE_DIR=$NIX_BUILD_TOP/$sourceRoot \
-      -DAVIDEMUX_CORECONFIG_DIR=$NIX_BUILD_TOP/$sourceRoot/build/config ../plugins
-
-    make
-    make install
+  postInstall = '' 
+    ${additional "avidemux_plugins"}
+    ${stdenv.lib.optionalString gtkSupport (additional "avidemux/gtk")}
+    ${stdenv.lib.optionalString qt4Support (additional "avidemux/qt4")}
   '';
 
+
   meta = {
     homepage = http://fixounet.free.fr/avidemux/;
     description = "Free video editor designed for simple video editing tasks";
