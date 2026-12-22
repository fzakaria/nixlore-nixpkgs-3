From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresprite: 1.2 -> 1.3
Date: Tue, 22 Dec 2026 17:29:46 +0000
Message-ID: <606044.patch.06acfbcfc90a@nixpkgs.nixlore.dev>
In-Reply-To: <606044@nixpkgs.nixlore.dev>
References: <606044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606044/commits/06acfbcfc90a3e8f0815053962197141500eaba4
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/libresprite.nix             |  4 ++--
 pkgs/by-name/li/libresprite/cmake4.diff | 23 -----------------------
 pkgs/by-name/li/libresprite/package.nix | 11 ++---------
 3 files changed, 4 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/li/libresprite/cmake4.diff

diff --git a/nixos/tests/libresprite.nix b/nixos/tests/libresprite.nix
index 7fb3378e7910..46f9793a3548 100644
--- a/nixos/tests/libresprite.nix
+++ b/nixos/tests/libresprite.nix
@@ -23,9 +23,9 @@
 
   testScript = ''
     machine.wait_for_x()
-    machine.succeed("convert -font DejaVu-Sans -pointsize 48 +antialias label:'WORKS' image.png")
+    machine.succeed("convert -font DejaVu-Sans -pointsize 12 +antialias label:'WORKS' image.png")
     machine.execute("libresprite image.png >&2 &")
-    machine.wait_for_window("LibreSprite ${pkgs.libresprite.version}-dev")
+    machine.wait_for_window("LibreSprite")
     machine.wait_for_text("WORKS")
     machine.screenshot("screen")
   '';
diff --git a/pkgs/by-name/li/libresprite/cmake4.diff b/pkgs/by-name/li/libresprite/cmake4.diff
deleted file mode 100644
index 23b59ba020dd..000000000000
--- a/pkgs/by-name/li/libresprite/cmake4.diff
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git i/emscripten/CMakeLists.txt w/emscripten/CMakeLists.txt
-index 7c6ea6a0e..b53a4b6cc 100644
---- i/emscripten/CMakeLists.txt
-+++ w/emscripten/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 3.4.1)
-+cmake_minimum_required(VERSION 3.10)
- project(LibreSprite C CXX)
- set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
- set(CMAKE_CXX_STANDARD 20)
-diff --git i/third_party/observable/CMakeLists.txt w/third_party/observable/CMakeLists.txt
-index 3ef458975..4d1f186dc 100644
---- i/third_party/observable/CMakeLists.txt
-+++ w/third_party/observable/CMakeLists.txt
-@@ -1,7 +1,7 @@
- # Observable Library
- # Copyright (C) 2016-2021 David Capello
- 
--cmake_minimum_required(VERSION 3.2)
-+cmake_minimum_required(VERSION 3.10)
- 
- project(observable CXX)
- option(OBSERVABLE_TESTS "Compile observable tests" ON)
diff --git a/pkgs/by-name/li/libresprite/package.nix b/pkgs/by-name/li/libresprite/package.nix
index c6081747647a..a387c4ad1d86 100644
--- a/pkgs/by-name/li/libresprite/package.nix
+++ b/pkgs/by-name/li/libresprite/package.nix
@@ -21,28 +21,22 @@
   zlib,
   SDL2,
   SDL2_image,
-  lua5_2_compat,
 
   nixosTests,
 }:
-let
-  lua = lua5_2_compat;
-in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libresprite";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "LibreSprite";
     repo = "LibreSprite";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-jXjrA859hR46Cp5qi6Z1C+hLWCUR7yGlASOGlTveeW8=";
+    hash = "sha256-LdHDjUXbO/vYUGWlzGoKDusWRmlGzOIMBugV6QtcA28=";
   };
   patches = [
-    # From https://github.com/LibreSprite/LibreSprite/pull/565
-    ./cmake4.diff
     # Remove Homebrew-specific brew invocation for libarchive on Darwin;
     # Nix provides libarchive directly via buildInputs.
     ./no-brew.patch
@@ -68,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     SDL2
     SDL2_image
-    lua
     # no v8 due to missing libplatform and libbase
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
