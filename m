From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] pkgs/python/python-packages-base: inherit lib functions
Date: Tue, 24 Nov 2026 19:50:42 +0000
Message-ID: <592689.patch.08111dae76cf@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/08111dae76cf31d80d4f5edcf1fbbc87a908d15e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/python-packages-base.nix           | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 623f1cf876e4..cc671f5697de 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -7,9 +7,18 @@
 
 let
   inherit (lib)
+    addErrorContext
+    catAttrs
+    concatLists
+    filter
+    isAttrs
     isFunction
+    makeSearchPath
+    mirrorFunctionArgs
     recursiveUpdate
+    removePrefix
     toExtension
+    unique
     ;
 in
 
@@ -34,7 +43,7 @@ let
       boilerplateDisabledAttrNames = [ "disabled" ];
     in
     f:
-    lib.mirrorFunctionArgs f (
+    mirrorFunctionArgs f (
       origArgs':
       let
         # Transparently transition `disabled` -> `meta.problems.unsupportedPython`
@@ -73,7 +82,7 @@ let
           else
             origArgs // newArgs;
       in
-      if lib.isAttrs result then
+      if isAttrs result then
         result
         // {
           overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
@@ -86,7 +95,7 @@ let
     // {
       # Support overriding `f` itself, e.g. `buildPythonPackage.override { }`.
       # Ensure `makeOverridablePythonPackage` is applied to the result.
-      override = lib.mirrorFunctionArgs f.override (
+      override = mirrorFunctionArgs f.override (
         newArgs: makeOverridablePythonPackage (f.override newArgs)
       );
     };
@@ -148,17 +157,15 @@ let
   requiredPythonModules =
     drvs:
     let
-      modules = lib.filter hasPythonModule drvs;
+      modules = filter hasPythonModule drvs;
     in
-    lib.unique (
-      [ python ] ++ modules ++ lib.concatLists (lib.catAttrs "requiredPythonModules" modules)
-    );
+    unique ([ python ] ++ modules ++ concatLists (catAttrs "requiredPythonModules" modules));
 
   # Create a PYTHONPATH from a list of derivations. This function recurses into the items to find derivations
   # providing Python modules.
-  makePythonPath = drvs: lib.makeSearchPath python.sitePackages (requiredPythonModules drvs);
+  makePythonPath = drvs: makeSearchPath python.sitePackages (requiredPythonModules drvs);
 
-  removePythonPrefix = lib.removePrefix namePrefix;
+  removePythonPrefix = removePrefix namePrefix;
 
   mkPythonEditablePackage = callPackage ./editable.nix { };
 
@@ -172,7 +179,7 @@ let
       passthru = (oldAttrs.passthru or { }) // {
         pythonModule = python;
         pythonPath = [ ]; # Deprecated, for compatibility.
-        requiredPythonModules = builtins.addErrorContext "while calculating requiredPythonModules for ${drv.name or drv.pname}:" (
+        requiredPythonModules = addErrorContext "while calculating requiredPythonModules for ${drv.name or drv.pname}:" (
           requiredPythonModules drv.propagatedBuildInputs
         );
       };
