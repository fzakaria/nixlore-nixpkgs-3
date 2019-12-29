From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.pycapmp: 0.6.4 -> 1.0.0b1
Date: Sun, 29 Dec 2019 21:46:40 +0000
Message-ID: <76661.patch.88545a2c23ca@nixpkgs.nixlore.dev>
In-Reply-To: <76661@nixpkgs.nixlore.dev>
References: <76661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76661/commits/88545a2c23ca4443d64c4b02050afef649e3185c
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using beta version since pypandoc requirement removed and enabled full tests.
---
 .../python-modules/pycapnp/default.nix        | 42 ++++++++++++-------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pycapnp/default.nix b/pkgs/development/python-modules/pycapnp/default.nix
index 629fdd0114d8..bd2f040d25b2 100644
--- a/pkgs/development/python-modules/pycapnp/default.nix
+++ b/pkgs/development/python-modules/pycapnp/default.nix
@@ -1,34 +1,48 @@
-{ stdenv
+{ lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , capnproto
 , cython
 , isPyPy
-, isPy3k
+, isPy27
+, pytest
 }:
 
 buildPythonPackage rec {
   pname = "pycapnp";
-  version = "0.6.4";
-  disabled = isPyPy || isPy3k;
+  version = "1.0.0b1";
+  disabled = isPyPy || isPy27;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "44e14a5ace399cf1753acb8bbce558b8c895c48fd2102d266c34eaff286824cf";
+  src = fetchFromGitHub {
+    owner = "capnproto";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0m0ax6rfkpravc0sph1rmivvfps9kcqsc8va5bvabdwds6in7rsn";
   };
 
-  buildInputs = [ capnproto cython ];
+  nativeBuildInputs = [
+    cython
+  ];
 
-  # import setuptools as soon as possible, to minimize monkeypatching mayhem.
-  postConfigure = ''
-    sed -i '3iimport setuptools' setup.py
+  buildInputs = [
+    capnproto
+  ];
+
+  checkInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    pushd dist
+    pytest ../test --ignore ../test/test_examples.py
+    popd
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     maintainers = with maintainers; [ cstrahan ];
     license = licenses.bsd2;
     homepage = "http://jparyani.github.io/pycapnp/index.html";
-    broken = true; # 2018-04-11
+    description = "Cap'n Proto serialization/RPC system - Python bindings";
   };
 
 }
