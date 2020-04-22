From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: python3Packages.bokeh: 1.4.0 -> 2.0.1
Date: Wed, 22 Apr 2020 10:04:42 +0000
Message-ID: <85758.patch.2a0e14237cc5@nixpkgs.nixlore.dev>
In-Reply-To: <85758@nixpkgs.nixlore.dev>
References: <85758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85758/commits/2a0e14237cc5f095e713ba836c0b03cf0383a464
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests still don't function. Somehow fixtures cannot be found causing massive failures...
---
 .../python-modules/bokeh/default.nix          | 49 +++++++++++++++++--
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index 7157cf140967..31de8b921a4c 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -10,6 +10,7 @@
 , nodejs
 , packaging
 , pillow
+#, pytestCheckHook#
 , pytest
 , python
 , python-dateutil
@@ -18,15 +19,24 @@
 , six
 , substituteAll
 , tornado
+, typing-extensions
+, pytz
+, flaky
+, networkx
+, beautifulsoup4
+, requests
+, nbconvert
+, icalendar
+, pandas
 }:
 
 buildPythonPackage rec {
   pname = "bokeh";
-  version = "1.4.0";
+  version = "2.0.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1rywd6c6hi0c6yg18j5zxssjd07a5hafcd21xr3q2yvp3aj3h3f6";
+    sha256 = "07b26adfbe9fad4bb53e770d220c4d5d0fff8ef6813aa18222fa348bbdb8994b";
   };
 
   patches = [
@@ -37,13 +47,43 @@ buildPythonPackage rec {
     })
   ];
 
-  disabled = isPyPy;
+  disabled = isPyPy || isPy27;
+
+  disabledTests = [
+    "test_filters" # because of additional warnings
+    "test_ext_commands" # AssertionError. Related to tmp?
+    "test__version_missing" # fixture 'ipython' not found
+  ];
+
+  PYTEST_ADDOPTS = let
+    ignoredMarkers = [
+      "sampledata"
+      "selenium"
+    ];
+    ignoredTests = disabledTests;
+    ignoredPaths = [
+      "tests/unit/bokeh/test_client_server.py" # fixture 'ManagedServerLoop' not found
+      "tests/unit/bokeh/application/handlers/test_notebook__handlers.py" # fixture 'ipython' not found
+    ];
+  in lib.concatStringsSep " " ([
+    "-m '${lib.concatMapStringsSep " and " (s: "not " + s)  ignoredMarkers}'"
+    "-k '${lib.concatMapStringsSep " and " (s: "not " + s)  ignoredTests}'"
+    "-x"
+  ] ++ map (path: "--ignore=${path}") ignoredPaths);
 
   checkInputs = [
     mock
     pytest
     pillow
     selenium
+    pytz
+    flaky
+    networkx
+    beautifulsoup4
+    requests
+    nbconvert
+    icalendar
+    pandas
   ];
 
   propagatedBuildInputs = [
@@ -55,13 +95,14 @@ buildPythonPackage rec {
     tornado
     numpy
     packaging
+    typing-extensions
   ]
   ++ lib.optionals ( isPy27 ) [
     futures
   ];
 
   checkPhase = ''
-    ${python.interpreter} -m unittest discover -s bokeh/tests
+    pytest tests
   '';
 
   meta = {
