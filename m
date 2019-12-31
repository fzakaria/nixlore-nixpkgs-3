From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.numba: refactor enable test and move to github src
Date: Tue, 31 Dec 2019 19:07:45 +0000
Message-ID: <76752.patch.97f67b1b8997@nixpkgs.nixlore.dev>
In-Reply-To: <76752@nixpkgs.nixlore.dev>
References: <76752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76752/commits/97f67b1b8997d5fd44adda002bd4d3f7ee5d7af3
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba/default.nix          | 31 +++++++++++++------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index f452b7fae738..7a35123909ac 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -1,5 +1,5 @@
 { stdenv
-, fetchPypi
+, fetchFromGitHub
 , python
 , buildPythonPackage
 , isPy27
@@ -16,21 +16,34 @@ buildPythonPackage rec {
   version = "0.46.0";
   pname = "numba";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "c2cbaeae60f80805290fff50175028726fae12692404a36babd3326730fbceee";
+  src = fetchFromGitHub {
+    owner = "numba";
+    repo = pname;
+    rev = version;
+    sha256 = "02gkpyp2xp4g76kpv71kggish8d5mds5lx6f9ng4lw0zmgkpz57j";
   };
 
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
 
-  propagatedBuildInputs = [numpy llvmlite] ++ stdenv.lib.optional (!isPy3k) funcsigs ++ stdenv.lib.optional (isPy27 || isPy33) singledispatch;
+  propagatedBuildInputs = [
+    numpy
+    llvmlite
+  ] ++ stdenv.lib.optional (!isPy3k) funcsigs ++ stdenv.lib.optional (isPy27 || isPy33) singledispatch;
+
+  postPatch = ''
+    # versioneer hack to set version of github package
+    echo "def get_versions(): return {'full': 'no-sha', 'version': '${version}'}" > numba/_version.py
+
+    substituteInPlace setup.py \
+      --replace "version=versioneer.get_version()," "version='${version}'," \
+      --replace "cmdclass=cmdclass," ""
+  '';
 
-  # Copy test script into $out and run the test suite.
   checkPhase = ''
-    ${python.interpreter} -m numba.runtests
+    pushd dist
+    ${python.interpreter} -m numba.runtests --tags important
+    popd
   '';
-  # ImportError: cannot import name '_typeconv'
-  doCheck = false;
 
   meta =  {
     homepage = http://numba.pydata.org/;
