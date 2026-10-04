From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/52] python3Packages.jsonconversion: 1.2.1 -> 2.0.1
Date: Sun, 04 Oct 2026 18:43:55 +0000
Message-ID: <570239.patch.9e49533600cd@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/9e49533600cda3d754880ebe42e3103d48a58bb2
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DLR-RM/python-jsonconversion/compare/1.2.1...2.0.1

Changelog: https://github.com/DLR-RM/python-jsonconversion/releases/tag/2.0.1
---
 .../python-modules/jsonconversion/default.nix | 45 ++++++++++++-------
 .../jsonconversion/python-3.15.patch          | 35 +++++++++++++++
 2 files changed, 63 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/python-modules/jsonconversion/python-3.15.patch

diff --git a/pkgs/development/python-modules/jsonconversion/default.nix b/pkgs/development/python-modules/jsonconversion/default.nix
index be1040d97b23..1a8015e501ba 100644
--- a/pkgs/development/python-modules/jsonconversion/default.nix
+++ b/pkgs/development/python-modules/jsonconversion/default.nix
@@ -2,50 +2,61 @@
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
+  # Python 3.15 removed the private _make_iterencode isinstance argument
+  # in https://github.com/python/cpython/pull/141687.
+  patches = lib.optionals (pythonAtLeast "3.15") [
+    ./python-3.15.patch
   ];
 
-  pythonRelaxDeps = [ "numpy" ];
+  build-system = [
+    pdm-backend
+  ];
 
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
diff --git a/pkgs/development/python-modules/jsonconversion/python-3.15.patch b/pkgs/development/python-modules/jsonconversion/python-3.15.patch
new file mode 100644
index 000000000000..bda57201d0dd
--- /dev/null
+++ b/pkgs/development/python-modules/jsonconversion/python-3.15.patch
@@ -0,0 +1,35 @@
+diff --git a/source/jsonconversion/encoder.py b/source/jsonconversion/encoder.py
+index d7caf52..3abf2e7 100644
+--- a/source/jsonconversion/encoder.py
++++ b/source/jsonconversion/encoder.py
+@@ -10,6 +10,7 @@
+ 
+ import sys
+ from inspect import isclass
++from types import FunctionType
+ from json.encoder import JSONEncoder, _make_iterencode, encode_basestring, encode_basestring_ascii, INFINITY
+ try:
+     # Python < 3.6 json
+@@ -83,10 +84,20 @@ class JSONExtendedEncoder(JSONEncoder):
+ 
+             return text
+ 
+-        _iterencode = _make_iterencode(
++        make_iterencode = _make_iterencode
++        isinstance_kwarg = {"isinstance": self.isinstance}
++        if sys.version_info >= (3, 15):
++            # CPython 3.15 removed the private isinstance argument from
++            # _make_iterencode. Inject it through the function globals instead.
++            make_iterencode = FunctionType(
++                _make_iterencode.__code__,
++                {**_make_iterencode.__globals__, "isinstance": self.isinstance},
++            )
++            isinstance_kwarg = {}
++        _iterencode = make_iterencode(
+             markers, self.default, _encoder, self.indent, floatstr,
+             self.key_separator, self.item_separator, self.sort_keys,
+-            self.skipkeys, _one_shot, isinstance=self.isinstance)
++            self.skipkeys, _one_shot, **isinstance_kwarg)
+         return _iterencode(o, 0)
+ 
+ 
