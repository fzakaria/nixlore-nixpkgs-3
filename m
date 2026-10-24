From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.rdkit: 2026.09.1 -> 2026.09.4
Date: Sat, 24 Oct 2026 10:51:38 +0000
Message-ID: <578277.patch.b6ef42c7020b@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/b6ef42c7020b06465bc87ed31fdfaa4026dd7332
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Mistral 5 Flash)
---
 .../python-modules/rdkit/default.nix          | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index eba2654d7e90..596c9b0f8b4e 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchurl,
   fetchzip,
   replaceVars,
   cmake,
@@ -10,6 +12,7 @@
   catch2_3,
   cairo,
   eigen,
+  expat,
   python,
   rapidjson,
   maeparser,
@@ -30,11 +33,15 @@ let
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
@@ -75,9 +82,8 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "rdkit";
-  version = "2026.09.1";
+  version = "2026.09.4";
   pyproject = false;
-  __structuredAttrs = true;
 
   src =
     let
@@ -87,7 +93,7 @@ buildPythonPackage (finalAttrs: {
       owner = "rdkit";
       repo = "rdkit";
       tag = "Release_${versionTag}";
-      hash = "sha256-OH9g0qiOBT5f5sLf6944VjMt6obBzRoB3nUfhZd+gTk=";
+      hash = "sha256-yas3YmfGuiq9EjJBisotl2pqB3Y8Evkp1smrwxjoHVY=";
     };
 
   unpackPhase = ''
@@ -123,6 +129,10 @@ buildPythonPackage (finalAttrs: {
 
     ln -s ${rapidjson} External/rapidjson-1.1.0
     ln -s ${comic-neue}/share/fonts/truetype/ComicNeue-Regular.ttf Data/Fonts/
+
+    # Avoid downloading the default DASH tree during CMake configuration
+    mkdir -p Data/DASHTree
+    cp ${external.dashTree} Data/DASHTree/initial_test.dash
   '';
 
   patches = [
@@ -139,6 +149,7 @@ buildPythonPackage (finalAttrs: {
     catch2_3
     coordgenlibs
     eigen
+    expat
     maeparser
   ];
 
@@ -174,6 +185,11 @@ buildPythonPackage (finalAttrs: {
     (lib.cmakeFeature "FREESASA_SRC_DIR" "freesasa")
     (lib.cmakeFeature "maeparser_DIR" "${maeparser}/lib/cmake")
     (lib.cmakeFeature "coordgen_DIR" "${coordgenlibs}/lib/cmake")
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Avoid FMA-induced differences in distance-geometry embedding:
+    # https://github.com/rdkit/rdkit/issues/9406
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-ffp-contract=off")
   ];
 
   # The CMake build does not produce any .dist-info, which makes the runtime dependency check of
