From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/77] Revert "pythonPackages.jsonschema: 2.6.0 -> 3.0.1"
Date: Sun, 28 Jul 2019 08:00:32 +0000
Message-ID: <65497.patch.e18dc13e507c@nixpkgs.nixlore.dev>
In-Reply-To: <65497@nixpkgs.nixlore.dev>
References: <65497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65497/commits/e18dc13e507c1013e5f5dc004cab72a5d7fe6e8a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too soon. We need to wait till it is better supported.

This reverts commit ba4384d8650de330fd218f08e8679e1d486bd1dc.
---
 .../python-modules/jsonschema/default.nix     | 48 ++++++-------------
 1 file changed, 14 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
index dfff4ac42656..db6be9f99182 100644
--- a/pkgs/development/python-modules/jsonschema/default.nix
+++ b/pkgs/development/python-modules/jsonschema/default.nix
@@ -1,51 +1,31 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, attrs
-, pyrsistent
-, setuptools
-, six
-, functools32
-, setuptools_scm
-, perf
-, twisted
-, python
-}:
+{ stdenv, buildPythonPackage, fetchPypi, python
+, nose, mock, vcversioner, functools32 }:
 
 buildPythonPackage rec {
   pname = "jsonschema";
-  version = "3.0.1";
+  version = "2.6.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "03g20i1xfg4qdlk4475pl4pp7y0h37g1fbgs5qhy678q9xb822hc";
+    sha256 = "00kf3zmpp9ya4sydffpifn0j0mzm342a2vzh82p6r0vh10cg7xbg";
   };
 
-  nativeBuildInputs = [
-    setuptools_scm
-  ];
+  checkInputs = [ nose mock vcversioner ];
+  propagatedBuildInputs = [ functools32 ];
 
-  propagatedBuildInputs = [
-    attrs
-    pyrsistent
-    setuptools
-    six
-    functools32
-  ];
-
-  checkInputs = [
-    twisted
-    perf
-  ];
+  postPatch = ''
+    substituteInPlace jsonschema/tests/test_jsonschema_test_suite.py \
+      --replace "python" "${python.pythonForBuild.interpreter}"
+  '';
 
   checkPhase = ''
-    ${python.interpreter} setup.py test --test-suite=jsonschema.tests
+    nosetests
   '';
 
-  meta = with lib; {
-    description = "An implementation of JSON Schema validation for Python";
+  meta = with stdenv.lib; {
     homepage = https://github.com/Julian/jsonschema;
+    description = "An implementation of JSON Schema validation for Python";
     license = licenses.mit;
-    maintainers = with maintainers; [ costrouc domenkozar ];
+    maintainers = with maintainers; [ domenkozar ];
   };
 }
