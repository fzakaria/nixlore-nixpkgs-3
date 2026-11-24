From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] pkgs/python/passthrufun: inherit lib functions
Date: Tue, 24 Nov 2026 19:50:30 +0000
Message-ID: <592689.patch.b3b089445d7e@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/b3b089445d7e157f1130394aa96f7720d738470f
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/passthrufun.nix       | 44 +++++++++++++------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index 70aafed11466..269914780bf7 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -8,6 +8,24 @@
   ...
 }:
 
+let
+  inherit (lib)
+    attrByPath
+    composeExtensions
+    composeManyExtensions
+    elem
+    extendDerivation
+    extends
+    hasInfix
+    isDerivation
+    mapAttrs
+    optionalAttrs
+    optionals
+    substring
+    versionAtLeast
+    versionOlder
+    ;
+in
 {
   implementation,
   libPrefix,
@@ -36,20 +54,20 @@ let
           exceptions = [
             stdenv
           ];
-          providesSetupHook = lib.attrByPath [ "provides" "setupHook" ] false;
+          providesSetupHook = attrByPath [ "provides" "setupHook" ] false;
           valid =
-            value: pythonPackages.hasPythonModule value || providesSetupHook value || lib.elem value exceptions;
+            value: pythonPackages.hasPythonModule value || providesSetupHook value || elem value exceptions;
           func =
             name: value:
-            if lib.isDerivation value then
-              lib.extendDerivation (
+            if isDerivation value then
+              extendDerivation (
                 valid value
                 || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set."
               ) { } value
             else
               value;
         in
-        lib.mapAttrs func items;
+        mapAttrs func items;
     in
     ensurePythonModules (
       callPackage
@@ -78,10 +96,10 @@ let
             };
             hooks = import ./hooks/default.nix;
             keep = self: hooks self { };
-            optionalExtensions = cond: as: lib.optionals cond as;
+            optionalExtensions = cond: as: optionals cond as;
             pythonExtension = import ../../../top-level/python-packages.nix;
             python2Extension = import ../../misc/resholve/python2-packages.nix;
-            extensions = lib.composeManyExtensions (
+            extensions = composeManyExtensions (
               [
                 hooks
                 pythonExtension
@@ -96,11 +114,11 @@ let
             );
             aliases =
               self: super:
-              lib.optionalAttrs config.allowAliases (import ../../../top-level/python-aliases.nix lib self super);
+              optionalAttrs config.allowAliases (import ../../../top-level/python-aliases.nix lib self super);
           in
           makeScopeWithSplicing' {
             inherit otherSplices keep;
-            f = lib.extends (lib.composeExtensions aliases extensions) pythonPackagesFun;
+            f = extends (composeExtensions aliases extensions) pythonPackagesFun;
           }
         )
         {
@@ -114,9 +132,9 @@ rec {
   isPy312 = pythonVersion == "3.12";
   isPy313 = pythonVersion == "3.13";
   isPy314 = pythonVersion == "3.14";
-  isPy3 = lib.strings.substring 0 1 pythonVersion == "3";
+  isPy3 = substring 0 1 pythonVersion == "3";
   isPy3k = isPy3;
-  isPyPy = lib.hasInfix "pypy" interpreter;
+  isPyPy = hasInfix "pypy" interpreter;
 
   buildEnv = callPackage ./wrapper.nix {
     python = self;
@@ -134,8 +152,8 @@ rec {
     sitePackages
     ;
   inherit sourceVersion;
-  pythonAtLeast = lib.versionAtLeast pythonVersion;
-  pythonOlder = lib.versionOlder pythonVersion;
+  pythonAtLeast = versionAtLeast pythonVersion;
+  pythonOlder = versionOlder pythonVersion;
   inherit hasDistutilsCxxPatch;
   inherit
     pythonOnBuildForBuild
