From: "Jesse Wattenbarger" <jwatt@broken.watch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hy: 0.17.0 -> 0.18.0
Date: Tue, 07 Apr 2020 20:00:24 +0000
Message-ID: <84661.patch.b373b09f1b0d@nixpkgs.nixlore.dev>
In-Reply-To: <84661@nixpkgs.nixlore.dev>
References: <84661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84661/commits/b373b09f1b0d2905004f0c2534764dd4dc7196b3
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/hy/default.nix | 24 ++++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
index 5816b3a175c6..0a31e3b933a0 100644
--- a/pkgs/development/interpreters/hy/default.nix
+++ b/pkgs/development/interpreters/hy/default.nix
@@ -1,23 +1,33 @@
-{ stdenv, fetchurl, python2Packages }:
+{ stdenv, python3Packages }:
 
-python2Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "hy";
-  version = "0.17.0";
-
-  src = python2Packages.fetchPypi {
+  version = "0.18.0";
+  src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1gdbqsirsdxj320wnp7my5awzs1kfs6m4fqmkzbd1zd47qzj0zfi";
+    sha256 = "04dfwm336gw61fmgwikvh0cnxk682p19b4w555wl5d7mlym4rwj2";
   };
 
-  propagatedBuildInputs = with python2Packages; [
+  checkInputs = with python3Packages; [ flake8 pytest ];
+
+  propagatedBuildInputs = with python3Packages; [
     appdirs
     astor
     clint
+    colorama
     fastentrypoints
     funcparserlib
     rply
+    pygments
   ];
 
+  checkPhase = ''
+    PATH=$out/bin:$PATH pytest
+  '';
+
+  # Hy does not include tests in the source distribution from PyPI, so skip testing.
+  doCheck = false;
+
   meta = with stdenv.lib; {
     description = "A LISP dialect embedded in Python";
     homepage = "http://hylang.org/";
