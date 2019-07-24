From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.numba: refactor enable tests move to github repo
Date: Wed, 24 Jul 2019 17:55:11 +0000
Message-ID: <65344.patch.1681b18d78f1@nixpkgs.nixlore.dev>
In-Reply-To: <65344@nixpkgs.nixlore.dev>
References: <65344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65344/commits/1681b18d78f196bce6bc709a2480d70b9877f2ac
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba/default.nix          | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 78593e443b17..ee3573dbc14a 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -1,5 +1,5 @@
 { stdenv
-, fetchPypi
+, fetchFromGitHub
 , python
 , buildPythonPackage
 , isPy27
@@ -16,21 +16,33 @@ buildPythonPackage rec {
   version = "0.45.0";
   pname = "numba";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "fcea8dc6f9e0f1ddf7bd52a207858539bc14e893c5ee66d8730c3e5b9344c4b3";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "1kb6jqwad8wy5nnk476g1vfbnyqv6lafz3mcyiwxdsi14hwps902";
   };
 
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
 
-  propagatedBuildInputs = [numpy llvmlite] ++ stdenv.lib.optional (!isPy3k) funcsigs ++ stdenv.lib.optional (isPy27 || isPy33) singledispatch;
+  propagatedBuildInputs = [
+    numpy
+    llvmlite
+  ] ++ stdenv.lib.optional (!isPy3k) funcsigs
+    ++ stdenv.lib.optional (isPy27 || isPy33) singledispatch;
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "version=versioneer.get_version()" "version='${version}'"
+  '';
 
-  # Copy test script into $out and run the test suite.
   checkPhase = ''
+    runHook preCheck
+    pushd dist
     ${python.interpreter} -m numba.runtests
+    popd
+    runHook postCheck
   '';
-  # ImportError: cannot import name '_typeconv'
-  doCheck = false;
 
   meta =  {
     homepage = http://numba.pydata.org/;
