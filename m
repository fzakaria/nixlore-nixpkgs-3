From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] weston now compiles ! but I could not run it
Date: Wed, 19 Jun 2013 02:18:21 +0000
Message-ID: <649.patch.41fa966e9c2f@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649/commits/41fa966e9c2f0b80508d319632d14cca074db989
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/weston/default.nix        | 33 +++++++++++++++----
 pkgs/development/libraries/libdrm/default.nix |  5 +--
 pkgs/development/libraries/mesa/default.nix   |  1 -
 .../development/libraries/wayland/default.nix |  4 +--
 pkgs/top-level/all-packages.nix               |  1 +
 5 files changed, 32 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 2c1044d69372..c5e3942301c7 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -1,28 +1,47 @@
-{ stdenv, fetchurl, pkgconfig, wayland, mesa, libxkbcommon
+{ stdenv, fetchurl, pkgconfig, wayland, mesa_full, libxkbcommon
 , cairo, libxcb, libXcursor, x11, udev, libdrm, mtdev
-, libjpeg, pam, autoconf, automake, libtool }:
+, libjpeg, pam, autoconf, automake, libtool, libunwind }:
 
-let version = "1.0.5"; in
+let version = "1.1.1"; in
 
 stdenv.mkDerivation rec {
   name = "weston-${version}";
 
   src = fetchurl {
     url = "http://wayland.freedesktop.org/releases/${name}.tar.xz";
-    sha256 = "0g2k82pnlxl8b70ykazj7kn8xffjfsmgcgx427qdrm4083z2hgm0";
+    sha256 = "87e1cbbd1a722019ba258d1893c583d96699289196309c93026ae591a2c1f02e";
   };
 
-  buildInputs = [ pkgconfig wayland mesa libxkbcommon
+  buildInputs = [ pkgconfig wayland mesa_full libxkbcommon
     cairo libxcb libXcursor x11 udev libdrm mtdev
-    libjpeg pam autoconf automake libtool ];
+    libjpeg pam autoconf automake libtool libunwind ];
 
-  preConfigure = "autoreconf -vfi";
+  propagatedBuildInputs = [ wayland mesa_full libxkbcommon
+    cairo libxcb libXcursor x11 udev libdrm mtdev
+    libjpeg pam libunwind ];
+
+  #The C_INCLUDE_PATH is there because 
+  preConfigure = ''
+    export LIBUNWIND_CFLAGS='-I${libunwind}/include'
+    export LIBUNWIND_LIBS='-L${libunwind}/lib -lunwind'
+    export COMPOSITOR_CFLAGS='-I${wayland}/include'
+    export COMPOSITOR_LIBS='-L${wayland}/lib -lwayland-server -lwayland-cursor' 
+    export SIMPLE_EGL_CLIENT_CFLAGS='-I${wayland}/include'
+    export SIMPLE_EGL_CLIENT_LIBS='-L${wayland}/lib -lwayland-client -lwayland-cursor'
+    export NIX_LDFLAGS="$NIX_LDFLAGS -lGL -lEGL -lwayland-egl -lGLESv2 -lpixman-1 -lxkbcommon"
+    export C_INCLUDE_PATH='${libdrm}/include/libdrm:${libdrm}/include/libkms'
+    autoreconf -vfi
+  '';
 
   # prevent install target to chown root weston-launch, which fails
   configureFlags = ''
     --disable-setuid-install
   '';
 
+  postInstall = ''
+    chmod +s $out/bin/weston-launch
+  '';
+
   meta = {
     description = "Reference implementation of a Wayland compositor";
     homepage = http://wayland.freedesktop.org/;
diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
index e411e599dc54..f43d9f850b87 100644
--- a/pkgs/development/libraries/libdrm/default.nix
+++ b/pkgs/development/libraries/libdrm/default.nix
@@ -1,17 +1,18 @@
 { stdenv, fetchurl, pkgconfig, libpthreadstubs, libpciaccess, udev }:
 
 stdenv.mkDerivation rec {
-  name = "libdrm-2.4.42";
+  name = "libdrm-2.4.45";
 
   src = fetchurl {
     url = "http://dri.freedesktop.org/libdrm/${name}.tar.bz2";
-    sha256 = "1qbnpi64hyqzd650hj6jki1d50pzypdhj3rw9m3whwbqly110rz0";
+    sha256 = "3ef0a70c16080fb90c50e807b660b7353d82509c03647f6ecc00bbfa1caee208";
   };
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ libpthreadstubs libpciaccess ]
     ++ stdenv.lib.optional stdenv.isLinux udev;
 
+  #This was for 2.4.42, maybe useless with 2.4.45
   patches = stdenv.lib.optional stdenv.isDarwin ./libdrm-apple.patch;
 
   preConfigure = stdenv.lib.optionalString stdenv.isDarwin
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index de130d465c2e..cd9a649ce585 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -104,7 +104,6 @@ stdenv.mkDerivation {
       `#$out/lib/libXvMC*` \
       $out/lib/vdpau \
       $out/lib/libOSMesa* \
-      $out/lib/gbm $out/lib/libgbm* \
       $out/lib/gallium-pipe \
   '' + ''
       $out/lib/libdricore* \
diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index 8854a41210b6..a5e41b2d61f2 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, libffi, expat, pkgconfig, libxslt, docbook_xsl, doxygen }:
 
-let version = "1.0.5"; in
+let version = "1.1.0"; in
 
 stdenv.mkDerivation rec {
   name = "wayland-${version}";
 
   src = fetchurl {
     url = "http://wayland.freedesktop.org/releases/${name}.tar.xz";
-    sha256 = "130n7v5i7rfsrli2n8vdzfychlgd8v7by7sfgp8vfqdlss5km34w";
+    sha256 = "2ef587cf1a0e52b6dee44eeb9c288110e8180819abf4e419d247dfe234867a5c";
   };
 
   buildInputs = [ pkgconfig libffi expat libxslt docbook_xsl doxygen ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4de632bb3bf5..470ef46aeaf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4820,6 +4820,7 @@ let
       name = "mesa-${mesa_noglu.version}";
       paths = [ mesa_glu mesa_noglu ];
     };
+  mesa_full = pkgs.appendToName "full" (mesa_noglu.override { enableExtraFeatures = true; });
   darwinX11AndOpenGL = callPackage ../os-specific/darwin/native-x11-and-opengl { };
 
   metaEnvironment = recurseIntoAttrs (let callPackage = newScope pkgs.metaEnvironment; in rec {
