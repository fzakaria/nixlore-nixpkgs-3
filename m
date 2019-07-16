From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pythonPackages.poetry: refactor fix broken build
Date: Tue, 16 Jul 2019 21:43:00 +0000
Message-ID: <64952.patch.4041430704a3@nixpkgs.nixlore.dev>
In-Reply-To: <64952@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952/commits/4041430704a38807c1dd69a7510a2ed8b212bf4d
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/poetry/default.nix         | 33 +++++++++++------
 .../python-modules/poetry/jsonschema.nix      | 37 -------------------
 2 files changed, 21 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/poetry/jsonschema.nix

diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
index 9aa3b7eb64a3..9f78196e19f2 100644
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
@@ -7,12 +9,15 @@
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
 , pytest
@@ -27,9 +32,6 @@ let
       sha256 = "06zp695hq835rkaq6irr1ds1dp2qfzyf32v60vxpd8rcnxv319l5";
     };
   });
-
-  jsonschema3 = callPackage ./jsonschema.nix { };
-
 in buildPythonPackage rec {
   pname = "poetry";
   version = "0.12.16";
@@ -40,9 +42,10 @@ in buildPythonPackage rec {
   };
 
   postPatch = ''
-    substituteInPlace setup.py --replace \
-      "requests-toolbelt>=0.8.0,<0.9.0" \
-      "requests-toolbelt>=0.8.0,<0.10.0"
+    substituteInPlace setup.py \
+      --replace "requests-toolbelt>=0.8.0,<0.9.0" "requests-toolbelt" \
+      --replace "glob2>=0.6,<0.7" "glob2"
+
   '';
 
   propagatedBuildInputs = [
@@ -50,16 +53,22 @@ in buildPythonPackage rec {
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
-  ] ++ lib.optionals (isPy27 || isPy34) [ typing pathlib2 ]
-    ++ lib.optionals isPy27 [ virtualenv functools32 ];
+  ] ++ lib.optionals isPy27 [
+    typing
+    pathlib2
+    virtualenv
+    functools32
+    glob2
+  ];
 
   postInstall = ''
     mkdir -p "$out/share/bash-completion/completions"
@@ -81,6 +90,6 @@ in buildPythonPackage rec {
     homepage = https://github.com/sdispater/poetry;
     description = "Python dependency management and packaging made easy";
     license = licenses.mit;
-    maintainers = with maintainers; [ jakewaksbaum ];
+    maintainers = with maintainers; [ jakewaksbaum costrouc ];
   };
 }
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
