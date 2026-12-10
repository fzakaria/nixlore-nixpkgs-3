From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.colcon-cmake: init at 0.2.30
Date: Thu, 10 Dec 2026 14:44:44 +0000
Message-ID: <600364.patch.8a2c3d3bc8da@nixpkgs.nixlore.dev>
In-Reply-To: <600364@nixpkgs.nixlore.dev>
References: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364/commits/8a2c3d3bc8da50b894e3d92d30c504ea57544116
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210144444.rwAXAk1ocmTQ6ecp41YZGkjT4mFRHDYlRaCpBCd-utc@z>

Co-Authored-By: Aarav Gupta <aarav@spikonado.com>
---
 .../python-modules/colcon-cmake/default.nix   | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-cmake/default.nix

diff --git a/pkgs/development/python-modules/colcon-cmake/default.nix b/pkgs/development/python-modules/colcon-cmake/default.nix
new file mode 100644
index 000000000000..f39667932c8e
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-cmake/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  setuptools,
+  # dependencies
+  colcon,
+  colcon-library-path,
+  colcon-test-result,
+  packaging,
+  # tests
+  pytestCheckHook,
+  pytest-cov-stub,
+  scspell,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "colcon-cmake";
+  version = "0.2.30";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-cmake";
+    tag = finalAttrs.version;
+    hash = "sha256-yBTXLxIFWFCPAsn9hDeUCNRpCLw3Dj7WzvTx3pjHi0g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+    colcon-library-path
+    colcon-test-result
+    packaging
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
+  pythonImportsCheck = [ "colcon_cmake" ];
+
+  meta = {
+    description = "Extension for colcon to support CMake packages";
+    homepage = "https://colcon.readthedocs.io";
+    downloadPage = "https://github.com/colcon/colcon-cmake";
+    changelog = "https://github.com/colcon/colcon-cmake/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8fd929dfe30..294d5d70c96b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3481,6 +3481,8 @@ self: super: with self; {
 
   colcon-cd = callPackage ../development/python-modules/colcon-cd { };
 
+  colcon-cmake = callPackage ../development/python-modules/colcon-cmake { };
+
   colcon-coveragepy-result = callPackage ../development/python-modules/colcon-coveragepy-result { };
 
   colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
