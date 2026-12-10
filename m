From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] colcon: modernizing, enabled now working tests, added changelog
Date: Thu, 10 Dec 2026 14:44:46 +0000
Message-ID: <600364.patch.9b7179a4c589@nixpkgs.nixlore.dev>
In-Reply-To: <600364@nixpkgs.nixlore.dev>
References: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364/commits/9b7179a4c58936f615c9b9e9c5cbf872fbc790bd
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon/default.nix         | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
index 7224b67214d4..dea8f3c09c7e 100644
--- a/pkgs/development/python-modules/colcon/default.nix
+++ b/pkgs/development/python-modules/colcon/default.nix
@@ -11,6 +11,7 @@
   python-dateutil,
   pyyaml,
   # tests
+  flake8,
   pytestCheckHook,
   pytest-cov-stub,
   pytest-repeat,
@@ -19,21 +20,21 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "colcon-core";
-  version = "0.21.3";
+  version = "0.21.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-core";
-    tag = version;
-    hash = "sha256-ZjfOgw/fvRe1WhZTX7FdExsN95PNOrKcy46/m3JeerA=";
+    tag = finalAttrs.version;
+    hash = "sha256-dNYsI8ZOfjNdFuxPL/XTXHN70JWVLSZCRQHzICItX9M=";
   };
 
   # Upstream tracking issue: https://github.com/ros2/ros2/issues/1738
   # This will break some functionality of building setuptools packages using colcon, other package types should work fine
-  patches = [ ./0001-update-setuptools.patch ];
+  #patches = [ ./0001-update-setuptools.patch ];
 
   build-system = [ setuptools ];
 
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    flake8
     pytestCheckHook
     pytest-cov-stub
     pytest-repeat
@@ -54,12 +56,9 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  disabledTestPaths = [
-    # Skip the linter tests that require additional dependencies
-    "test/test_flake8.py"
-    # Skip failing Python build tests
-    "test/test_build_python.py"
-  ];
+  enabledTestPaths = [ "test/" ];
+
+  enabledTests = [ "test" ];
 
   pythonImportsCheck = [ "colcon_core" ];
 
@@ -72,7 +71,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Command line tool to build sets of software packages";
-    homepage = "https://github.com/colcon/colcon-core";
+    homepage = "https://colcon.readthedocs.io/en/released/";
+    downloadPage = "https://github.com/colcon/colcon-core";
+    changelog = "https://github.com/colcon/colcon-core/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       amronos
@@ -80,4 +81,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "colcon";
   };
-}
+})
