From: "swsammy" <g.0gn15@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: 4.0.0 -> 4.0.2
Date: Sun, 20 Dec 2026 07:34:40 +0000
Message-ID: <604966.patch.6b2606167ebb@nixpkgs.nixlore.dev>
In-Reply-To: <604966@nixpkgs.nixlore.dev>
References: <604966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604966/commits/6b2606167ebbd978d1a83070cbfe8ff6afe9b769
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audacity 4.0.2 raises the macOS deployment target to 13.0, so
refresh the downstream patch that still expects 10.15.

Supply the system libraries required by 4.0.2, keep the LV2
dependencies Linux-only, and build the bundled VST3 SDK because
nixpkgs has no system package for it. Backport the Muse Framework
fix for truncated button labels with newer Qt.

Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../audacity/audacity-deployment-target.patch |  6 +--
 pkgs/by-name/au/audacity/package.nix          | 47 ++++++++++++++++++-
 2 files changed, 48 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/au/audacity/audacity-deployment-target.patch b/pkgs/by-name/au/audacity/audacity-deployment-target.patch
index 5a95fd6f86b6..604811861cee 100644
--- a/pkgs/by-name/au/audacity/audacity-deployment-target.patch
+++ b/pkgs/by-name/au/audacity/audacity-deployment-target.patch
@@ -6,13 +6,13 @@ index d45a7728590..c4c77d48198 100644
          endif()
      endif() #MUE_COMPILE_QT5_COMPAT
  
--    set(MACOSX_DEPLOYMENT_TARGET 10.15)
--    set(CMAKE_OSX_DEPLOYMENT_TARGET 10.15)
+-    set(MACOSX_DEPLOYMENT_TARGET 13.0)
+-    set(CMAKE_OSX_DEPLOYMENT_TARGET 13.0)
 +    if (NOT CMAKE_OSX_DEPLOYMENT_TARGET)
 +        if (NOT "$ENV{MACOSX_DEPLOYMENT_TARGET}" STREQUAL "")
 +            set(CMAKE_OSX_DEPLOYMENT_TARGET "$ENV{MACOSX_DEPLOYMENT_TARGET}")
 +        else()
-+            set(CMAKE_OSX_DEPLOYMENT_TARGET 10.15)
++            set(CMAKE_OSX_DEPLOYMENT_TARGET 13.0)
 +        endif()
 +    endif()
 +    set(MACOSX_DEPLOYMENT_TARGET "${CMAKE_OSX_DEPLOYMENT_TARGET}")
diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index e9b36a550d68..5e91fc5c1967 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchurl,
 
   # nativeBuildInputs
@@ -21,18 +22,33 @@
   freetype,
   harfbuzz,
   lame,
+  libid3tag,
   libjack2,
   libogg,
   libopus,
+  libpng,
+  libsbsms_2_3_0,
   libsndfile,
   libvorbis,
+  lilv,
+  lv2,
   mpg123,
   opusfile,
   portaudio,
   pugixml,
+  rapidjson,
+  serd,
+  sord,
+  soundtouch,
+  soxr,
+  sqlite,
+  sratom,
+  suil,
+  twolame,
   utf8cpp,
   wavpack,
   wxwidgets_3_2,
+  zix,
   zlib,
 }:
 let
@@ -40,11 +56,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "audacity";
-  version = "4.0.0";
+  version = "4.0.2";
 
   src = fetchurl {
     url = "https://github.com/audacity/audacity/releases/download/Audacity-${finalAttrs.version}/audacity-sources-${finalAttrs.version}.tar.xz";
-    hash = "sha256-spB2+Z+l0vUi0AHbRyqJbbgfnv/v0VlIyUBXF1OFgFg=";
+    hash = "sha256-R5nCzi3qus8r6NbWs8WlYhvNOqz3wcOL0KPyWY8QNMA=";
   };
 
   patches = [
@@ -54,6 +70,13 @@ stdenv.mkDerivation (finalAttrs: {
     ./audacity-deployment-target.patch
     # https://github.com/musescore/muse_framework/pull/278
     ./muse-framework-deployment-target.patch
+    # Fix truncated button labels with Qt 6.11 and later.
+    (fetchpatch {
+      url = "https://github.com/musescore/muse_framework/commit/2f29bc511404bb46b86ea0df8449869aa6ceffe1.patch";
+      stripLen = 1;
+      extraPrefix = "muse/";
+      hash = "sha256-STLZNs/hL65Jaa6nKX3Vrc7FrnJ6ZeFoeHBbm9Q8wfM=";
+    })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/audacity/audacity/pull/12056
@@ -64,6 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Unity builds cause a name clash with Qt 6.12's generated QML code.
     substituteInPlace muse/framework/extensions/qml/Muse/Extensions/CMakeLists.txt \
       --replace-fail 'ALIAS muse::extensions_qml' 'NO_UNITY ALIAS muse::extensions_qml'
+    # CMake adds the "lib" prefix itself.
+    substituteInPlace muse_deps/recipes/libid3tag/meta.cmake \
+      --replace-fail 'set(DEP_LIBS libid3tag)' 'set(DEP_LIBS id3tag)'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace au3/libraries/au3-files/FileNames.cpp \
@@ -92,9 +118,12 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     harfbuzz
     lame
+    libid3tag
     libjack2
     libogg
     libopus
+    libpng
+    libsbsms_2_3_0
     libsndfile
     libvorbis
     mpg123
@@ -107,6 +136,11 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtnetworkauth
     qt6.qtshadertools
     qt6.qtsvg
+    rapidjson
+    soundtouch
+    soxr
+    sqlite
+    twolame
     utf8cpp
     wavpack
     wxwidgets
@@ -114,12 +148,21 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
+    lilv
+    lv2
     qt6.qtwayland
+    serd
+    sord
+    sratom
+    suil
+    zix
   ];
 
   cmakeFlags = [
     (lib.cmakeFeature "AU4_BUILD_MODE" "release")
     (lib.cmakeFeature "EXTDEPS_OVERRIDE_ALL" "SYSTEM")
+    # nixpkgs does not package vst3sdk; use the vendored copy in offline-deps.
+    (lib.cmakeFeature "EXTDEPS_OVERRIDE_VST3SDK" "REBUILD")
     (lib.cmakeBool "MUSE_COMPILE_USE_CCACHE" false)
     (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "MUSE_MODULE_DIAGNOSTICS_CRASHPAD_CLIENT" false)
