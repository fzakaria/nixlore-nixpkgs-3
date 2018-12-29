From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Sat, 29 Dec 2018 01:20:24 +0000
Message-ID: <52989.c450452060@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#issuecomment-450452060
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's some little things that needed correction
```diff
diff --git a/pkgs/games/frogatto/data.nix b/pkgs/games/frogatto/data.nix
index dc63b650d9c..273e8ef35cf 100644
--- a/pkgs/games/frogatto/data.nix
+++ b/pkgs/games/frogatto/data.nix
@@ -1,18 +1,16 @@
-{ stdenv, fetchFromGitHub,
-}:
-
-let
-  version = "0.0.2018-12-09";
-  source = fetchFromGitHub {
+{ stdenv, fetchFromGitHub }:
+  
+stdenv.mkDerivation rec {
+  pname = "frogatto-data";
+  version = "unstable-2018-12-18";
+  
+  src = fetchFromGitHub {
     owner = "frogatto";
     repo = "frogatto";
     # master branch as of 2018-12-18
     rev = "8f261b5d3fca3c88e6a534316a28378cf687d3e5";
     sha256 = "0nyfwfyy5gxp61ydna299nq9p5wra9mk0bf1drdngg6bwws1hrqx";
   };
-in stdenv.mkDerivation {
-  name = "frogatto-data-${version}";
-  src = source;
 
   installPhase = ''
     mkdir -p $out/share/frogatto/modules
diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
index f76d5723423..292314b9ced 100644
--- a/pkgs/games/frogatto/default.nix
+++ b/pkgs/games/frogatto/default.nix
@@ -15,9 +15,9 @@ let
     genericName = "frogatto";
     categories = "Application;Game;ArcadeGame;";
   };
-  version = "0.0.2018-12-09";
 in buildEnv rec {
   name = "frogatto-${version}";
+  version = "unstable-2018-12-18";
 
   buildInputs = [ makeWrapper ];
   paths = [ engine data desktopItem ];
@@ -34,8 +34,8 @@ in buildEnv rec {
   meta = with stdenv.lib; {
     homepage = https://frogatto.com;
     description = description;
-    license = [ licenses.cc-by-30 licenses.unfree ];
+    license = with licenses; [ cc-by-30 unfree ];
     platforms = platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [ astro ];
+    maintainers = with maintainers; [ astro ];
   };
 }
diff --git a/pkgs/games/frogatto/engine.nix b/pkgs/games/frogatto/engine.nix
index f30ed82439f..c6a9aa485e2 100644
--- a/pkgs/games/frogatto/engine.nix
+++ b/pkgs/games/frogatto/engine.nix
@@ -3,20 +3,18 @@
   glew, zlib, icu, pkgconfig, cairo, libvpx,
 }:
 
-let
-  version = "0.0.2018-11-28";
-  source = fetchFromGitHub {
+stdenv.mkDerivation rec {
+  pname = "anura-engine";
+  version = "unstable-2018-11-28";
+
+  src = fetchFromGitHub {
     owner = "anura-engine";
     repo = "anura";
-    fetchSubmodules = true;
     # trunk branch as of 2018-11-28
     rev = "8070111467802dc772c0a6c7806ecd16b0bcdaa9";
     sha256 = "0xbqwfmws69n7iiz17n93h4jiw39cwyf7hxw0qi2c8cccr37b1nr";
+    fetchSubmodules = true;
   };
-in stdenv.mkDerivation {
-  name = "anura-${version}";
-
-  src = source;
 
   buildInputs = [
     bash
@@ -33,6 +31,7 @@ in stdenv.mkDerivation {
     cairo
     libvpx
   ];
+
   enableParallelBuilding = true;
 
   installPhase = ''
@@ -46,6 +45,6 @@ in stdenv.mkDerivation {
     description = "Game engine used by Frogatto";
     license = licenses.zlib;
     platforms = platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [ astro ];
+    maintainers = with maintainers; [ astro ];
   };
 }

```

Main things were:
* Make `source` the `src`
* Use `pname` and `version`, also correct `version`
When both those attributes exist they get combined into `name`.
Also versions that are not a release are formatted like `unstable-YYYY-MM-DD`.
> https://nixos.org/nixpkgs/manual/#sec-package-naming
