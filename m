From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.astropy: fix build
Date: Thu, 01 Mar 2018 18:37:17 +0000
Message-ID: <36180.patch.a89669a3b0fd@nixpkgs.nixlore.dev>
In-Reply-To: <36180@nixpkgs.nixlore.dev>
References: <36180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36180/commits/a89669a3b0fd6bc518fb940a452d20ff80389593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/astropy/default.nix        | 41 +++++++++++++++----
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index ccf988fc56db..1673f035411c 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -1,23 +1,50 @@
 { lib
 , fetchPypi
 , buildPythonPackage
+, cython
+, jinja2
 , numpy
-, pytest }:
+, sphinx
+, pytest
+, pytest-doctestplus
+, pytest-remotedata
+, pytest-openfiles
+, pytest-arraydiff
+}:
 
-buildPythonPackage rec {
-  
+let
+  # This meta-package is only used to pull in the test dependencies for astropy
+  pytest-astropy = buildPythonPackage rec {
+    pname = "pytest-astropy";
+    version = "0.2.1";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "ced990fe65145ba87a9d0ce16b9d0c162f0c339b47c04d51f54aa382acb55425";
+    };
+
+    propagatedBuildInputs = [ pytest pytest-doctestplus pytest-remotedata pytest-openfiles pytest-arraydiff ]; 
+  };
+
+in buildPythonPackage rec {
   pname = "astropy";
   version = "3.0";
 
-  name = "${pname}-${version}";
-  doCheck = false; #Some tests are failing. More importantly setup.py hangs on completion. Needs fixing with a proper shellhook.
   src = fetchPypi {
     inherit pname version;
     sha256 = "9e0ad19b9d6d227bdf0932bbe64a8c5dd4a47d4ec078586cf24bf9f0c61d9ecf";
   };
 
-  propagatedBuildInputs = [ pytest numpy ]; # yes it really has pytest in install_requires
+  buildInputs = [ cython jinja2 ];
 
+  # FIXME: astropy tries to download astropy-helpers using pip
+  propagatedBuildInputs = [ numpy ];
+
+  checkInputs = [ pytest-astropy ];
+
+  checkPhase = ''
+    pytest --open-files
+  '';
 
   meta = {
     description = "Astronomy/Astrophysics library for Python";
@@ -27,5 +54,3 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ kentjames ];
   };
 }
-
-
