From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] hedgewars: 1.0.3 -> 1.1.0
Date: Sat, 26 Dec 2026 13:29:31 +0000
Message-ID: <607636.patch.1a26ea8877c0@nixpkgs.nixlore.dev>
In-Reply-To: <607636@nixpkgs.nixlore.dev>
References: <607636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607636/commits/1a26ea8877c0ac161ce33e9daa822def20f41bdb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://hedgewars.org/node/9523
---
 pkgs/by-name/he/hedgewars/package.nix | 49 ++++++++++++---------------
 1 file changed, 22 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index 8f151c2f7187..64d40873eb02 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -1,16 +1,17 @@
 {
+  cargo,
   cmake,
-  fetchpatch,
   fetchurl,
   ffmpeg,
   fpc,
-  haskell,
   lib,
   libglut,
   lua5_1,
   physfs,
   pkg-config,
-  qt5,
+  qt6,
+  rustc,
+  rustPlatform,
   SDL2,
   SDL2_image,
   SDL2_mixer,
@@ -21,37 +22,27 @@
 }:
 
 let
-  inherit (qt5) qtbase qttools wrapQtAppsHook;
-
-  ghc = haskell.packages.ghc94.ghcWithPackages (
-    pkgs: with pkgs; [
-      entropy
-      hslogger
-      regex-tdfa
-      sandi
-      SHA
-      utf8-string
-      vector
-      zlib
-    ]
-  );
+  inherit (qt6) qtbase qttools wrapQtAppsHook;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hedgewars";
-  version = "1.0.3";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "https://hedgewars.org/download/releases/hedgewars-src-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-xcGHfAuuE1THXSuVJ7b5qfeemZMuXQix9vfeFwgGYTA=";
+    hash = "sha256-O8UWXJ5FZZkaJUHvcjz1MTXNWWCn8mz2DCOMMznNuUc=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "hedgewars-ffmpeg-9.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/hedgewars/-/raw/1b03bb9764d38fa6020552174676a9e024d8b18e/ffmpeg-9.patch?inline=false";
-      hash = "sha256-J8W8WvQgcteKoUUVDxBINVhMzmec+UuWWltKZ2aq9Go=";
-    })
-  ];
+  cargoRoot = "rust";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-LhoSeOJ5+1LGRVvU0CnY5dDUd7yfqhCBp0ZWGhhDcH8=";
+  };
 
   strictDeps = true;
 
@@ -62,7 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
     qttools
     wrapQtAppsHook
   ]
-  ++ lib.optional withServer ghc;
+  ++ lib.optionals withServer [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
 
   buildInputs = [
     ffmpeg
