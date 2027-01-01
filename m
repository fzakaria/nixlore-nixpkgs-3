From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] augustus: 4.0.0 -> 5.0.0
Date: Fri, 01 Jan 2027 00:54:01 +0000
Message-ID: <610006.patch.569a17695002@nixpkgs.nixlore.dev>
In-Reply-To: <610006@nixpkgs.nixlore.dev>
References: <610006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610006/commits/569a176950021d3bea0134df2bfc5c5c555b7189
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Keriew/augustus/compare/v4.0.0...v5.0.0
Changelog: https://github.com/Keriew/augustus/releases/tag/v5.0.0
---
 pkgs/by-name/au/augustus/darwin-fixes.patch | 12 -------
 pkgs/by-name/au/augustus/package.nix        | 35 ++++++++++-----------
 2 files changed, 17 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/au/augustus/darwin-fixes.patch b/pkgs/by-name/au/augustus/darwin-fixes.patch
index 0fc79b1f071d..4755b93c42a6 100644
--- a/pkgs/by-name/au/augustus/darwin-fixes.patch
+++ b/pkgs/by-name/au/augustus/darwin-fixes.patch
@@ -27,15 +27,3 @@ index 0342181e9..d6d850a30 100644
          COMMAND rm -R augustus.iconset
          WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/res)
      set_source_files_properties(${PROJECT_SOURCE_DIR}/res/augustus.icns PROPERTIES
-diff --git a/cmake/FindSDL2_mixer.cmake b/cmake/FindSDL2_mixer.cmake
-index c3d0b84fe..3e9115dd5 100644
---- a/cmake/FindSDL2_mixer.cmake
-+++ b/cmake/FindSDL2_mixer.cmake
-@@ -75,7 +75,6 @@ ELSE()
-         PATH_SUFFIXES include include/SDL2
-         PATHS ${SDL2_SEARCH_PATHS}
-       )
--      set(SDL2_MIXER_INCLUDE_DIR "${SDL2_MIXER_INCLUDE_DIR}/Headers")
-     endif()
- 
-     if(NOT APPLE OR NOT EXISTS "${SDL2_MIXER_INCLUDE_DIR}/SDL_mixer.h")
diff --git a/pkgs/by-name/au/augustus/package.nix b/pkgs/by-name/au/augustus/package.nix
index 4afb38c4697a..584fe65fef59 100644
--- a/pkgs/by-name/au/augustus/package.nix
+++ b/pkgs/by-name/au/augustus/package.nix
@@ -2,35 +2,28 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
-  SDL2,
-  SDL2_mixer,
-  libpng,
   darwin,
+  dav1d,
   libicns,
   imagemagick,
+  sdl3,
+  sdl3-mixer,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "augustus";
-  version = "4.0.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "Keriew";
     repo = "augustus";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-UWJmxirRJJqvL4ZSjBvFepeKVvL77+WMp4YdZuFNEkg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kVGakf3pN+nmoKxD5AAerr3ZZNpC7rCCSzzz/W1YZZU=";
+    fetchSubmodules = true;
   };
 
-  patches = [
-    ./darwin-fixes.patch
-    # CMake 4.5 rejects the extra arguments to install(CODE)
-    (fetchpatch {
-      url = "https://github.com/Keriew/augustus/commit/55f3c2cdf53f75818e9dfdf38efb544e6584c59a.patch";
-      hash = "sha256-VboJnLIc/sgsPJNHbwu1zVB1fbqW2JFZ/VtIyjXHZno=";
-    })
-  ];
+  patches = [ ./darwin-fixes.patch ];
 
   nativeBuildInputs = [
     cmake
@@ -42,9 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL2
-    SDL2_mixer
-    libpng
+    dav1d
+    sdl3
+    sdl3-mixer
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "AV1_VIDEO_SUPPORT" true)
+    (lib.cmakeBool "EASYAV1_USE_EXTERNAL_DAV1D_LIBRARY" true)
+    (lib.cmakeFeature "SDL_VERSION" "3")
   ];
 
   installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
