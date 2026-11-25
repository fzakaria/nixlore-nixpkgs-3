From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kodi: 21.3 -> 22.0a3
Date: Wed, 25 Nov 2026 07:58:48 +0000
Message-ID: <592915.patch.5fddaab5d4e6@nixpkgs.nixlore.dev>
In-Reply-To: <592915@nixpkgs.nixlore.dev>
References: <592915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592915/commits/5fddaab5d4e6ab78909aede7308f9557ad70612c
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../addons/addon-update-script/default.nix    |  2 +-
 pkgs/applications/video/kodi/unwrapped.nix    | 24 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  3 ---
 3 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/addon-update-script/default.nix b/pkgs/applications/video/kodi/addons/addon-update-script/default.nix
index 9d48ae795867..326cc56d06af 100644
--- a/pkgs/applications/video/kodi/addons/addon-update-script/default.nix
+++ b/pkgs/applications/video/kodi/addons/addon-update-script/default.nix
@@ -10,7 +10,7 @@
 { attrPath }:
 
 let
-  url = "http://mirrors.kodi.tv/addons/omega/addons.xml.gz";
+  url = "http://mirrors.kodi.tv/addons/piers/addons.xml.gz";
   updateScript = writeShellScript "update.sh" ''
     set -ex
 
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 8c38d3960c06..eeb5f4a201b5 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -18,6 +18,7 @@
   boost,
   avahi,
   lame,
+  exiv2,
   gettext,
   pcre2,
   yajl,
@@ -37,7 +38,7 @@
   alsa-lib,
   libGLU,
   libGL,
-  ffmpeg,
+  ffmpeg_8,
   fontconfig,
   freetype,
   ftgl,
@@ -72,7 +73,7 @@
   libcec_platform,
   dcadec,
   libuuid,
-  libcrossguid,
+  crossguid,
   libmicrohttpd,
   bluez,
   cacert,
@@ -89,7 +90,7 @@
   zlib,
   flatbuffers,
   fstrcmp,
-  rapidjson,
+  nlohmann_json,
   lirc,
   mesa-gl-headers,
   x11Support ? true,
@@ -243,14 +244,14 @@ stdenv.mkDerivation (
   in
   {
     pname = "kodi";
-    version = "21.3";
-    kodiReleaseName = "Omega";
+    version = "22.0a3";
+    kodiReleaseName = "Piers";
 
     src = fetchFromGitHub {
       owner = "xbmc";
       repo = "xbmc";
       rev = "${finalAttrs.version}-${finalAttrs.kodiReleaseName}";
-      hash = "sha256-36wBAqGEDCRZ4t1ygTg03Pyk7Gg9quUTUGD3SBp6nCk=";
+      hash = "sha256-z9MnqMvo2jChmogYOmVz4D42NLgGbmjL19/sRs1AZSI=";
     };
 
     patches = [
@@ -295,6 +296,7 @@ stdenv.mkDerivation (
       python3Packages.python
       boost
       libmicrohttpd
+      exiv2
       gettext
       pcre2
       yajl
@@ -344,17 +346,17 @@ stdenv.mkDerivation (
       libuuid
       libxcrypt
       libunistring
-      libcrossguid
+      crossguid
       libplist
       bluez
       glib
       harfbuzz
       lcms2
       libpthread-stubs
-      ffmpeg
+      ffmpeg_8.dev
       flatbuffers
       fstrcmp
-      rapidjson
+      nlohmann_json
       lirc
       mesa-gl-headers
 
@@ -444,7 +446,7 @@ stdenv.mkDerivation (
       "-DGIT_VERSION=${finalAttrs.version}-${finalAttrs.kodiReleaseName}"
       "-DENABLE_EVENTCLIENTS=ON"
       "-DENABLE_INTERNAL_CROSSGUID=OFF"
-      "-DENABLE_INTERNAL_RapidJSON=OFF"
+      "-DENABLE_INTERNAL_NLOHMANNJ=OFF"
       "-DENABLE_OPTICAL=${if opticalSupport then "ON" else "OFF"}"
       "-DENABLE_VDPAU=${if vdpauSupport then "ON" else "OFF"}"
       "-DENABLE_CEC=${if cecSupport then "ON" else "OFF"}"
@@ -537,7 +539,7 @@ stdenv.mkDerivation (
 
     passthru = {
       pythonPackages = python3Packages;
-      ffmpeg = ffmpeg;
+      ffmpeg = ffmpeg_8;
       kodi = finalAttrs.finalPackage;
     };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..ab63d83a7d16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8636,7 +8636,6 @@ with pkgs;
   kodiPackages = recurseIntoAttrs (kodi.packages);
 
   kodi = callPackage ../applications/video/kodi {
-    ffmpeg = ffmpeg_6;
     # JDK 11 has no riscv64 port.
     jre_headless =
       if lib.meta.availableOn stdenv.buildPlatform jdk11_headless then
@@ -8646,7 +8645,6 @@ with pkgs;
   };
 
   kodi-wayland = callPackage ../applications/video/kodi {
-    ffmpeg = ffmpeg_6;
     # JDK 11 has no riscv64 port.
     jre_headless =
       if lib.meta.availableOn stdenv.buildPlatform jdk11_headless then
@@ -8657,7 +8655,6 @@ with pkgs;
   };
 
   kodi-gbm = callPackage ../applications/video/kodi {
-    ffmpeg = ffmpeg_6;
     # JDK 11 has no riscv64 port.
     jre_headless =
       if lib.meta.availableOn stdenv.buildPlatform jdk11_headless then
