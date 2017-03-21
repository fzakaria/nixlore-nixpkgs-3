From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Python: `bootstrapped-pip` and `mkPythonDerivation` should not be public
Date: Tue, 21 Mar 2017 09:21:08 +0000
Message-ID: <24155.patch.7d21e69f751f@nixpkgs.nixlore.dev>
In-Reply-To: <24155@nixpkgs.nixlore.dev>
References: <24155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24155/commits/7d21e69f751fc722336f166d3b693e5de9d55d77
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because they're only supposed to be used in `buildPythonPackage`
---
 .../interpreters/python/build-python-package.nix  |  6 +++++-
 .../python-modules/bootstrapped-pip/default.nix   |  4 +++-
 pkgs/top-level/python-packages.nix                | 15 +++++++--------
 3 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/python/build-python-package.nix b/pkgs/development/interpreters/python/build-python-package.nix
index b26bf1539cd5..4d72cc23765d 100644
--- a/pkgs/development/interpreters/python/build-python-package.nix
+++ b/pkgs/development/interpreters/python/build-python-package.nix
@@ -5,7 +5,10 @@
 
 { lib
 , python
-, mkPythonDerivation
+, wrapPython
+, setuptools
+, unzip
+, ensureNewerSourcesHook
 , bootstrapped-pip
 , flit
 }:
@@ -15,6 +18,7 @@ let
   flit-specific = import ./build-python-package-flit.nix { inherit python flit; };
   wheel-specific = import ./build-python-package-wheel.nix { };
   common = import ./build-python-package-common.nix { inherit python bootstrapped-pip; };
+  mkPythonDerivation = import ./mk-python-derivation.nix { inherit lib python wrapPython setuptools unzip ensureNewerSourcesHook; };
 in
 
 {
diff --git a/pkgs/development/python-modules/bootstrapped-pip/default.nix b/pkgs/development/python-modules/bootstrapped-pip/default.nix
index 7c992921e948..86bcbbeebd90 100644
--- a/pkgs/development/python-modules/bootstrapped-pip/default.nix
+++ b/pkgs/development/python-modules/bootstrapped-pip/default.nix
@@ -1,6 +1,8 @@
-{ stdenv, python, fetchurl, makeWrapper, unzip }:
+{ python, fetchurl, makeWrapper, unzip }:
 
 let
+  inherit (python) stdenv;
+
   wheel_source = fetchurl {
     url = "https://pypi.python.org/packages/py2.py3/w/wheel/wheel-0.29.0-py2.py3-none-any.whl";
     sha256 = "ea8033fc9905804e652f75474d33410a07404c1a78dd3c949a66863bd1050ebd";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84c42c8ecaeb..ec902670de2e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25,10 +25,11 @@ let
 
   bootstrapped-pip = callPackage ../development/python-modules/bootstrapped-pip { };
 
-  mkPythonDerivation = makeOverridable( callPackage ../development/interpreters/python/mk-python-derivation.nix {
-  });
-
-  makeOverridablePythonPackage = f: origArgs:
+  buildPythonPackage = let
+    # This function is basically a copy of `lib.makeOverridable`.
+    # The only difference is that we use a different attribute,
+    # `overridePythonPackage`, instead of `override`.
+    makeOverridablePythonPackage = f: origArgs:
     let
       ff = f origArgs;
       overrideWith = newArgs: origArgs // (if builtins.isFunction newArgs then newArgs origArgs else newArgs);
@@ -46,9 +47,7 @@ let
         overrideDerivation = throw "overrideDerivation not yet supported for functors";
       }
       else ff;
-
-  buildPythonPackage = makeOverridablePythonPackage (callPackage ../development/interpreters/python/build-python-package.nix {
-    inherit mkPythonDerivation;
+  in makeOverridablePythonPackage (callPackage ../development/interpreters/python/build-python-package.nix {
     inherit bootstrapped-pip;
     flit = self.flit;
   });
@@ -78,7 +77,7 @@ let
 
 in {
 
-  inherit python bootstrapped-pip pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k mkPythonDerivation buildPythonPackage buildPythonApplication;
+  inherit python pythonAtLeast pythonOlder isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k buildPythonPackage buildPythonApplication;
   inherit fetchPypi;
 
   # helpers
