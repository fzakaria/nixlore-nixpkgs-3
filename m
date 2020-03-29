From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildPythonPackage: add prefix to pname
Date: Sun, 29 Mar 2020 08:00:56 +0000
Message-ID: <83656.patch.3b2d55b1ace7@nixpkgs.nixlore.dev>
In-Reply-To: <83656@nixpkgs.nixlore.dev>
References: <83656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83656/commits/3b2d55b1ace7cd8b40614ec6c40cb7238ab0cf8a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pname` passed to `stdenv.mkDerivation` consists of the name prefix
as well as the `pname` passed to `stdenv.mkDerivation`.

This is needed in case we want to test for valid `pname` in
`stdenv.mkDerivation`.
https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-605599680
---
 .../interpreters/python/mk-python-derivation.nix      | 11 +++++------
 pkgs/top-level/python-packages.nix                    |  2 +-
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 22938a455852..c5cd18d49904 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -27,10 +27,9 @@
 , eggInstallHook
 }:
 
-{ name ? "${attrs.pname}-${attrs.version}"
-
+{
 # Build-time dependencies for the package
-, nativeBuildInputs ? []
+  nativeBuildInputs ? []
 
 # Run-time dependencies for the package
 , buildInputs ? []
@@ -94,17 +93,17 @@
 
 # Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
 if disabled
-then throw "${name} not supported for interpreter ${python.executable}"
+then throw "${attrs.pname} of version ${attrs.version} not supported for interpreter ${python.executable}"
 else
 
 let
   inherit (python) stdenv;
 
   self = toPythonModule (stdenv.mkDerivation ((builtins.removeAttrs attrs [
-    "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format"
+    "pname" "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format"
   ]) // {
 
-  name = namePrefix + name;
+  pname = namePrefix + attrs.pname;
 
   nativeBuildInputs = [
     python
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 531ddcdb963d..8e19b4238681 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -90,7 +90,7 @@ let
         # Remove Python prefix from name so we have a "normal" name.
         # While the prefix shows up in the store path, it won't be
         # used by `nix-env`.
-        name = removePythonPrefix oldAttrs.name;
+        pname = removePythonPrefix oldAttrs.pname;
         pythonModule = false;
       };
     });
