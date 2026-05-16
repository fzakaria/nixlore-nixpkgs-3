From: "Nana Abeka Otoo" <82911284+naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.prosemble: 2.5.0 -> 2.5.1
Date: Sat, 16 May 2026 12:53:22 +0000
Message-ID: <520903.patch.dae30442954e@nixpkgs.nixlore.dev>
In-Reply-To: <520903@nixpkgs.nixlore.dev>
References: <520903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520903/commits/dae30442954e0f1a64008d8cbf015628ee079dc9
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/naotoo1/prosemble/releases/tag/v2.5.1
---
 .../development/python-modules/prosemble/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prosemble/default.nix b/pkgs/development/python-modules/prosemble/default.nix
index 96a8515aa1a5..03e4a1ccc059 100644
--- a/pkgs/development/python-modules/prosemble/default.nix
+++ b/pkgs/development/python-modules/prosemble/default.nix
@@ -7,6 +7,7 @@
   setuptools-scm,
   # Runtime
   numpy,
+  scipy,
   scikit-learn,
   matplotlib,
   jax,
@@ -19,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prosemble";
-  version = "2.5.0";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "naotoo1";
     repo = "prosemble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y/poU2k89Qkw3G1CyGpX1D+O8MeBrs8Afp2J/3ym9y8=";
+    hash = "sha256-a54qpQPiOquwwDXryMZfD+TCT3sTUe2ODw95xoAFSFA=";
   };
 
   build-system = [
@@ -36,6 +37,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     numpy
+    scipy
     scikit-learn
     matplotlib
     jax
@@ -55,6 +57,12 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTestPaths = [
+    # Compares the losses of two separately compiled programs bit by bit;
+    # they can differ in the last digits of float32
+    "tests/test_stopping.py::test_training_ends_where_the_rule_says[compiled]"
+  ];
+
   pythonImportsCheck = [
     "prosemble"
     "prosemble.models"
