From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.poetry: add tests and remove glob2 freeze
Date: Fri, 01 Nov 2019 16:13:15 +0000
Message-ID: <72445.patch.31f8f7535d8b@nixpkgs.nixlore.dev>
In-Reply-To: <72445@nixpkgs.nixlore.dev>
References: <72445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72445/commits/31f8f7535d8b78dcf56aaef43120015f4a2cd7c8
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/poetry/default.nix         | 55 ++++++++++++-------
 .../python-modules/poetry/glob2.nix           | 11 ----
 2 files changed, 35 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/poetry/glob2.nix

diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
index d31fe236f82c..64b836e48785 100644
--- a/pkgs/development/python-modules/poetry/default.nix
+++ b/pkgs/development/python-modules/poetry/default.nix
@@ -1,23 +1,27 @@
-{ lib, buildPythonPackage, fetchPypi, callPackage
+{ lib, buildPythonPackage, fetchPypi, fetchFromGitHub, callPackage
 , isPy27, isPy34
+, cachecontrol
+, cachy
 , cleo
+, functools32
+, glob2
+, html5lib
+, httpretty
+, jsonschema
+, lockfile
+, pathlib2
+, pkginfo
+, pyparsing
+, pyrsistent
+, pytest
+, pytest-mock
 , requests
-, cachy
 , requests-toolbelt
-, pyrsistent
-, pyparsing
-, cachecontrol
-, pkginfo
-, html5lib
 , shellingham
 , subprocess32
 , tomlkit
 , typing
-, pathlib2
 , virtualenv
-, functools32
-, pytest
-, jsonschema
 }:
 
 let
@@ -29,11 +33,20 @@ let
       sha256 = "06zp695hq835rkaq6irr1ds1dp2qfzyf32v60vxpd8rcnxv319l5";
     };
   });
-  glob2 = callPackage ./glob2.nix { };
 
+  # used for tests, can't be used directly for install because
+  # it's missing a setup.py
+  githubSrc = fetchFromGitHub {
+    owner = "sdispater";
+    repo = "poetry";
+    rev = version;
+    sha256 = "004s747wkil5f00r0vjff73r6vhlrrcnfan2k7pl7gyf62wfp02a";
+  };
+
+  version = "0.12.17";
 in buildPythonPackage rec {
   pname = "poetry";
-  version = "0.12.17";
+  inherit version;
 
   src = fetchPypi {
     inherit pname version;
@@ -44,17 +57,18 @@ in buildPythonPackage rec {
     substituteInPlace setup.py --replace \
       "requests-toolbelt>=0.8.0,<0.9.0" \
       "requests-toolbelt>=0.8.0,<0.10.0" \
-      --replace 'pyrsistent>=0.14.2,<0.15.0' 'pyrsistent>=0.14.2,<0.16.0'
+      --replace 'pyrsistent>=0.14.2,<0.15.0' 'pyrsistent>=0.14.2,<0.16.0' \
+      --replace 'glob2>=0.6,<0.7' 'glob2' \
+      --replace 'cachy<0.3,>=0.2' 'cachy'
   '';
 
-  format = "pyproject";
-
   propagatedBuildInputs = [
     cachy
     cleo6
     requests
     cachy
     requests-toolbelt
+    lockfile
     jsonschema
     pyrsistent
     pyparsing
@@ -75,11 +89,12 @@ in buildPythonPackage rec {
     "$out/bin/poetry" completions fish > "$out/share/fish/vendor_completions.d/poetry.fish"
   '';
 
-  # No tests in Pypi tarball
-  doCheck = false;
-  checkInputs = [ pytest ];
+  # copy the tests to a directory where we have write permissions
+  # only do tests on test suites which are pure
+  checkInputs = [ pytest httpretty pytest-mock ];
   checkPhase = ''
-    pytest tests
+    cp -r ${githubSrc}/tests ./tests
+    HOME=$TMPDIR pytest tests/{mixology,packages,repositories,semver}
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/poetry/glob2.nix b/pkgs/development/python-modules/poetry/glob2.nix
deleted file mode 100644
index ca7d203492dd..000000000000
--- a/pkgs/development/python-modules/poetry/glob2.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ buildPythonPackage, fetchPypi }:
-
-buildPythonPackage rec {
-  pname = "glob2";
-  version = "0.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1miyz0pjyji4gqrzl04xsxcylk3h2v9fvi7hsg221y11zy3adc7m";
-  };
-}
