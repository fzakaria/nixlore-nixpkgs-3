From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mcap-ros2-support: init at 0.6.0
Date: Thu, 14 May 2026 20:29:26 +0000
Message-ID: <520196.patch.a68d1f432574@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/a68d1f432574ab6d764fa64c96487c994d6b49b5
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mcap-ros2-support/default.nix             | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcap-ros2-support/default.nix

diff --git a/pkgs/development/python-modules/mcap-ros2-support/default.nix b/pkgs/development/python-modules/mcap-ros2-support/default.nix
new file mode 100644
index 000000000000..1e82be278cb5
--- /dev/null
+++ b/pkgs/development/python-modules/mcap-ros2-support/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  #build-system
+  setuptools,
+
+  #dependencies
+  mcap,
+
+  #tests-inputs
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mcap-ros2-support";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "mcap";
+    tag = "releases/python/mcap-ros2-support/v${finalAttrs.version}";
+    hash = "sha256-mQyZ5cvaYXutYWfU/EdxA2LbmYzZEXDd0glyKq1r+o4=";
+    fetchLFS = true;
+    sparseCheckout = [
+      "python/mcap-ros2-support"
+    ];
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python/mcap-ros2-support";
+
+  build-system = [ setuptools ];
+
+  dependencies = [ mcap ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "mcap_ros2" ];
+
+  enabledTestPaths = [
+    "tests/"
+  ];
+
+  meta = {
+    changelog = "https://github.com/foxglove/mcap/releases/tag/${finalAttrs.src.tag}";
+    description = "ROS2 support for the Python MCAP log file format reader";
+    homepage = "https://mcap.dev/";
+    downloadPage = "https://github.com/foxglove/mcap/tree/main/python/mcap-ros2-support";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a7eeed4f56a..93c63492a3bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10885,6 +10885,8 @@ self: super: with self; {
 
   mcap-protobuf-support = callPackage ../development/python-modules/mcap-protobuf-support { };
 
+  mcap-ros2-support = callPackage ../development/python-modules/mcap-ros2-support { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };
