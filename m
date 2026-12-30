From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.datalad-gooey: fix tests on darwin
Date: Wed, 30 Dec 2026 00:56:34 +0000
Message-ID: <609227.patch.68bf35cbfbf7@nixpkgs.nixlore.dev>
In-Reply-To: <609227@nixpkgs.nixlore.dev>
References: <609227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609227/commits/68bf35cbfbf761fc29a846d092771a2b87ed1650
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datalad-gooey/darwin-locale.patch  |  8 ++++++++
 .../python-modules/datalad-gooey/default.nix          | 11 ++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/datalad-gooey/darwin-locale.patch

diff --git a/pkgs/development/python-modules/datalad-gooey/darwin-locale.patch b/pkgs/development/python-modules/datalad-gooey/darwin-locale.patch
new file mode 100644
index 000000000000..caacc7b2087d
--- /dev/null
+++ b/pkgs/development/python-modules/datalad-gooey/darwin-locale.patch
@@ -0,0 +1,8 @@
+--- a/datalad_gooey/conftest.py
++++ b/datalad_gooey/conftest.py
+@@ -4,0 +5 @@
++from PySide6.QtCore import QLocale
+@@ -7,0 +9,3 @@
++
++# Avoid a CoreFoundation crash when Qt queries the system locale in the Darwin sandbox.
++QLocale.setDefault(QLocale(QLocale.English, QLocale.UnitedStates))
diff --git a/pkgs/development/python-modules/datalad-gooey/default.nix b/pkgs/development/python-modules/datalad-gooey/default.nix
index b28858c30371..cccca74d981d 100644
--- a/pkgs/development/python-modules/datalad-gooey/default.nix
+++ b/pkgs/development/python-modules/datalad-gooey/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   lib,
+  stdenv,
   git,
   fetchFromGitHub,
   pythonAtLeast,
@@ -13,6 +14,7 @@
   datalad,
   pytestCheckHook,
   pytest-qt,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage {
@@ -31,6 +33,9 @@ buildPythonPackage {
   patches = [
     # https://github.com/datalad/datalad-gooey/pull/441
     ./setuptools.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ./darwin-locale.patch
   ];
 
   build-system = [ setuptools ];
@@ -45,8 +50,11 @@ buildPythonPackage {
 
   pythonRemoveDeps = [ "applescript" ];
 
+  # Tests use ports on localhost
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
-    export HOME=$TMPDIR
+    export PYTHON_KEYRING_BACKEND=keyrings.alt.file.PlaintextKeyring
   '';
 
   nativeCheckInputs = [
@@ -54,6 +62,7 @@ buildPythonPackage {
     pytest-qt
     git
     git-annex
+    writableTmpDirAsHomeHook
   ];
 
   disabledTests = lib.optionals (pythonAtLeast "3.14") [
