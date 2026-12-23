From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] easyrpg-player, libretro.easyrpg: clean up inputs
Date: Wed, 23 Dec 2026 18:34:06 +0000
Message-ID: <606572.patch.b6339223eb72@nixpkgs.nixlore.dev>
In-Reply-To: <606572@nixpkgs.nixlore.dev>
References: <606572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606572/commits/b6339223eb7287b4392d38ab9515431b6fc757c4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyrpg-player/package.nix    |  9 +------
 .../li/libretroPackages/cores/easyrpg.nix     | 24 ++++---------------
 2 files changed, 6 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index c86aab23ff44..5d1d06a569b7 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -6,24 +6,20 @@
   alsa-lib,
   asciidoctor,
   cmake,
-  flac,
   fluidsynth,
   fmt,
   freetype,
-  glib,
   harfbuzz,
   lhasa,
   liblcf,
   libpng,
   libsndfile,
-  libsysprof-capture,
   libvorbis,
   libxmp,
   mpg123,
   nix-update-script,
   nlohmann_json,
   opusfile,
-  pcre2,
   pixman,
   pkg-config,
   sdl3,
@@ -65,23 +61,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    flac # needed by libsndfile
     fluidsynth
     fmt
     freetype
-    glib
     harfbuzz
     lhasa
     liblcf
     libpng
     libsndfile
-    libsysprof-capture # needed by glib
     libvorbis
     libxmp
     mpg123
     nlohmann_json
     opusfile
-    pcre2 # needed by glib
     pixman
     sdl3
     speexdsp
@@ -106,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+
   enableParallelChecking = true;
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
diff --git a/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix b/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix
index c6e56cda74ae..9d9a6af5266b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/easyrpg.nix
@@ -1,29 +1,23 @@
 {
   lib,
-  mkLibretroCore,
-  asciidoctor,
   cmake,
-  doxygen,
   easyrpg-player,
-  pkg-config,
-  flac,
   fluidsynth,
   fmt,
   freetype,
-  glib,
   harfbuzz,
   lhasa,
   liblcf,
   libpng,
   libsndfile,
-  libsysprof-capture,
   libvorbis,
   libxmp,
+  mkLibretroCore,
   mpg123,
   nlohmann_json,
   opusfile,
-  pcre2,
   pixman,
+  pkg-config,
   speexdsp,
   wildmidi,
 }:
@@ -32,38 +26,30 @@ mkLibretroCore {
   inherit (easyrpg-player) version src;
 
   extraNativeBuildInputs = [
-    asciidoctor
     cmake
-    doxygen
     pkg-config
   ];
+
   extraBuildInputs = [
-    flac # needed by libsndfile
     fluidsynth
     fmt
     freetype
-    glib
     harfbuzz
     lhasa
     liblcf
     libpng
     libsndfile
-    libsysprof-capture # needed by glib
     libvorbis
     libxmp
     mpg123
     nlohmann_json
     opusfile
-    pcre2 # needed by glib
     pixman
     speexdsp
     wildmidi
   ];
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DPLAYER_TARGET_PLATFORM=libretro"
-    "-DCMAKE_INSTALL_DATADIR=${placeholder "out"}/share"
-  ];
+
+  cmakeFlags = [ (lib.cmakeFeature "PLAYER_TARGET_PLATFORM" "libretro") ];
   makefile = "Makefile";
 
   # updated with easyrpg-player
