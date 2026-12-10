From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.colcon-powershell: init at 0.5.0
Date: Thu, 10 Dec 2026 14:44:43 +0000
Message-ID: <600364.patch.11edb6a04cfc@nixpkgs.nixlore.dev>
In-Reply-To: <600364@nixpkgs.nixlore.dev>
References: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364/commits/11edb6a04cfcdbf557af36fbfac2851a74c6e09a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210144443.KuHC4s2oMfnJ5OyQnw_wsBHCDKdQquS4ZoAQjeJcyiE@z>

---
 .../colcon-powershell/default.nix             | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-powershell/default.nix

diff --git a/pkgs/development/python-modules/colcon-powershell/default.nix b/pkgs/development/python-modules/colcon-powershell/default.nix
new file mode 100644
index 000000000000..f2baeaafbf47
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-powershell/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  setuptools,
+  # dependencies
+  colcon,
+  # tests
+  pytestCheckHook,
+  pytest-cov-stub,
+  scspell,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "colcon-powershell";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-powershell";
+    tag = finalAttrs.version;
+    hash = "sha256-QABGwVslQNw89/fxXC3dmo7MJld5Nf24feUOaHZJDF4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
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
+  pythonImportsCheck = [ "colcon_powershell" ];
+
+  meta = {
+    description = "Extension for colcon to provide PowerShell scripts";
+    homepage = "https://colcon.readthedocs.io";
+    downloadPage = "https://github.com/colcon/colcon-powershell";
+    changelog = "https://github.com/colcon/colcon-powershell/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 860d06e5755d..d8fd929dfe30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3517,6 +3517,8 @@ self: super: with self; {
 
   colcon-pkg-config = callPackage ../development/python-modules/colcon-pkg-config { };
 
+  colcon-powershell = callPackage ../development/python-modules/colcon-powershell { };
+
   colcon-python-setup-py = callPackage ../development/python-modules/colcon-python-setup-py { };
 
   colcon-recursive-crawl = callPackage ../development/python-modules/colcon-recursive-crawl { };
