From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.colcon-common-extensions: init at 0.3.0
Date: Thu, 10 Dec 2026 14:44:45 +0000
Message-ID: <600364.patch.2696c5e396ee@nixpkgs.nixlore.dev>
In-Reply-To: <600364@nixpkgs.nixlore.dev>
References: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364/commits/2696c5e396ee86446180536310520c0281dc6206
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-common-extensions/default.nix      | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-common-extensions/default.nix

diff --git a/pkgs/development/python-modules/colcon-common-extensions/default.nix b/pkgs/development/python-modules/colcon-common-extensions/default.nix
new file mode 100644
index 000000000000..290e56814363
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-common-extensions/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  colcon,
+  colcon-argcomplete,
+  colcon-bash,
+  colcon-cd,
+  colcon-cmake,
+  colcon-defaults,
+  colcon-devtools,
+  colcon-library-path,
+  colcon-metadata,
+  colcon-notification,
+  colcon-output,
+  colcon-package-information,
+  colcon-package-selection,
+  colcon-parallel-executor,
+  colcon-powershell,
+  colcon-python-setup-py,
+  colcon-recursive-crawl,
+  colcon-ros,
+  colcon-test-result,
+  colcon-zsh,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "colcon-common-extensions";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-common-extensions";
+    tag = finalAttrs.version;
+    hash = "sha256-WgE+33zJb44O7wv1+7vgRnR+Mq7UKn7FFDS6MP8sAjQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+    colcon-argcomplete
+    colcon-bash
+    colcon-cd
+    colcon-cmake
+    colcon-defaults
+    colcon-devtools
+    colcon-library-path
+    colcon-metadata
+    colcon-notification
+    colcon-output
+    colcon-package-information
+    colcon-package-selection
+    colcon-parallel-executor
+    colcon-powershell
+    colcon-python-setup-py
+    colcon-recursive-crawl
+    colcon-ros
+    colcon-test-result
+    colcon-zsh
+  ];
+
+  pythonImportsCheck = [ "colcon_common_extensions" ];
+
+  meta = {
+    description = "Meta package aggregating colcon-core and common extensions";
+    homepage = "https://colcon.readthedocs.io";
+    downloadPage = "https://github.com/colcon/colcon-common-extensions";
+    changelog = "https://github.com/colcon/colcon-common-extensions/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 294d5d70c96b..98dac0ea7688 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3483,6 +3483,8 @@ self: super: with self; {
 
   colcon-cmake = callPackage ../development/python-modules/colcon-cmake { };
 
+  colcon-common-extensions = callPackage ../development/python-modules/colcon-common-extensions { };
+
   colcon-coveragepy-result = callPackage ../development/python-modules/colcon-coveragepy-result { };
 
   colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
