From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.scipy: refactor enable tests and use github src
Date: Wed, 24 Jul 2019 17:55:09 +0000
Message-ID: <65344.patch.584f6d8f49de@nixpkgs.nixlore.dev>
In-Reply-To: <65344@nixpkgs.nixlore.dev>
References: <65344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65344/commits/584f6d8f49dededf48b7963f0c4261ca0625a5f4
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scipy/default.nix          | 47 ++++++++++++-------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index a69ab0d27a3c..b114944a716e 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -1,27 +1,42 @@
-{lib, fetchPypi, python, buildPythonPackage, gfortran, nose, pytest, numpy}:
+{ lib
+, fetchFromGitHub
+, python
+, buildPythonPackage
+, gfortran
+, nose
+, pytest
+, numpy
+, cython
+}:
 
 buildPythonPackage rec {
   pname = "scipy";
   version = "1.3.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "c3bb4bd2aca82fb498247deeac12265921fe231502a6bc6edea3ee7fe6c40a7a";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "17xfnn7r21z7ncclmlgi6r9d5rxihnybzgdfby557i14zqklvk1c";
   };
 
-  checkInputs = [ nose pytest ];
-  nativeBuildInputs = [ gfortran ];
-  buildInputs = [ numpy.blas ];
-  propagatedBuildInputs = [ numpy ];
+  nativeBuildInputs = [
+    gfortran
+    cython
+  ];
 
-  # Remove tests because of broken wrapper
-  prePatch = ''
-    rm scipy/linalg/tests/test_lapack.py
-  '';
+  buildInputs = [
+    numpy.blas
+  ];
+
+  checkInputs = [
+    nose
+    pytest
+  ];
 
-  # INTERNALERROR, solved with https://github.com/scipy/scipy/pull/8871
-  # however, it does not apply cleanly.
-  doCheck = false;
+  propagatedBuildInputs = [
+    numpy
+  ];
 
   preConfigure = ''
     sed -i '0,/from numpy.distutils.core/s//import setuptools;from numpy.distutils.core/' setup.py
@@ -51,6 +66,6 @@ buildPythonPackage rec {
   meta = {
     description = "SciPy (pronounced 'Sigh Pie') is open-source software for mathematics, science, and engineering. ";
     homepage = https://www.scipy.org/;
-    maintainers = with lib.maintainers; [ fridh ];
+    maintainers = with lib.maintainers; [ fridh costrouc ];
   };
 }
