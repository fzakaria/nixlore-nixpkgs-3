From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.scipy: 1.3.3 -> 1.4.1 enable tests move to github src
Date: Tue, 31 Dec 2019 21:59:49 +0000
Message-ID: <76755.patch.2deef1594d9e@nixpkgs.nixlore.dev>
In-Reply-To: <76755@nixpkgs.nixlore.dev>
References: <76755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76755/commits/2deef1594d9e1f95c5b9b27792fd7b2a2bba85c8
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scipy/default.nix          | 53 ++++++++++++-------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 682d70df3933..5961aedbd6bc 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -1,31 +1,48 @@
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
+, pybind11
+}:
 
 buildPythonPackage rec {
   pname = "scipy";
-  version = "1.3.3";
+  version = "1.4.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "64bf4e8ae0db2d42b58477817f648d81e77f0b381d0ea4427385bba3f959380a";
+  src = fetchFromGitHub {
+    owner = "scipy";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "14y8wz6xyp628jqakbwbbaxph6xq38pm45ivk228ss4w5nr1dksj";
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
+    pybind11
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
-    sed -i '0,/from numpy.distutils.core/s//import setuptools;from numpy.distutils.core/' setup.py
     export NPY_NUM_BUILD_JOBS=$NIX_BUILD_CORES
+    export HOME=$TMPDIR
   '';
 
   preBuild = ''
@@ -35,11 +52,9 @@ buildPythonPackage rec {
   enableParallelBuilding = true;
 
   checkPhase = ''
-    runHook preCheck
     pushd dist
     ${python.interpreter} -c 'import scipy; scipy.test("fast", verbose=10)'
     popd
-    runHook postCheck
   '';
 
   passthru = {
