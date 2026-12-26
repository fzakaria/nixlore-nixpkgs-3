From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: 1.1.4 -> 26.3
Date: Sat, 26 Dec 2026 09:29:20 +0000
Message-ID: <607563.patch.02eb2dc07894@nixpkgs.nixlore.dev>
In-Reply-To: <607563@nixpkgs.nixlore.dev>
References: <607563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607563/commits/02eb2dc07894ccc74a8e71af318ed218d365e46b
X-GitHub-Login: SibaldH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SibaldH <sibald.hulselmans@protonmail.com>
---
 pkgs/by-name/fr/freecad/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index fe1303647151..b19059e99e69 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -6,7 +6,6 @@
   doxygen,
   eigen,
   fetchFromGitHub,
-  fetchpatch,
   fmt,
   graphviz,
   gts,
@@ -40,6 +39,7 @@
 let
   pythonDeps = with python3Packages; [
     boost
+    defusedxml # for addon manager
     gitpython # for addon manager
     ifcopenshell
     matplotlib
@@ -62,13 +62,13 @@ in
 freecad-utils.makeCustomizable (
   stdenv.mkDerivation (finalAttrs: {
     pname = "freecad";
-    version = "1.1.4";
+    version = "26.3";
 
     src = fetchFromGitHub {
       owner = "FreeCAD";
       repo = "FreeCAD";
       tag = finalAttrs.version;
-      hash = "sha256-VB2jxacRtpLeVaCMuHqGDzNZKx5wqOJXYlbJEpDXB70=";
+      hash = "sha256-1k41ieCuHppbJJ1obbg0FowaMXXGGFhwaO1qUvRQgQo=";
       fetchSubmodules = true;
     };
 
@@ -108,12 +108,6 @@ freecad-utils.makeCustomizable (
 
     patches = [
       ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
-      (fetchpatch {
-        # PythonWrapper.cpp: add missing include for PySide 6.12
-        # https://github.com/FreeCAD/FreeCAD/pull/33408
-        url = "https://github.com/FreeCAD/FreeCAD/commit/636365fd4a30e017c76ef6a44cf045e77ec5e632.patch";
-        hash = "sha256-+7zdFhxtACzoBZoXVnHBJ+1bax4dd+HHiVKNsoO+jzw=";
-      })
     ];
 
     postPatch = ''
@@ -125,9 +119,11 @@ freecad-utils.makeCustomizable (
       "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
       (lib.cmakeBool "BUILD_DRAWING" true)
       (lib.cmakeBool "BUILD_FLAT_MESH" true)
+      (lib.cmakeBool "ENABLE_DEVELOPER_TESTS" false)
       (lib.cmakeBool "INSTALL_TO_SITEPACKAGES" false)
       (lib.cmakeBool "FREECAD_USE_PYBIND11" true)
       (lib.cmakeBool "BUILD_QT5" false)
+      (lib.cmakeBool "FREECAD_USE_EXTERNAL_COIN_PIVY" true)
       (lib.cmakeBool "BUILD_QT6" true)
     ];
 
