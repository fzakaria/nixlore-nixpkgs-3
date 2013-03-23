From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] Update mesa to 9.0.2 and libdrm to 2.4.40.
Date: Sat, 23 Mar 2013 20:02:32 +0000
Message-ID: <404.patch.5cb61fd96763@nixpkgs.nixlore.dev>
In-Reply-To: <404@nixpkgs.nixlore.dev>
References: <404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404/commits/5cb61fd967639ea25a7031adaeede734c6e5bb5b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdrm/2.4.39.nix | 33 --------------------
 pkgs/development/libraries/libdrm/2.4.40.nix | 33 ++++++++++++++++++++
 pkgs/development/libraries/mesa/9.0.x.nix    | 10 +++---
 pkgs/top-level/all-packages.nix              |  2 +-
 4 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/development/libraries/libdrm/2.4.39.nix
 create mode 100644 pkgs/development/libraries/libdrm/2.4.40.nix

diff --git a/pkgs/development/libraries/libdrm/2.4.39.nix b/pkgs/development/libraries/libdrm/2.4.39.nix
deleted file mode 100644
index 4d05c25955d8..000000000000
--- a/pkgs/development/libraries/libdrm/2.4.39.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, libpthreadstubs, libpciaccess, udev }:
-
-stdenv.mkDerivation rec {
-  name = "libdrm-2.4.39";
-  
-  src = fetchurl {
-    url = "http://dri.freedesktop.org/libdrm/${name}.tar.bz2";
-    sha256 = "0gbk598li3nlyjvyqilg931i4yy7skp1rs7d2v54nl40i4w1fsrq";
-  };
-
-  buildNativeInputs = [ pkgconfig ];
-  buildInputs = [ libpthreadstubs libpciaccess udev ];
-
-  patches = stdenv.lib.optional stdenv.isDarwin ./libdrm-apple.patch;
-
-  preConfigure = stdenv.lib.optionalString stdenv.isDarwin
-    "echo : \\\${ac_cv_func_clock_gettime=\'yes\'} > config.cache";
-
-  configureFlags = [ "--enable-nouveau-experimental-api"
-                     "--enable-radeon-experimental-api"
-                     "--enable-udev" ]
-    ++ stdenv.lib.optional stdenv.isDarwin "-C";
-
-  crossAttrs.configureFlags = configureFlags ++ [ "--disable-intel" ];
-
-  meta = {
-    homepage = http://dri.freedesktop.org/libdrm/;
-    description = "Library for accessing the kernel's Direct Rendering Manager";
-    license = "bsd";
-    maintainers = [ stdenv.lib.maintainers.urkud ];
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/libdrm/2.4.40.nix b/pkgs/development/libraries/libdrm/2.4.40.nix
new file mode 100644
index 000000000000..b36fcd602028
--- /dev/null
+++ b/pkgs/development/libraries/libdrm/2.4.40.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl, pkgconfig, libpthreadstubs, libpciaccess, udev }:
+
+stdenv.mkDerivation rec {
+  name = "libdrm-2.4.40";
+  
+  src = fetchurl {
+    url = "http://dri.freedesktop.org/libdrm/${name}.tar.bz2";
+    sha256 = "07xazz6flzc2khvks2cxls36sbsx0ns3x2cj499dw3za0134xha8";
+  };
+
+  buildNativeInputs = [ pkgconfig ];
+  buildInputs = [ libpthreadstubs libpciaccess udev ];
+
+  patches = stdenv.lib.optional stdenv.isDarwin ./libdrm-apple.patch;
+
+  preConfigure = stdenv.lib.optionalString stdenv.isDarwin
+    "echo : \\\${ac_cv_func_clock_gettime=\'yes\'} > config.cache";
+
+  configureFlags = [ "--enable-nouveau-experimental-api"
+                     "--enable-radeon-experimental-api"
+                     "--enable-udev" ]
+    ++ stdenv.lib.optional stdenv.isDarwin "-C";
+
+  crossAttrs.configureFlags = configureFlags ++ [ "--disable-intel" ];
+
+  meta = {
+    homepage = http://dri.freedesktop.org/libdrm/;
+    description = "Library for accessing the kernel's Direct Rendering Manager";
+    license = "bsd";
+    maintainers = [ stdenv.lib.maintainers.urkud ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/mesa/9.0.x.nix b/pkgs/development/libraries/mesa/9.0.x.nix
index 97874a258f56..4b549b6a5a92 100644
--- a/pkgs/development/libraries/mesa/9.0.x.nix
+++ b/pkgs/development/libraries/mesa/9.0.x.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, autoconf, automake, autoreconfHook, libtool
-, flex, bison, pkgconfig, libdrm2_4_39, file, expat, makedepend, llvm
+, flex, bison, pkgconfig, libdrm2_4_40, file, expat, makedepend, llvm
 , libXxf86vm, libXfixes, libXdamage, glproto, dri2proto, libX11, libxcb, libXext
 , libXt, udev, enableTextureFloats ? false
 , python, libxml2Python, wayland }:
@@ -8,14 +8,14 @@ if ! stdenv.lib.lists.elem stdenv.system stdenv.lib.platforms.mesaPlatforms then
   throw "unsupported platform for Mesa"
 else
 
-let version = "9.0.1"; in
+let version = "9.0.2"; in
 
 stdenv.mkDerivation {
   name = "mesa-${version}";
 
   src = fetchurl {
     url = "ftp://ftp.freedesktop.org/pub/mesa/${version}/MesaLib-${version}.tar.bz2";
-    md5 = "97d6554c05ea7449398afe3a0ede7018";
+    md5 = "dc45d1192203e418163e0017640e1cfc";
   };
 
   patches =
@@ -31,14 +31,14 @@ stdenv.mkDerivation {
     + stdenv.lib.optionalString enableTextureFloats " --enable-texture-float";
 
   buildInputs = [ autoconf automake autoreconfHook libtool
-    expat libdrm2_4_39 libXxf86vm libXfixes libXdamage glproto dri2proto llvm
+    expat libdrm2_4_40 libXxf86vm libXfixes libXdamage glproto dri2proto llvm
     libxml2Python libX11 libXext libxcb libXt udev wayland ];
 
   buildNativeInputs = [ pkgconfig python makedepend file flex bison ];
 
   enableParallelBuilding = true;
 
-  passthru = { inherit libdrm2_4_39; };
+  passthru = { inherit libdrm2_4_40; };
 
   meta = {
     description = "An open source implementation of OpenGL";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4da6b55e006..2b3da9ea1eee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4178,7 +4178,7 @@ let
     inherit (xorg) libpthreadstubs;
   };
 
-  libdrm2_4_39 = callPackage ../development/libraries/libdrm/2.4.39.nix {
+  libdrm2_4_40 = callPackage ../development/libraries/libdrm/2.4.40.nix {
     inherit fetchurl stdenv pkgconfig;
     inherit (xorg) libpthreadstubs;
   };
