From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] colcon: modernizing, enabled now working tests, added changelog
Date: Thu, 10 Dec 2026 14:44:40 +0000
Message-ID: <600364.patch.b626756bfaa9@nixpkgs.nixlore.dev>
In-Reply-To: <600364@nixpkgs.nixlore.dev>
References: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364/commits/b626756bfaa96891d6f4d9cd18df55a0d5706c34
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon/0001-update-setuptools.patch       | 13 --------
 .../python-modules/colcon/default.nix         | 32 +++++++++----------
 2 files changed, 16 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/colcon/0001-update-setuptools.patch

diff --git a/pkgs/development/python-modules/colcon/0001-update-setuptools.patch b/pkgs/development/python-modules/colcon/0001-update-setuptools.patch
deleted file mode 100644
index 3c955a3d4c7f..000000000000
--- a/pkgs/development/python-modules/colcon/0001-update-setuptools.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.cfg b/setup.cfg
-index 3f97885..3b55c34 100644
---- a/setup.cfg
-+++ b/setup.cfg
-@@ -38,7 +38,7 @@ install_requires =
-   pytest-cov
-   pytest-repeat
-   pytest-rerunfailures
--  setuptools>=30.3.0,<80
-+  setuptools>=30.3.0
-   # toml is also supported but deprecated
-   tomli>=1.0.0; python_version < "3.11"
- packages = find:
diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
index 7224b67214d4..e8a5874a6845 100644
--- a/pkgs/development/python-modules/colcon/default.nix
+++ b/pkgs/development/python-modules/colcon/default.nix
@@ -2,15 +2,19 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
   # build-system
   setuptools,
+
   # dependencies
   distlib,
   empy,
   packaging,
   python-dateutil,
   pyyaml,
+
   # tests
+  flake8,
   pytestCheckHook,
   pytest-cov-stub,
   pytest-repeat,
@@ -19,22 +23,18 @@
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
 
-  # Upstream tracking issue: https://github.com/ros2/ros2/issues/1738
-  # This will break some functionality of building setuptools packages using colcon, other package types should work fine
-  patches = [ ./0001-update-setuptools.patch ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -46,6 +46,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    flake8
     pytestCheckHook
     pytest-cov-stub
     pytest-repeat
@@ -54,12 +55,9 @@ buildPythonPackage rec {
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
 
@@ -72,7 +70,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Command line tool to build sets of software packages";
-    homepage = "https://github.com/colcon/colcon-core";
+    homepage = "https://colcon.readthedocs.io/en/released/";
+    downloadPage = "https://github.com/colcon/colcon-core";
+    changelog = "https://github.com/colcon/colcon-core/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       amronos
@@ -80,4 +80,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "colcon";
   };
-}
+})
