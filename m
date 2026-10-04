From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/88] python3Packages.amazon-ion: 0.15.0 -> 0.16.1
Date: Sun, 04 Oct 2026 18:44:02 +0000
Message-ID: <570239.patch.b9329a26ceb7@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/b9329a26ceb7db9bb998ead816b56be6c0b8751a
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amazon-ion/ion-python/compare/v0.15.0...v0.16.1

Changelog: https://github.com/amazon-ion/ion-python/releases/tag/v0.16.1
---
 .../python-modules/amazon-ion/default.nix     | 10 ++-----
 .../fix-annotations-double-decref.patch       | 28 -------------------
 2 files changed, 2 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/amazon-ion/fix-annotations-double-decref.patch

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index 5e94cac249f2..3debb637bb1b 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "amazon-ion";
-  version = "0.15.0";
+  version = "0.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -38,15 +38,9 @@ buildPythonPackage (finalAttrs: {
       + ''
         find "$out" -name .git -exec rm -rf '{}' '+'
       '';
-    hash = "sha256-oAGFD3yKpym+qTehKDlXZAniCoxwIjPvl4QJby7vA6w=";
+    hash = "sha256-X/k9RYaeoOzt6h6fYSd36pBHLRYveAvi2LdxEDwIxxU=";
   };
 
-  patches = [
-    # Fix a double Py_DECREF in ionc_write_annotations when annotations aren't a list/tuple,
-    # which corrupts the heap (crashes the test suite on darwin with Python 3.14)
-    ./fix-annotations-double-decref.patch
-  ];
-
   postPatch =
     # Ion-C infers version based on Git. But there are issues with making .git folders deterministic.
     # See https://github.com/NixOS/nixpkgs/issues/8567
diff --git a/pkgs/development/python-modules/amazon-ion/fix-annotations-double-decref.patch b/pkgs/development/python-modules/amazon-ion/fix-annotations-double-decref.patch
deleted file mode 100644
index 488f3236a1c0..000000000000
--- a/pkgs/development/python-modules/amazon-ion/fix-annotations-double-decref.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/src/ioncmodule.c b/src/ioncmodule.c
-index b53258d..747d6f9 100644
---- a/src/ioncmodule.c
-+++ b/src/ioncmodule.c
-@@ -315,8 +315,13 @@ static iERR ionc_write_annotations(hWRITER writer, PyObject* obj) {
-         SUCCEED();
-     }
- 
--    annotations = PySequence_Fast(annotations, "expected sequence");
--    Py_ssize_t len = PySequence_Size(annotations);
-+    PyObject* annotations_seq = PySequence_Fast(annotations, "expected sequence");
-+    Py_DECREF(annotations);
-+    annotations = annotations_seq;
-+    if (annotations == NULL) {
-+        _FAILWITH_PENDING_PYERR();
-+    }
-+    Py_ssize_t len = PySequence_Fast_GET_SIZE(annotations);
-     Py_ssize_t i;
- 
-     for (i = 0; i < len; i++) {
-@@ -333,7 +338,6 @@ static iERR ionc_write_annotations(hWRITER writer, PyObject* obj) {
-         Py_DECREF(pyAnnotation);
-         if (err) break;
-     }
--    Py_XDECREF(annotations);
- fail:
-     Py_XDECREF(annotations);
-     cRETURN;
