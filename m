From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.rdkit: 2026.09.1 -> 2026.09.4
Date: Sat, 24 Oct 2026 10:51:38 +0000
Message-ID: <578277.patch.ff841fd19e99@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/ff841fd19e99d9983fecab9f9ad597b92cc91e93
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Mistral 5 Flash)
---
 .../python-modules/rdkit/default.nix          | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index eba2654d7e90..6c794693d48c 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchurl,
   fetchzip,
   replaceVars,
   cmake,
@@ -10,6 +11,7 @@
   catch2_3,
   cairo,
   eigen,
+  expat,
   python,
   rapidjson,
   maeparser,
@@ -30,11 +32,15 @@ let
       hash = "sha256-2MuFZgRIHXnkV7Nc1da4fa7wDx57VHUtwLthrmjk+5o=";
     };
     chemdraw = fetchFromGitHub {
-      owner = "Glysade";
-      repo = "chemdraw";
+      owner = "RevvitySignals";
+      repo = "rdkit-chemdraw-support";
       tag = "v1.0.14";
       hash = "sha256-u3MSQqXzA0rGBH7KF96LlxBgR5twerQwY3cM0Rhf530=";
     };
+    dashTree = fetchurl {
+      url = "https://raw.githubusercontent.com/MTLehner/dash-trees/v1/initial_test.dash";
+      hash = "sha256-jJ419pv52Bzw+xmSIQXN3QRb9bTe9+GEYf7Hu4RaPhs=";
+    };
     yaehmop = fetchFromGitHub {
       owner = "greglandrum";
       repo = "yaehmop";
@@ -75,9 +81,8 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "rdkit";
-  version = "2026.09.1";
+  version = "2026.09.4";
   pyproject = false;
-  __structuredAttrs = true;
 
   src =
     let
@@ -87,7 +92,7 @@ buildPythonPackage (finalAttrs: {
       owner = "rdkit";
       repo = "rdkit";
       tag = "Release_${versionTag}";
-      hash = "sha256-OH9g0qiOBT5f5sLf6944VjMt6obBzRoB3nUfhZd+gTk=";
+      hash = "sha256-yas3YmfGuiq9EjJBisotl2pqB3Y8Evkp1smrwxjoHVY=";
     };
 
   unpackPhase = ''
@@ -123,6 +128,10 @@ buildPythonPackage (finalAttrs: {
 
     ln -s ${rapidjson} External/rapidjson-1.1.0
     ln -s ${comic-neue}/share/fonts/truetype/ComicNeue-Regular.ttf Data/Fonts/
+
+    # Avoid downloading the default DASH tree during CMake configuration
+    mkdir -p Data/DASHTree
+    cp ${external.dashTree} Data/DASHTree/initial_test.dash
   '';
 
   patches = [
@@ -139,6 +148,7 @@ buildPythonPackage (finalAttrs: {
     catch2_3
     coordgenlibs
     eigen
+    expat
     maeparser
   ];
 
