From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] pkgs/python/passthrufun: remove extendDerivation usage
Date: Tue, 24 Nov 2026 19:50:33 +0000
Message-ID: <592689.patch.4eeebae6ac18@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/4eeebae6ac18b2cb5fa03c0b886ad3f356be6e6e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't need to be done at instantiation - we can detect these
failures at eval time. Also much better for performance.
---
 .../python/mk-python-derivation.nix             | 10 ++++------
 .../interpreters/python/passthrufun.nix         | 17 +++++++++--------
 2 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 206ee328b691..7ed45f44c93c 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -36,9 +36,9 @@
 let
   inherit (builtins) unsafeGetAttrPos warn;
   inherit (lib)
+    all
     concatMapStrings
     elem
-    extendDerivation
     fixedWidthString
     flip
     getName
@@ -46,13 +46,11 @@ let
     isBool
     max
     optional
-    optionalAttrs
-    optionals
     optionalString
+    optionals
     removePrefix
-    stringLength
-    all
     seq
+    stringLength
     ;
 
   leftPadName =
@@ -67,7 +65,7 @@ let
   isPythonModule =
     drv:
     # all pythonModules have the pythonModule attribute
-    (drv ? "pythonModule")
+    drv ? "pythonModule"
     # Some pythonModules are turned in to a pythonApplication by setting the field to false
     && (!isBool drv.pythonModule);
 
diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index 269914780bf7..dfcb1405c4d2 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -14,7 +14,6 @@ let
     composeExtensions
     composeManyExtensions
     elem
-    extendDerivation
     extends
     hasInfix
     isDerivation
@@ -48,22 +47,24 @@ in
 let
   pythonPackages =
     let
+      # TODO: only run these checks in CI, since they now pass for every package
       ensurePythonModules =
         items:
         let
+          inherit (pythonPackages) hasPythonModule;
+          providesSetupHook = attrByPath [ "provides" "setupHook" ] false;
           exceptions = [
             stdenv
           ];
-          providesSetupHook = attrByPath [ "provides" "setupHook" ] false;
-          valid =
-            value: pythonPackages.hasPythonModule value || providesSetupHook value || elem value exceptions;
           func =
             name: value:
             if isDerivation value then
-              extendDerivation (
-                valid value
-                || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set."
-              ) { } value
+              assert
+                hasPythonModule value
+                || providesSetupHook value
+                || elem value exceptions
+                || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.";
+              value
             else
               value;
         in
