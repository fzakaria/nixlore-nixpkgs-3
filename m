From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pyopencl: Fix build
Date: Mon, 04 Mar 2019 20:55:45 +0000
Message-ID: <56847.patch.886cb95433b8@nixpkgs.nixlore.dev>
In-Reply-To: <56847@nixpkgs.nixlore.dev>
References: <56847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56847/commits/886cb95433b8ce1686d3280d749b217f5f201ccc
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyopencl/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 2aaabe0760f3..44849b44384f 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, python
 , fetchPypi
 , buildPythonPackage
 , Mako
@@ -11,6 +12,7 @@
 , six
 , opencl-headers
 , ocl-icd
+, pybind11
 }:
 
 buildPythonPackage rec {
@@ -18,7 +20,7 @@ buildPythonPackage rec {
   version = "2018.2.3";
 
   checkInputs = [ pytest ];
-  buildInputs = [ opencl-headers ocl-icd ];
+  buildInputs = [ opencl-headers ocl-icd pybind11 ];
 
   propagatedBuildInputs = [ numpy cffi pytools decorator appdirs six Mako ];
 
@@ -27,11 +29,14 @@ buildPythonPackage rec {
     sha256 = "ebefe9505cad970dfb4c8024630ef5a546c68d22943dbb3e5677943a6d006ac6";
   };
 
-  # py.test is not needed during runtime, so remove it from `install_requires`
-  postPatch = ''
-    substituteInPlace setup.py --replace "pytest>=2" ""
+  preBuild = ''
+    export HOME=$(pwd)
   '';
 
+  NIX_CFLAGS_COMPILE = [
+    "-I${pybind11}/include/${python.libPrefix}/"
+  ];
+
   # gcc: error: pygpu_language_opencl.cpp: No such file or directory
   doCheck = false;
 
