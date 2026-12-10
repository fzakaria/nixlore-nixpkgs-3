From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.colcon-argcomplete: modernizing, enabled now working tests, added changelog
Date: Thu, 10 Dec 2026 14:44:41 +0000
Message-ID: <600364.patch.d9caccaa0713@nixpkgs.nixlore.dev>
In-Reply-To: <600364@nixpkgs.nixlore.dev>
References: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364/commits/d9caccaa0713c74a2e7d7be6c551e8a1b954ca00
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-argcomplete/default.nix            | 31 +++++++--
 .../colcon-argcomplete/no-pkg-resources.patch | 11 ++++
 .../python-modules/colcon-ros/default.nix     | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 102 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/colcon-argcomplete/no-pkg-resources.patch
 create mode 100644 pkgs/development/python-modules/colcon-ros/default.nix

diff --git a/pkgs/development/python-modules/colcon-argcomplete/default.nix b/pkgs/development/python-modules/colcon-argcomplete/default.nix
index 51318977456c..bdc9f9e929ae 100644
--- a/pkgs/development/python-modules/colcon-argcomplete/default.nix
+++ b/pkgs/development/python-modules/colcon-argcomplete/default.nix
@@ -5,10 +5,13 @@
   colcon,
   setuptools,
   argcomplete,
+  flake8,
   pytestCheckHook,
   pytest-cov-stub,
+  scspell,
+  writableTmpDirAsHomeHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "colcon-argcomplete";
   version = "0.3.3";
   pyproject = true;
@@ -16,10 +19,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-argcomplete";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-A6ia9OVZa+DwChVwCmkjvDtUloiFQyqtmhlaApbD7iI=";
   };
 
+  patches = [
+    # pkg_resources was removed in setuptools >= 82
+    ./no-pkg-resources.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -28,13 +36,20 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    flake8
     pytestCheckHook
     pytest-cov-stub
+    scspell
+    writableTmpDirAsHomeHook
   ];
 
-  disabledTestPaths = [
-    "test/test_flake8.py"
-    "test/test_spell_check.py"
+  enabledTestPaths = [ "test/" ];
+
+  enabledTests = [ "test" ];
+
+  disabledTests = [
+    # Fails with newer flake8 rules
+    "flake8"
   ];
 
   pythonImportsCheck = [
@@ -43,8 +58,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Extension for colcon-core to provide command line completion using argcomplete";
-    homepage = "https://github.com/colcon/colcon-argcomplete";
+    homepage = "https://colcon.readthedocs.io/en/released/";
+    downloadPage = "https://github.com/colcon/colcon-argcomplete";
+    changelog = "https://github.com/colcon/colcon-argcomplete/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ guelakais ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/colcon-argcomplete/no-pkg-resources.patch b/pkgs/development/python-modules/colcon-argcomplete/no-pkg-resources.patch
new file mode 100644
index 000000000000..b38e04d2c91b
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-argcomplete/no-pkg-resources.patch
@@ -0,0 +1,11 @@
+--- a/setup.py
++++ b/setup.py
+@@ -13,7 +13,7 @@
+     sys.exit(1)
+ 
+ if 'BUILD_DEBIAN_PACKAGE' not in os.environ:
+-    from pkg_resources import parse_version
++    parse_version = lambda s: tuple(int(x) for x in __import__('re').findall(r'\d+', s))
+     from setuptools import __version__ as setuptools_version
+     minimum_version = '40.5.0'
+     if parse_version(setuptools_version) < parse_version(minimum_version):
diff --git a/pkgs/development/python-modules/colcon-ros/default.nix b/pkgs/development/python-modules/colcon-ros/default.nix
new file mode 100644
index 000000000000..bc4a5f3342bc
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-ros/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  setuptools,
+  # dependencies
+  catkin-pkg,
+  colcon,
+  colcon-cmake,
+  colcon-pkg-config,
+  colcon-python-setup-py,
+  colcon-recursive-crawl,
+  # tests
+  pytestCheckHook,
+  pytest-cov-stub,
+  scspell,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "colcon-ros";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-ros";
+    tag = finalAttrs.version;
+    hash = "sha256-BsGCgFGxOIAGTP4A8bulakMoeUj+Ki6sPIpTQ4L7LSo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    catkin-pkg
+    colcon
+    colcon-cmake
+    colcon-pkg-config
+    colcon-python-setup-py
+    colcon-recursive-crawl
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    scspell
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTestPaths = [
+    "test/test_flake8.py"
+  ];
+
+  pythonImportsCheck = [ "colcon_ros" ];
+
+  meta = {
+    description = "Extension for colcon to support ROS packages";
+    homepage = "https://colcon.readthedocs.io";
+    downloadPage = "https://github.com/colcon/colcon-ros";
+    changelog = "https://github.com/colcon/colcon-ros/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 850667da2c75..860d06e5755d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3521,6 +3521,8 @@ self: super: with self; {
 
   colcon-recursive-crawl = callPackage ../development/python-modules/colcon-recursive-crawl { };
 
+  colcon-ros = callPackage ../development/python-modules/colcon-ros { };
+
   colcon-ros-domain-id-coordinator =
     callPackage ../development/python-modules/colcon-ros-domain-id-coordinator
       { };
