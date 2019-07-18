From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pythonPackages.poetry: refactor fix broken build
Date: Thu, 18 Jul 2019 12:42:53 +0000
Message-ID: <65023.patch.9acb10370768@nixpkgs.nixlore.dev>
In-Reply-To: <65023@nixpkgs.nixlore.dev>
References: <65023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65023/commits/9acb10370768e675f15e5581952634d328a43feb
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/poetry/default.nix         | 35 +++++++++++-------
 .../python-modules/poetry/glob2.nix           | 11 ------
 .../python-modules/poetry/jsonschema.nix      | 37 -------------------
 3 files changed, 22 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/development/python-modules/poetry/glob2.nix
 delete mode 100644 pkgs/development/python-modules/poetry/jsonschema.nix

diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
index d7e2a1db2ffb..bf837bc8763f 100644
--- a/pkgs/development/python-modules/poetry/default.nix
+++ b/pkgs/development/python-modules/poetry/default.nix
@@ -1,5 +1,7 @@
-{ lib, buildPythonPackage, fetchPypi, callPackage
-, isPy27, isPy34
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy27
 , cleo
 , requests
 , cachy
@@ -7,14 +9,18 @@
 , pyrsistent
 , pyparsing
 , cachecontrol
+, lockfile
 , pkginfo
 , html5lib
 , shellingham
 , tomlkit
+, jsonschema
 , typing
 , pathlib2
+, glob2
 , virtualenv
 , functools32
+, subprocess32
 , pytest
 }:
 
@@ -27,10 +33,6 @@ let
       sha256 = "06zp695hq835rkaq6irr1ds1dp2qfzyf32v60vxpd8rcnxv319l5";
     };
   });
-
-  jsonschema3 = callPackage ./jsonschema.nix { };
-  glob2 = callPackage ./glob2.nix { };
-
 in buildPythonPackage rec {
   pname = "poetry";
   version = "0.12.17";
@@ -41,9 +43,9 @@ in buildPythonPackage rec {
   };
 
   postPatch = ''
-    substituteInPlace setup.py --replace \
-      "requests-toolbelt>=0.8.0,<0.9.0" \
-      "requests-toolbelt>=0.8.0,<0.10.0"
+    substituteInPlace setup.py \
+      --replace "requests-toolbelt>=0.8.0,<0.9.0" "requests-toolbelt" \
+      --replace "glob2>=0.6,<0.7" "glob2" \
   '';
 
   format = "pyproject";
@@ -53,16 +55,23 @@ in buildPythonPackage rec {
     requests
     cachy
     requests-toolbelt
-    jsonschema3
+    jsonschema
     pyrsistent
     pyparsing
+    lockfile
     cachecontrol
     pkginfo
     html5lib
     shellingham
     tomlkit
-  ] ++ lib.optionals (isPy27 || isPy34) [ typing pathlib2 glob2 ]
-    ++ lib.optionals isPy27 [ virtualenv functools32 ];
+  ] ++ lib.optionals isPy27 [
+    typing
+    pathlib2
+    virtualenv
+    functools32
+    glob2
+    subprocess32
+  ];
 
   postInstall = ''
     mkdir -p "$out/share/bash-completion/completions"
@@ -84,6 +93,6 @@ in buildPythonPackage rec {
     homepage = https://github.com/sdispater/poetry;
     description = "Python dependency management and packaging made easy";
     license = licenses.mit;
-    maintainers = with maintainers; [ jakewaksbaum ];
+    maintainers = with maintainers; [ jakewaksbaum costrouc ];
   };
 }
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
diff --git a/pkgs/development/python-modules/poetry/jsonschema.nix b/pkgs/development/python-modules/poetry/jsonschema.nix
deleted file mode 100644
index 35607b536f34..000000000000
--- a/pkgs/development/python-modules/poetry/jsonschema.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27
-, attrs
-, pyrsistent
-, six
-, functools32
-, lockfile
-, setuptools_scm
-}:
-
-buildPythonPackage rec {
-  pname = "jsonschema";
-  version = "3.0.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0c0a81564f181de3212efa2d17de1910f8732fa1b71c42266d983cd74304e20d";
-  };
-
-  nativeBuildInputs = [ setuptools_scm ];
-  propagatedBuildInputs = [
-    attrs
-    pyrsistent
-    six
-    lockfile
-  ] ++ lib.optional isPy27 functools32;
-
-  # tests for latest version rely on custom version of betterpaths that is
-  # difficult to deal with and isn't used on master
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = https://github.com/Julian/jsonschema;
-    description = "An implementation of JSON Schema validation for Python";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jakewaksbaum ];
-  };
-}
