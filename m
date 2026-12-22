From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge-xt: 1.3.4 -> 1.4.0
Date: Tue, 22 Dec 2026 07:05:27 +0000
Message-ID: <605882.patch.a820ab9ab6a0@nixpkgs.nixlore.dev>
In-Reply-To: <605882@nixpkgs.nixlore.dev>
References: <605882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605882/commits/a820ab9ab6a019339883067910c478be760acb04
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT
---
 pkgs/by-name/su/surge-xt/clap-option.diff | 21 ------------
 pkgs/by-name/su/surge-xt/package.nix      | 40 ++++++++++-------------
 2 files changed, 17 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/su/surge-xt/clap-option.diff

diff --git a/pkgs/by-name/su/surge-xt/clap-option.diff b/pkgs/by-name/su/surge-xt/clap-option.diff
deleted file mode 100644
index e01502c4d9f8..000000000000
--- a/pkgs/by-name/su/surge-xt/clap-option.diff
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 31bee8d5..834ee6f6 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -12,6 +12,8 @@ if (NOT SURGE_COMPILE_BLOCK_SIZE)
-   set(SURGE_COMPILE_BLOCK_SIZE 32)
- endif()
- 
-+option(SURGE_BUILD_CLAP "Build Surge as a CLAP" ON)
-+
- set(SURGE_JUCE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../libs/JUCE" CACHE STRING "Path to JUCE library source tree")
- 
- list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
-@@ -29,7 +31,6 @@ if(${CMAKE_VERSION} VERSION_LESS 3.21)
-   set(SURGE_BUILD_CLAP FALSE)
- else()
-   message(STATUS "CMake version ${CMAKE_VERSION} allows CLAP build")
--  set(SURGE_BUILD_CLAP TRUE)
- endif()
- 
- if(SURGE_BUILD_CLAP)
diff --git a/pkgs/by-name/su/surge-xt/package.nix b/pkgs/by-name/su/surge-xt/package.nix
index 79f7fe5db87f..b1d6fdc1c7ea 100644
--- a/pkgs/by-name/su/surge-xt/package.nix
+++ b/pkgs/by-name/su/surge-xt/package.nix
@@ -6,14 +6,17 @@
   cmake,
   pkg-config,
   alsa-lib,
+  fontconfig,
   freetype,
   libjack2,
   lv2,
+  libGL,
   libx11,
   libxcursor,
   libxext,
   libxinerama,
   libxrandr,
+  luajit,
 
   buildVST3 ? true,
   buildLV2 ? true,
@@ -23,34 +26,27 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "surge-xt";
-  version = "1.3.4";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "surge-synthesizer";
     repo = "surge";
-    tag = "${finalAttrs.finalPackage.passthru.rev-prefix}${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-4b0H3ZioiXFc4KCeQReobwQZJBl6Ep2/8JlRIwvq/hQ=";
+    hash = "sha256-GKLsEdFmX8UfMTIYxjkLxvgWYozof5y8dNmN/M0QkxQ=";
   };
 
-  patches = [
-    # NOTE: merged in upstream, remove on package update
-    #     (https://github.com/surge-synthesizer/surge/pull/8202)
-    ./clap-option.diff
-  ];
-
-  # fix build w/ glibc-2.44 and stringop-overflow in embedded sqlite
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=stringop-overflow";
-
   postPatch = ''
     # see https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991747333
     export XDG_DOCUMENTS_DIR=$(mktemp -d)
 
-    # Required for CMake 4
-    # NOTE: libsamplerate is no longer used in Surge-XT, remove on package update
-    substituteInPlace libs/libsamplerate/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 3.1..3.18)' \
-      'cmake_minimum_required(VERSION 4.0)'
+    substituteInPlace libs/luajitlib/CMakeLists.txt \
+        --replace-fail \
+        'set(LUAJIT_INCLUDE_DIR "''${CMAKE_CURRENT_BINARY_DIR}/LuaJIT/include")' \
+        'set(LUAJIT_INCLUDE_DIR "${luajit}/include/luajit-2.1")' \
+        --replace-fail \
+        'set(LUAJIT_LIBRARY "''${LUAJIT_BUILD_DIR}/bin/libluajit.a")' \
+        'set(LUAJIT_LIBRARY "${luajit}/lib/libluajit-5.1.so")'
   '';
 
   nativeBuildInputs = [
@@ -60,13 +56,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     alsa-lib
+    fontconfig
     freetype
     libjack2
+    libGL
     libx11
     libxcursor
     libxext
     libxinerama
     libxrandr
+    luajit
   ]
   ++ lib.optionals buildLV2 [ lv2 ];
 
@@ -88,12 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-lXrandr"
   ];
 
-  passthru = {
-    rev-prefix = "release_xt_";
-    updateScript = gitUpdater {
-      inherit (finalAttrs.finalPackage.passthru) rev-prefix;
-    };
-  };
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     description = "LV2, VST3 & CLAP synthesizer plug-in (previously released as Vember Audio Surge)";
