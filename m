From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] WIP: python collision fix
Date: Sat, 25 Nov 2017 06:55:12 +0000
Message-ID: <32019.patch.52f4b5f943b0@nixpkgs.nixlore.dev>
In-Reply-To: <32019@nixpkgs.nixlore.dev>
References: <32019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32019/commits/52f4b5f943b0048d0e202e3d4f9efb7b5de281d7
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/backports/__init__.py      |  5 +++
 .../python-modules/backports_csv/default.nix  |  3 +-
 .../backports_tempfile/default.nix            |  2 ++
 .../backports_unittest-mock/default.nix       |  4 ++-
 .../backports_weakref/default.nix             |  3 ++
 pkgs/top-level/python-packages.nix            | 31 ++++++++++++++++++-
 6 files changed, 45 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/backports/__init__.py

diff --git a/pkgs/development/python-modules/backports/__init__.py b/pkgs/development/python-modules/backports/__init__.py
new file mode 100644
index 000000000000..8a3dfd730ddd
--- /dev/null
+++ b/pkgs/development/python-modules/backports/__init__.py
@@ -0,0 +1,5 @@
+# A Python "namespace package" http://www.python.org/dev/peps/pep-0382/
+# This always goes inside of a namespace package's __init__.py
+
+from pkgutil import extend_path
+__path__ = extend_path(__path__, __name__)
\ No newline at end of file
diff --git a/pkgs/development/python-modules/backports_csv/default.nix b/pkgs/development/python-modules/backports_csv/default.nix
index 5f2e90e50b8d..434c6b3dfdfe 100644
--- a/pkgs/development/python-modules/backports_csv/default.nix
+++ b/pkgs/development/python-modules/backports_csv/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, future }:
+{ stdenv, buildPythonPackage, fetchPypi, future, backportsPostPatch }:
 
 buildPythonPackage rec {
 
@@ -12,6 +12,7 @@ buildPythonPackage rec {
   };
 
   propogatedBuildInputs = [ future ];
+  postPatch = backportsPostPatch;
 
   meta = with stdenv.lib; {
     description = "Backport of Python 3 csv module";
diff --git a/pkgs/development/python-modules/backports_tempfile/default.nix b/pkgs/development/python-modules/backports_tempfile/default.nix
index 5a04b6afd678..b8d8e26bd551 100644
--- a/pkgs/development/python-modules/backports_tempfile/default.nix
+++ b/pkgs/development/python-modules/backports_tempfile/default.nix
@@ -4,6 +4,7 @@
 , fetchPypi
 , setuptools_scm
 , backports_weakref
+, backportsPostPatch
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,7 @@ buildPythonPackage rec {
 
   # requires https://pypi.org/project/backports.test.support
   doCheck = false;
+  postPatch = backportsPostPatch;
 
   meta = {
     description = "Backport of new features in Python's tempfile module";
diff --git a/pkgs/development/python-modules/backports_unittest-mock/default.nix b/pkgs/development/python-modules/backports_unittest-mock/default.nix
index e64f51fe7ca1..55e31150a8d0 100644
--- a/pkgs/development/python-modules/backports_unittest-mock/default.nix
+++ b/pkgs/development/python-modules/backports_unittest-mock/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, setuptools_scm, mock }:
+{ stdenv, buildPythonPackage, fetchPypi, setuptools_scm, mock, backportsPostPatch }:
 
 buildPythonPackage rec {
   name = "${pname}-${version}";
@@ -14,6 +14,8 @@ buildPythonPackage rec {
 
   buildInputs = [ setuptools_scm ];
 
+  postPatch = backportsPostPatch;
+
   meta = with stdenv.lib; {
     description = "Provides a function install() which makes the mock module";
     homepage = https://github.com/jaraco/backports.unittest_mock;
diff --git a/pkgs/development/python-modules/backports_weakref/default.nix b/pkgs/development/python-modules/backports_weakref/default.nix
index 6ad69b80b6d1..6e5250a99082 100644
--- a/pkgs/development/python-modules/backports_weakref/default.nix
+++ b/pkgs/development/python-modules/backports_weakref/default.nix
@@ -4,6 +4,7 @@
 , setuptools_scm
 # , backports
 , python
+, backportsPostPatch
 }:
 
 buildPythonPackage rec {
@@ -25,6 +26,8 @@ buildPythonPackage rec {
     ${python.interpreter} -m unittest discover tests
   '';
 
+  postPatch = backportsPostPatch;
+
   meta = with stdenv.lib; {
     description = "Backports of new features in Python’s weakref module";
     license = licenses.psfl;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0be1ff17ee01..eddb979ae2a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -80,10 +80,27 @@ let
         else throw "Unsupported kind ${kind}");
     in fetcher (builtins.removeAttrs attrs ["format"]) );
 
+  backportsInitCompiled = pkgs.runCommand "__init__.pyc" { } ''
+    mkdir $out
+    cp ${../development/python-modules/backports/__init__.py} $out/__init__.py
+    ${python}/bin/python -m py_compile $out/__init__.py
+  '';
+
+  backportsPostPatch = ''
+    ## See "absolutely essential rule" in https://pypi.python.org/pypi/backports
+    backports_init=$(find . -regex ".*/backports/__init__.py")
+    if [ -n "$backports_init" ]; then
+      cp -f ${backportsInitCompiled}/* "$(dirname "$backports_init")"
+    else
+      echo "package with backports namespace should contain backports/__init__.py file"
+      exit 1
+    fi
+  '';
+
 in {
 
   inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k mkPythonDerivation buildPythonPackage buildPythonApplication;
-  inherit fetchPypi callPackage;
+  inherit fetchPypi callPackage backportsPostPatch;
 
   # helpers
 
@@ -1081,6 +1098,8 @@ in {
       ${python.interpreter} -m unittest discover
     '';
 
+    postPatch = backportsPostPatch;
+
     meta = {
       homepage = https://github.com/cython/backports_abc;
       license = licenses.psfl;
@@ -1099,6 +1118,7 @@ in {
 
     buildInputs = with self; [ setuptools_scm ];
     doCheck = false; # No proper test
+    postPatch = backportsPostPatch;
 
     meta = {
       description = "Backport of functools.lru_cache";
@@ -1116,6 +1136,8 @@ in {
       sha256 = "713e7a8228ae80341c70586d1cc0a8caa5207346927e23d09dcbcaf18eadec80";
     };
 
+    postPatch = backportsPostPatch;
+
     meta = {
       description = "A backport of the get_terminal_size function from Python 3.3’s shutil.";
       homepage = https://github.com/chrippa/backports.shutil_get_terminal_size;
@@ -1131,6 +1153,8 @@ in {
       sha256 = "07410e7fb09aab7bdaf5e618de66c3dac84e2e3d628352814dc4c37de321d6ae";
     };
 
+    postPatch = backportsPostPatch;
+
     meta = {
       description = "The Secure Sockets layer is only actually *secure*";
       homepage = http://bitbucket.org/brandon/backports.ssl_match_hostname;
@@ -1146,6 +1170,8 @@ in {
       sha256 = "1wndipik52cyqy0677zdgp90i435pmvwd89cz98lm7ri0y3xjajh";
     };
 
+    postPatch = backportsPostPatch;
+
     meta = {
       description = "The Secure Sockets layer is only actually *secure*";
       homepage = http://bitbucket.org/brandon/backports.ssl_match_hostname;
@@ -1162,6 +1188,7 @@ in {
     };
 
     buildInputs = [ pkgs.lzma ];
+    postPatch = backportsPostPatch;
 
     meta = {
       describe = "Backport of Python 3.3's 'lzma' module for XZ/LZMA compressed files";
@@ -1183,6 +1210,8 @@ in {
       sha256 = "8380879fa51164ac54a3e393f83c4551a275f03617f54a99d70151358e444104";
     };
 
+    postPatch = backportsPostPatch;
+
     meta = {
       homepage = http://pypi.python.org/pypi/babelfish;
       description = "A module to work with countries and languages";
