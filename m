From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: switch from curlWithGnuTls to curl
Date: Sat, 02 Jan 2027 10:52:25 +0000
Message-ID: <610511.patch.ae15cacd7808@nixpkgs.nixlore.dev>
In-Reply-To: <610511@nixpkgs.nixlore.dev>
References: <610511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610511/commits/ae15cacd78088770891dbec82767d126b1243485
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix    | 2 +-
 pkgs/by-name/ai/airtame/package.nix        | 4 ++--
 pkgs/by-name/cl/clboss/package.nix         | 6 +++---
 pkgs/by-name/fi/filebot/package.nix        | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix      | 4 ++--
 pkgs/by-name/no/nordpass/package.nix       | 4 ++--
 pkgs/by-name/po/postman/linux.nix          | 4 ++--
 pkgs/by-name/ro/robo3t/package.nix         | 4 ++--
 pkgs/by-name/ta/taler-sync/package.nix     | 4 ++--
 pkgs/by-name/ze/zepp-simulator/package.nix | 4 ++--
 10 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 2b6f06349414..e51df97c04b7 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -166,7 +166,7 @@ rec {
         libsm
         libice
         freetype
-        curlWithGnuTls
+        curl
         nspr
         nss
         fontconfig
diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
index 687d1dc81f86..038b71380334 100644
--- a/pkgs/by-name/ai/airtame/package.nix
+++ b/pkgs/by-name/ai/airtame/package.nix
@@ -22,7 +22,7 @@
   pulseaudio,
   libGL,
   vulkan-loader,
-  curlWithGnuTls,
+  curl,
   libxrandr,
   libxfixes,
   libxext,
@@ -62,7 +62,7 @@ let
     pulseaudio
     libGL
     vulkan-loader
-    curlWithGnuTls
+    curl
   ]
   ++ xorgDeps;
 
diff --git a/pkgs/by-name/cl/clboss/package.nix b/pkgs/by-name/cl/clboss/package.nix
index ee7c459259a4..50e6dc79039a 100644
--- a/pkgs/by-name/cl/clboss/package.nix
+++ b/pkgs/by-name/cl/clboss/package.nix
@@ -5,7 +5,7 @@
   autoconf-archive,
   autoreconfHook,
   pkg-config,
-  curlWithGnuTls,
+  curl,
   libev,
   libunwind,
   sqlite,
@@ -33,12 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libev
     libunwind
-    curlWithGnuTls
+    curl
     sqlite
   ];
 
   configureFlags = [
-    "CURL_CONFIG=${lib.getExe' (lib.getDev curlWithGnuTls) "curl-config"}"
+    "CURL_CONFIG=${lib.getExe' (lib.getDev curl) "curl-config"}"
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
index b452a57095f3..25cff3c9e15e 100644
--- a/pkgs/by-name/fi/filebot/package.nix
+++ b/pkgs/by-name/fi/filebot/package.nix
@@ -9,7 +9,7 @@
   zlib,
   libzen,
   libmediainfo,
-  curlWithGnuTls,
+  curl,
   libmms,
   glib,
   genericUpdater,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     libzen
     libmediainfo
-    curlWithGnuTls
+    curl
     libmms
     glib
   ];
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index f1c933aa9b46..62d0fc80143f 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -14,7 +14,7 @@
   cacert,
   cairo,
   cups,
-  curlWithGnuTls,
+  curl,
   dbus,
   e2fsprogs,
   expat,
@@ -107,7 +107,7 @@ let
 
     libPath = lib.makeLibraryPath [
       stdenv.cc.cc
-      curlWithGnuTls
+      curl
       udev
       libx11
       libxext
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 108de6ef1746..da841b029181 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -36,7 +36,7 @@
   fontconfig,
   dbus,
   expat,
-  curlWithGnuTls,
+  curl,
   zlib,
   at-spi2-atk,
   at-spi2-core,
@@ -63,7 +63,7 @@ let
     atk
     cairo
     cups
-    curlWithGnuTls
+    curl
     dbus
     expat
     fontconfig
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 4e1fae54e7f6..da16333f030d 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -9,7 +9,7 @@
   atk,
   cairo,
   cups,
-  curlWithGnuTls,
+  curl,
   dbus,
   expat,
   fontconfig,
@@ -112,7 +112,7 @@ stdenv.mkDerivation {
           at-spi2-core
           cairo
           cups
-          curlWithGnuTls
+          curl
           dbus
           expat
           fontconfig
diff --git a/pkgs/by-name/ro/robo3t/package.nix b/pkgs/by-name/ro/robo3t/package.nix
index f3e026f013fd..d6d5d629c83c 100644
--- a/pkgs/by-name/ro/robo3t/package.nix
+++ b/pkgs/by-name/ro/robo3t/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  curlWithGnuTls,
+  curl,
   zlib,
   glib,
   libxrender,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     fontconfig
     freetype
     libGL
-    curlWithGnuTls
+    curl
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/ta/taler-sync/package.nix b/pkgs/by-name/ta/taler-sync/package.nix
index 421f168f94f3..a8b662058fdc 100644
--- a/pkgs/by-name/ta/taler-sync/package.nix
+++ b/pkgs/by-name/ta/taler-sync/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   libgcrypt,
   pkg-config,
-  curlWithGnuTls,
+  curl,
   gnunet,
   jansson,
   libmicrohttpd,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    curlWithGnuTls
+    curl
     gnunet
     jansson
     libgcrypt
diff --git a/pkgs/by-name/ze/zepp-simulator/package.nix b/pkgs/by-name/ze/zepp-simulator/package.nix
index 57f1594dc5a5..67cd79990f67 100644
--- a/pkgs/by-name/ze/zepp-simulator/package.nix
+++ b/pkgs/by-name/ze/zepp-simulator/package.nix
@@ -35,7 +35,7 @@
   capstone_4,
   libjpeg8,
   libgbm,
-  curlWithGnuTls,
+  curl,
 }:
 
 let
@@ -96,7 +96,7 @@ stdenv.mkDerivation {
     dtc
     capstone_4
     libgbm
-    curlWithGnuTls
+    curl
   ];
 
   dontBuild = true;
