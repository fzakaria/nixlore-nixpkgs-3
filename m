From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.buildEnv: pick outputs correctly, refactor
Date: Sun, 12 Nov 2017 09:22:55 +0000
Message-ID: <31555.patch.658683cd3878@nixpkgs.nixlore.dev>
In-Reply-To: <31555@nixpkgs.nixlore.dev>
References: <31555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31555/commits/658683cd3878b0fd88ff1fdd1a187ab45203becd
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This copies some of the output picking logic from buildEnv. Includes a
local version of closePropagation that sets `outputUnspecified` to all
derivations it produces.
---
 .../interpreters/python/wrapper.nix           | 81 +++++++++++--------
 1 file changed, 49 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index f42caf92c170..7095250581a2 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -1,59 +1,76 @@
+/* Create a Python executable that knows about additional packages. */
+
 { stdenv, python, buildEnv, makeWrapper
 , extraLibs ? []
 , extraOutputsToInstall ? []
 , postBuild ? ""
 , ignoreCollisions ? false }:
 
-# Create a python executable that knows about additional packages.
+with stdenv.lib;
+
 let
-  recursivePthLoader = import ../../python-modules/recursive-pth-loader/default.nix { stdenv = stdenv; python = python; };
-  env = let
-    paths = stdenv.lib.closePropagation (extraLibs ++ [ python recursivePthLoader ] ) ;
-  in buildEnv {
-    name = "${python.name}-env";
+  recursivePthLoader = import ../../python-modules/recursive-pth-loader/default.nix {
+    inherit stdenv python;
+  };
+  inputs = extraLibs ++ [ python recursivePthLoader ];
+  # https://git.io/vFV56
+  pickOutputs = drv:
+    if (drv.outputUnspecified or false) && (drv.meta.outputsToInstall or null) != null
+    then (map (out: getOutput out drv) drv.meta.outputsToInstall)
+    else [ drv ]
+    ++ filter isNull (map (out: getOutput out drv) extraOutputsToInstall);
+  closePropagation' = drvs:
+    map (drv: drv // { outputUnspecified = true; }) (closePropagation drvs);
+  paths = concatLists (map pickOutputs (closePropagation' inputs));
+  self = buildEnv {
+    inherit ignoreCollisions extraOutputsToInstall paths;
+    inherit (python) meta;
 
-    inherit paths;
-    inherit ignoreCollisions extraOutputsToInstall;
+    name = "${python.name}-env";
+    buildInputs = [ makeWrapper ];
 
     postBuild = ''
-      . "${makeWrapper}/nix-support/setup-hook"
-
-      if [ -L "$out/bin" ]; then
-          unlink "$out/bin"
+      if [ -L $out/bin ]; then
+        unlink $out/bin
       fi
-      mkdir -p "$out/bin"
-
-      for path in ${stdenv.lib.concatStringsSep " " paths}; do
-        if [ -d "$path/bin" ]; then
-          cd "$path/bin"
-          for prg in *; do
-            if [ -f "$prg" ]; then
-              rm -f "$out/bin/$prg"
-              if [ -x "$prg" ]; then
-                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set PYTHONHOME "$out" --set PYTHONNOUSERSITE "true"
-              fi
+
+      mkdir -p $out/bin
+
+      for path in ${concatStringsSep " " paths}; do
+        if [ -d $path/bin ]; then
+          cd $path/bin
+          for x in *; do
+            if [ -f $x ] && [ -x $x ]; then
+              rm -f $out/bin/$x
+              makeWrapper $path/bin/$x $out/bin/$x \
+                --set PYTHONHOME $out \
+                --set PYTHONNOUSERSITE true
             fi
           done
         fi
       done
-    '' + postBuild;
 
-    inherit (python) meta;
+      ${postBuild}
+    '';
 
     passthru = python.passthru // {
-      interpreter = "${env}/bin/${python.executable}";
       inherit python;
+      interpreter = "${self}/bin/${python.executable}";
       env = stdenv.mkDerivation {
         name = "interactive-${python.name}-environment";
-        nativeBuildInputs = [ env ];
+        nativeBuildInputs = [ self ];
 
         buildCommand = ''
-          echo >&2 ""
-          echo >&2 "*** Python 'env' attributes are intended for interactive nix-shell sessions, not for building! ***"
-          echo >&2 ""
+	  cat >&2 << EOF
+
+*** Python 'env' attributes are intended for interactive nix-shell sessions, not for building! ***
+
+EOF
           exit 1
         '';
-    };
+      };
     };
   };
-in env
+in
+
+self
