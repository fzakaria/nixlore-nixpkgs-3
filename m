From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] hedgewars: sort deps and arguments
Date: Sat, 26 Dec 2026 13:29:30 +0000
Message-ID: <607636.patch.a00d7b77f5b5@nixpkgs.nixlore.dev>
In-Reply-To: <607636@nixpkgs.nixlore.dev>
References: <607636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607636/commits/a00d7b77f5b507672f371472af09d934c27a7bf4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hedgewars/package.nix | 38 +++++++++++++--------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index df9e56621db3..8f151c2f7187 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -1,22 +1,22 @@
 {
-  stdenv,
-  SDL2_image,
-  SDL2_ttf,
-  SDL2_net,
+  cmake,
+  fetchpatch,
+  fetchurl,
+  ffmpeg,
   fpc,
   haskell,
-  ffmpeg,
-  libglut,
   lib,
-  fetchurl,
-  fetchpatch,
-  cmake,
-  pkg-config,
+  libglut,
   lua5_1,
-  SDL2,
-  SDL2_mixer,
   physfs,
+  pkg-config,
   qt5,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_net,
+  SDL2_ttf,
+  stdenv,
   withServer ? true,
 }:
 
@@ -25,11 +25,11 @@ let
 
   ghc = haskell.packages.ghc94.ghcWithPackages (
     pkgs: with pkgs; [
-      SHA
       entropy
       hslogger
       regex-tdfa
       sandi
+      SHA
       utf8-string
       vector
       zlib
@@ -65,15 +65,15 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withServer ghc;
 
   buildInputs = [
-    SDL2_ttf
-    SDL2_net
-    SDL2
-    SDL2_mixer
-    SDL2_image
-    lua5_1
     ffmpeg
+    lua5_1
     physfs
     qtbase
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_net
+    SDL2_ttf
   ];
 
   cmakeFlags = [
