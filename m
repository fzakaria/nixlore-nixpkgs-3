From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] djv: 3.1.1 -> 3.8.0
Date: Mon, 28 Dec 2026 00:55:40 +0000
Message-ID: <608285.patch.93bf341a0932@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/93bf341a09329aed1c17b9c987665b9d9ee917b8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djv/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
index d98a14672b1b..9d6b9d156ca0 100644
--- a/pkgs/by-name/dj/djv/package.nix
+++ b/pkgs/by-name/dj/djv/package.nix
@@ -5,7 +5,6 @@
   cmake,
   pkg-config,
   feather-tk,
-  ffmpeg_7,
   freetype,
   glfw,
   imath,
@@ -17,26 +16,29 @@
   opencolorio,
   opentimelineio,
   plutovg,
-  SDL2,
+  sdl3,
   tlrender,
+  python3,
+  wrapGAppsHook3,
+  ffmpeg,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "djv";
-  version = "3.1.1";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "grizzlypeak3d";
     repo = "djv";
     tag = finalAttrs.version;
-    hash = "sha256-/SakJ23mi/dz8eUt2UtcgfLtFZiCHy1ME+jWdNS8+Fw=";
+    hash = "sha256-7yzt+d361SQhhgFdLs+G3xeeKlqA4HNAi3k0g0vuhBY=";
   };
 
   postPatch = ''
-    substituteInPlace cmake/Modules/djvPackage.cmake \
-      --replace-fail \
-        ' ''${CMAKE_INSTALL_PREFIX}/etc/tlRender/LICENSE_' \
-        " ${tlrender}/etc/tlRender/LICENSE_"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'find_package(tlRender REQUIRED)' \
+        'find_package(tlRender REQUIRED)
+         find_package(ftk REQUIRED)'
   '';
 
   __structuredAttrs = true;
@@ -45,11 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    python3
+    wrapGAppsHook3
   ];
 
   buildInputs = [
     feather-tk
-    ffmpeg_7
+    ffmpeg
     freetype
     glfw
     imath
@@ -62,7 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
     opencolorio
     opentimelineio
     plutovg
-    SDL2
+    sdl3
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "DJV_TLRENDER_PACKAGE" true)
   ];
 
   # GLFW requires a working X11 session.
