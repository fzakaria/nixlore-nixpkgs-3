From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.colcon-ros: init at 0.5.0
Date: Thu, 10 Dec 2026 14:44:42 +0000
Message-ID: <600364.patch.59d9e27e84da@nixpkgs.nixlore.dev>
In-Reply-To: <600364@nixpkgs.nixlore.dev>
References: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364/commits/59d9e27e84dabbc683ff54c8e88a42bb272a59ab
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210144442.YTAzqmmgQUxB9sqe9mQ_xjsAGp496aoRsclfn5oPq3M@z>

---
 .../python-modules/colcon-ros/default.nix     | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-ros/default.nix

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
