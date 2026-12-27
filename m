From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jsonconversion: 1.2.1 -> 2.0.1
Date: Sun, 27 Dec 2026 23:42:35 +0000
Message-ID: <608273.patch.28a9b3c08ce5@nixpkgs.nixlore.dev>
In-Reply-To: <608273@nixpkgs.nixlore.dev>
References: <608273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608273/commits/28a9b3c08ce5161aaedc478a247c803320f71369
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DLR-RM/python-jsonconversion/compare/1.2.1...2.0.1

Changelog: https://github.com/DLR-RM/python-jsonconversion/releases/tag/2.0.1
---
 .../python-modules/jsonconversion/default.nix | 41 +++++++++++--------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/jsonconversion/default.nix b/pkgs/development/python-modules/jsonconversion/default.nix
index be1040d97b23..e27efcf0bdfc 100644
--- a/pkgs/development/python-modules/jsonconversion/default.nix
+++ b/pkgs/development/python-modules/jsonconversion/default.nix
@@ -2,50 +2,55 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  numpy,
+
+  # build-system
   pdm-backend,
+
+  # dependencies
+  numpy,
+
+  # tests
   pytestCheckHook,
   pythonAtLeast,
-  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jsonconversion";
-  version = "1.2.1";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DLR-RM";
     repo = "python-jsonconversion";
-    tag = version;
-    hash = "sha256-yWRpILAkwCvgh5bMiN9/XmS6U9zIQdDS8KVeTYxzDDw=";
+    tag = finalAttrs.version;
+    hash = "sha256-LEWMJBMK5TWk9vyvRpUiY9erGBtLJbdGGEsvXQdfF/E=";
   };
 
-  build-system = [ pdm-backend ];
-
-  pythonRemoveDeps = [
-    "pytest-runner"
-    "pytest"
+  build-system = [
+    pdm-backend
   ];
 
-  pythonRelaxDeps = [ "numpy" ];
-
   dependencies = [
     numpy
-    setuptools
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "jsonconversion" ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.13") [ "test_dict" ];
+  # Since Python 3.13, JSONEncoder converts integer indents to strings before
+  # calling _make_iterencode. JSONExtendedEncoder does not, causing a TypeError.
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.13") [
+    "test/test_formatting.py::test_dict"
+  ];
 
   meta = {
     description = "This python module helps converting arbitrary Python objects into JSON strings and back";
     homepage = "https://github.com/DLR-RM/python-jsonconversion";
-    changelog = "https://github.com/DLR-RM/python-jsonconversion/releases/tag/${version}";
+    changelog = "https://github.com/DLR-RM/python-jsonconversion/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ terlar ];
   };
-}
+})
