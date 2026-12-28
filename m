From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.epitran: 1.35.2 -> 1.36.0
Date: Mon, 28 Dec 2026 16:41:04 +0000
Message-ID: <608568.patch.319bc9de50e7@nixpkgs.nixlore.dev>
In-Reply-To: <608568@nixpkgs.nixlore.dev>
References: <608568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608568/commits/319bc9de50e729465a7fbedb4b6515f685144b8d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dmort27/epitran/compare/v1.35.2...v1.36.0

Changelog: https://github.com/dmort27/epitran/releases/tag/v1.36.0
---
 .../python-modules/epitran/default.nix        | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/epitran/default.nix b/pkgs/development/python-modules/epitran/default.nix
index 7e93cad84a18..6a19216ce4dc 100644
--- a/pkgs/development/python-modules/epitran/default.nix
+++ b/pkgs/development/python-modules/epitran/default.nix
@@ -3,28 +3,32 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  unittestCheckHook,
-
+  # build-system
   setuptools,
   setuptools-scm,
 
+  # dependencies
   jamo,
-  regex,
-  panphon,
   marisa-trie,
+  panphon,
+  regex,
   requests,
+
+  # tests
+  pytest-xdist,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "epitran";
-  version = "1.35.2";
+  version = "1.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmort27";
     repo = "epitran";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O9AzL+snaL0WawsL00v0nnuUZqqC0gAmrlJWLsDnfyU=";
+    hash = "sha256-jL6jL/tDvNiakyQaiFSSUacLMbRKEHGEaR1Sw2gzyyo=";
   };
 
   build-system = [
@@ -34,16 +38,20 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     jamo
-    regex
-    panphon
     marisa-trie
+    panphon
+    regex
     requests
   ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [
+    pytest-xdist
+    pytestCheckHook
+  ];
 
-  unittestFlags = [
-    "--start-directory=test"
+  disabledTestPaths = [
+    # Requires network access to download CC-Canto.
+    "epitran/test/test_yue.py::TestYue2"
   ];
 
   pythonImportsCheck = [
