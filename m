From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.numpy: refactor move to github src
Date: Wed, 24 Jul 2019 17:55:08 +0000
Message-ID: <65344.patch.6a0ab300a861@nixpkgs.nixlore.dev>
In-Reply-To: <65344@nixpkgs.nixlore.dev>
References: <65344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65344/commits/6a0ab300a86183dc565a2aedcc71917deb1a7888
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy/default.nix          | 34 ++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index a02e7ee4c5f5..bb111bc6d5f6 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -1,4 +1,14 @@
-{ lib, fetchPypi, python, buildPythonPackage, gfortran, pytest, blas, writeTextFile, isPyPy }:
+{ lib
+, fetchFromGitHub
+, python
+, buildPythonPackage
+, gfortran
+, pytest
+, cython
+, blas
+, writeTextFile
+, isPyPy
+}:
 
 let
   blasImplementation = lib.nameFromURL blas.name "-";
@@ -18,14 +28,22 @@ in buildPythonPackage rec {
   pname = "numpy";
   version = "1.16.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    extension = "zip";
-    sha256 = "7242be12a58fec245ee9734e625964b97cf7e3f2f7d016603f9e56660ce479c7";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "15gnn4pz653qfm24c2wd3lcgix2xk6lwiqxa8f73jbrhzmfl70jd";
   };
 
-  nativeBuildInputs = [ gfortran pytest ];
-  buildInputs = [ blas ];
+  nativeBuildInputs = [
+    gfortran
+    pytest
+    cython
+  ];
+
+  buildInputs = [
+    blas
+  ];
 
   patches = lib.optionals python.hasDistutilsCxxPatch [
     # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
@@ -68,6 +86,6 @@ in buildPythonPackage rec {
   meta = {
     description = "Scientific tools for Python";
     homepage = http://numpy.scipy.org/;
-    maintainers = with lib.maintainers; [ fridh ];
+    maintainers = with lib.maintainers; [ fridh costrouc ];
   };
 }
