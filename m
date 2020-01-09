From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: fix build
Date: Thu, 09 Jan 2020 20:09:39 +0000
Message-ID: <77348.c572733838@nixpkgs.nixlore.dev>
In-Reply-To: <77348@nixpkgs.nixlore.dev>
References: <77348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77348#issuecomment-572733838
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiwi Okay, so this is what should be done according to the docs. It's possible qt's `mkDerivation` will be deprecated eventually, let's not get ahead of ourselves.

```diff
diff --git a/pkgs/applications/misc/librecad/default.nix b/pkgs/applications/misc/librecad/default.nix
index 84db89fe38c..0df0f86ef45 100644
--- a/pkgs/applications/misc/librecad/default.nix
+++ b/pkgs/applications/misc/librecad/default.nix
@@ -1,7 +1,7 @@
 { boost
 , fetchFromGitHub
 , installShellFiles
-, mkDerivation
+, mkDerivationWith
 , muparser
 , pkgconfig
 , qmake
@@ -9,11 +9,15 @@
 , qtsvg
 , qttools
 , runtimeShell
-, stdenv
-, wrapQtAppsHook
+, gcc8Stdenv
 }:
 
-stdenv.mkDerivation rec {
+let
+  stdenv = gcc8Stdenv;
+in
+
+# Doesn't build with gcc9
+mkDerivationWith stdenv.mkDerivation rec {
   pname = "librecad";
   version = "2.2.0-rc1";
 
@@ -73,7 +77,6 @@ stdenv.mkDerivation rec {
     pkgconfig
     qmake
     qttools
-    wrapQtAppsHook
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 579c741be47..f6656969a19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19878,9 +19878,7 @@ in
 
   libowfat = callPackage ../development/libraries/libowfat { };
 
-  librecad = libsForQt5.callPackage ../applications/misc/librecad {
-    stdenv = gcc8Stdenv;
-  };
+  librecad = libsForQt5.callPackage ../applications/misc/librecad { };
 
   libreoffice = hiPrio libreoffice-still;
   libreoffice-unwrapped = libreoffice.libreoffice;
@@ -23699,8 +23697,8 @@ in
 
   bftools = callPackage ../applications/science/biology/bftools { };
 
-  blast = callPackage ../applications/science/biology/blast { 
-    inherit (darwin.apple_sdk.frameworks) ApplicationServices; 
+  blast = callPackage ../applications/science/biology/blast {
+    inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
 
   cd-hit = callPackage ../applications/science/biology/cd-hit { };

```
