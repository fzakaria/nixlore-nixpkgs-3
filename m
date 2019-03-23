From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.zeep: Enable test suite for Py3k
Date: Sat, 23 Mar 2019 00:16:24 +0000
Message-ID: <58154.patch.ab930a4c5b2b@nixpkgs.nixlore.dev>
In-Reply-To: <58154@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154/commits/ab930a4c5b2ba541ef737e6be3335c9868ce150e
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zeep/default.nix           | 24 +++++++------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
index c4d9222e8179..001c1330e196 100644
--- a/pkgs/development/python-modules/zeep/default.nix
+++ b/pkgs/development/python-modules/zeep/default.nix
@@ -1,8 +1,6 @@
 { fetchPypi
 , lib
 , buildPythonPackage
-, python
-, isPy3k
 , appdirs
 , cached-property
 , defusedxml
@@ -12,11 +10,13 @@
 , requests_toolbelt
 , six
 # test dependencies
+, aiohttp
+, aioresponses
 , freezegun
 , mock
 , nose
 , pretend
-, pytest
+, pytest_3
 , pytestcov
 , requests-mock
 , tornado
@@ -33,6 +33,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    aiohttp
     attrs
     appdirs
     cached-property
@@ -44,24 +45,19 @@ buildPythonPackage rec {
     six
   ];
 
-  # testtools dependency not supported for py3k
-  doCheck = !isPy3k;
-
   checkInputs = [
+    aioresponses
     tornado
-  ];
-
-  buildInputs = if isPy3k then [] else [
+    pytest_3
     freezegun
     mock
     nose
     pretend
-    pytest
-    pytestcov
     requests-mock
+    pytestcov
   ];
 
-  patchPhase = ''
+  postPatch = ''
     # remove overly strict bounds and lint requirements
     sed -e "s/freezegun==.*'/freezegun'/" \
         -e "s/pytest-cov==.*'/pytest-cov'/" \
@@ -81,9 +77,7 @@ buildPythonPackage rec {
   '';
 
   checkPhase = ''
-    runHook preCheck
-    ${python.interpreter} -m pytest tests
-    runHook postCheck
+    pytest tests
   '';
 
   meta = with lib; {
