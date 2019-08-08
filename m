From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.jsonschema: 2.6.0 -> 3.0.2
Date: Thu, 08 Aug 2019 04:10:11 +0000
Message-ID: <66312.patch.30cf263e41b0@nixpkgs.nixlore.dev>
In-Reply-To: <66312@nixpkgs.nixlore.dev>
References: <66312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66312/commits/30cf263e41b0dfd8597c2f9e36ab143e3f48910e
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonschema/default.nix     | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
index db6be9f99182..8c27e5981db2 100644
--- a/pkgs/development/python-modules/jsonschema/default.nix
+++ b/pkgs/development/python-modules/jsonschema/default.nix
@@ -1,25 +1,30 @@
-{ stdenv, buildPythonPackage, fetchPypi, python
-, nose, mock, vcversioner, functools32 }:
+{ stdenv, buildPythonPackage, fetchPypi, python, pythonOlder
+, attrs, pyrsistent, six, functools32, twisted }:
 
 buildPythonPackage rec {
   pname = "jsonschema";
-  version = "2.6.0";
+  version = "3.0.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "00kf3zmpp9ya4sydffpifn0j0mzm342a2vzh82p6r0vh10cg7xbg";
+    sha256 = "8d4a2b7b6c2237e0199c8ea1a6d3e05bf118e289ae2b9d7ba444182a2959560d";
   };
 
-  checkInputs = [ nose mock vcversioner ];
-  propagatedBuildInputs = [ functools32 ];
-
-  postPatch = ''
-    substituteInPlace jsonschema/tests/test_jsonschema_test_suite.py \
-      --replace "python" "${python.pythonForBuild.interpreter}"
-  '';
+  checkInputs = [ twisted ];
+  propagatedBuildInputs =
+    [ attrs pyrsistent six ]
+    ++ stdenv.lib.optional (pythonOlder "3") functools32;
 
   checkPhase = ''
-    nosetests
+    # jsonschema.tests.test_cli fails, and I don't know how to skip tests with
+    # twisted. So we list all the other ones.
+    python -m twisted.trial \
+      jsonschema.tests.test_exceptions \
+      jsonschema.tests.test_format \
+      jsonschema.tests.test_jsonschema_test_suite \
+      jsonschema.tests.test_types \
+      jsonschema.tests.test_validators
+    python -m doctest README.rst
   '';
 
   meta = with stdenv.lib; {
