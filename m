From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] djv: 3.1.1 -> 3.8.0
Date: Fri, 18 Dec 2026 12:16:19 +0000
Message-ID: <604187.patch.02d0bf109fc0@nixpkgs.nixlore.dev>
In-Reply-To: <604187@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187/commits/02d0bf109fc0260346fc819cc4cd2a2e708ecca7
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djv/package.nix | 34 ++++++++++++++++++++-------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
index d98a14672b1b..ac4de67e561c 100644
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
@@ -17,39 +16,37 @@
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
 
-  postPatch = ''
-    substituteInPlace cmake/Modules/djvPackage.cmake \
-      --replace-fail \
-        ' ''${CMAKE_INSTALL_PREFIX}/etc/tlRender/LICENSE_' \
-        " ${tlrender}/etc/tlRender/LICENSE_"
-  '';
-
   __structuredAttrs = true;
   strictDeps = true;
 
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
@@ -62,9 +59,20 @@ stdenv.mkDerivation (finalAttrs: {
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
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'find_package(tlRender REQUIRED)' \
+        'find_package(tlRender REQUIRED)
+         find_package(ftk REQUIRED)'
+  '';
+
   # GLFW requires a working X11 session.
   doCheck = false;
 
