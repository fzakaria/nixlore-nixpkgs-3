From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] writers: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:15:03 +0000
Message-ID: <519141.patch.6820a14cf6ac@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/6820a14cf6acd09973f6f628a65d10feb113b383
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 119 ++++++++++++++-----------
 1 file changed, 65 insertions(+), 54 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 512bd42b7fc8..00004fe70b9b 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -12,15 +12,30 @@
 }:
 let
   inherit (lib)
+    all
     concatMapStringsSep
+    concatStringsSep
     elem
     escapeShellArg
+    escapeShellArgs
+    getBin
+    getExe
+    getLib
+    hasSuffix
+    isAttrs
+    isDerivation
+    isInt
     last
+    makeBinPath
+    match
+    optional
     optionalString
-    strings
+    optionals
+    split
     toFunction
     types
     ;
+  inherit (lib.cli) toCommandLineShell toCommandLineShellGNU;
 in
 rec {
   /**
@@ -97,13 +112,11 @@ rec {
       makeWrapperArgs ? [ ],
     }:
     nameOrPath: content:
-    assert
-      (types.path.check nameOrPath)
-      || (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
+    assert (types.path.check nameOrPath) || (match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
     assert (types.path.check content) || (types.str.check content);
     let
       nameIsPath = types.path.check nameOrPath;
-      name = last (builtins.split "/" nameOrPath);
+      name = last (split "/" nameOrPath);
       path = if nameIsPath then nameOrPath else "/bin/${name}";
       # The inner derivation which creates the executable under $out/bin (never at $out directly)
       # This is required in order to support wrapping, as wrapped programs consist of
@@ -245,13 +258,11 @@ rec {
       makeWrapperArgs ? [ ],
     }:
     nameOrPath: content:
-    assert
-      (types.path.check nameOrPath)
-      || (builtins.match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
+    assert (types.path.check nameOrPath) || (match "([0-9A-Za-z._])[0-9A-Za-z._-]*" nameOrPath != null);
     assert (types.path.check content) || (types.str.check content);
     let
       nameIsPath = types.path.check nameOrPath;
-      name = last (builtins.split "/" nameOrPath);
+      name = last (split "/" nameOrPath);
       path = if nameIsPath then nameOrPath else "/bin/${name}";
       # The inner derivation which creates the executable under $out/bin (never at $out directly)
       # This is required in order to support wrapping, as wrapped programs consist of at least two files: the executable and the wrapper.
@@ -275,11 +286,11 @@ rec {
           )
           ''
             ${compileScript}
-            ${lib.optionalString strip "${lib.getBin buildPackages.bintools-unwrapped}/bin/${buildPackages.bintools-unwrapped.targetPrefix}strip -S $out"}
+            ${optionalString strip "${getBin buildPackages.bintools-unwrapped}/bin/${buildPackages.bintools-unwrapped.targetPrefix}strip -S $out"}
             # Sometimes binaries produced for darwin (e. g. by GHC) won't be valid
             # mach-o executables from the get-go, but need to be corrected somehow
             # which is done by fixupPhase.
-            ${lib.optionalString pkgs.stdenvNoCC.hostPlatform.isDarwin "fixupPhase"}
+            ${optionalString pkgs.stdenvNoCC.hostPlatform.isDarwin "fixupPhase"}
             mv $out tmp
             mkdir -p $out/$(dirname "${path}")
             mv tmp $out/${path}
@@ -331,10 +342,10 @@ rec {
   */
   writeBash =
     name: argsOrScript:
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
-      makeScriptWriter (argsOrScript // { interpreter = "${lib.getExe pkgs.bashNonInteractive}"; }) name
+    if isAttrs argsOrScript && !isDerivation argsOrScript then
+      makeScriptWriter (argsOrScript // { interpreter = "${getExe pkgs.bashNonInteractive}"; }) name
     else
-      makeScriptWriter { interpreter = "${lib.getExe pkgs.bashNonInteractive}"; } name argsOrScript;
+      makeScriptWriter { interpreter = "${getExe pkgs.bashNonInteractive}"; } name argsOrScript;
 
   /**
     Like writeScriptBin but the first line is a shebang to bash
@@ -404,18 +415,18 @@ rec {
   */
   writeDash =
     name: argsOrScript:
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
+    if isAttrs argsOrScript && !isDerivation argsOrScript then
       makeScriptWriter (
         argsOrScript
         // {
-          interpreter = "${lib.getExe pkgs.dash}";
-          check = argsOrScript.check or "${lib.getExe buildPackages.dash} -n";
+          interpreter = "${getExe pkgs.dash}";
+          check = argsOrScript.check or "${getExe buildPackages.dash} -n";
         }
       ) name
     else
       makeScriptWriter {
-        interpreter = "${lib.getExe pkgs.dash}";
-        check = "${lib.getExe buildPackages.dash} -n";
+        interpreter = "${getExe pkgs.dash}";
+        check = "${getExe buildPackages.dash} -n";
       } name argsOrScript;
 
   /**
@@ -485,18 +496,18 @@ rec {
   */
   writeFish =
     name: argsOrScript:
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
+    if isAttrs argsOrScript && !isDerivation argsOrScript then
       makeScriptWriter (
         argsOrScript
         // {
-          interpreter = "${lib.getExe pkgs.fish} --no-config";
-          check = "${lib.getExe buildPackages.fish} --no-config --no-execute"; # syntax check only
+          interpreter = "${getExe pkgs.fish} --no-config";
+          check = "${getExe buildPackages.fish} --no-config --no-execute"; # syntax check only
         }
       ) name
     else
       makeScriptWriter {
-        interpreter = "${lib.getExe pkgs.fish} --no-config";
-        check = "${lib.getExe buildPackages.fish} --no-config --no-execute"; # syntax check only
+        interpreter = "${getExe pkgs.fish} --no-config";
+        check = "${getExe buildPackages.fish} --no-config --no-execute"; # syntax check only
       } name argsOrScript;
 
   /**
@@ -606,7 +617,7 @@ rec {
     {
       makeWrapperArgs ? [ ],
       babashka ? pkgs.babashka-unwrapped,
-      check ? "${lib.getExe buildPackages.clj-kondo} --lint",
+      check ? "${getExe buildPackages.clj-kondo} --lint",
       ...
     }@args:
     makeScriptWriter (
@@ -614,7 +625,7 @@ rec {
         "babashka"
       ])
       // {
-        interpreter = "${lib.getExe babashka}";
+        interpreter = "${getExe babashka}";
       }
     ) name;
 
@@ -690,7 +701,7 @@ rec {
       ...
     }@config:
     content:
-    assert builtins.all builtins.isInt srfi;
+    assert all isInt srfi;
     let
       finalGuile = pkgs.buildEnv {
         name = "guile-env";
@@ -711,7 +722,7 @@ rec {
           "srfi"
         ])
         // {
-          interpreter = "${lib.getExe finalGuile} \\";
+          interpreter = "${getExe finalGuile} \\";
           makeWrapperArgs = [
             "--set"
             "GUILE_LOAD_PATH"
@@ -734,12 +745,12 @@ rec {
         certain complication must be made to ensure correctness.
       */
       (
-        lib.concatStringsSep "\n" [
-          (lib.concatStringsSep " " (
+        concatStringsSep "\n" [
+          (concatStringsSep " " (
             [ "--no-auto-compile" ]
-            ++ lib.optional r6rs "--r6rs"
-            ++ lib.optional r7rs "--r7rs"
-            ++ lib.optional (srfi != [ ]) ("--use-srfi=" + concatMapStringsSep "," toString srfi)
+            ++ optional r6rs "--r6rs"
+            ++ optional r7rs "--r7rs"
+            ++ optional (srfi != [ ]) ("--use-srfi=" + concatMapStringsSep "," toString srfi)
             ++ [ "-s" ]
           ))
           "!#"
@@ -788,7 +799,7 @@ rec {
     makeBinWriter {
       compileScript = ''
         cp $contentPath tmp.hs
-        ${(ghc.withPackages (toFunction libraries))}/bin/ghc ${lib.escapeShellArgs ghcArgs'} tmp.hs
+        ${(ghc.withPackages (toFunction libraries))}/bin/ghc ${escapeShellArgs ghcArgs'} tmp.hs
         mv tmp $out
       '';
       inherit makeWrapperArgs strip;
@@ -829,7 +840,7 @@ rec {
         explicitBool = false;
       };
 
-      nimCompileCmdArgs = lib.cli.toCommandLineShell optionFormat (
+      nimCompileCmdArgs = toCommandLineShell optionFormat (
         {
           d = "release";
           nimcache = ".";
@@ -840,7 +851,7 @@ rec {
     makeBinWriter {
       compileScript = ''
         cp $contentPath tmp.nim
-        ${lib.getExe nim} compile ${nimCompileCmdArgs} tmp.nim
+        ${getExe nim} compile ${nimCompileCmdArgs} tmp.nim
         mv tmp $out
       '';
       inherit makeWrapperArgs strip;
@@ -890,7 +901,7 @@ rec {
     name: argsOrScript:
     let
       # Separate the shebang from doc comments attached to `main`.
-      interpreter = "${lib.getExe pkgs.nushell} --no-config-file\n";
+      interpreter = "${getExe pkgs.nushell} --no-config-file\n";
 
       # The only tool that can serve this purpose seems to be the Nushell
       # built-in `nu-check`. Since that is a built-in, a Nushell script that
@@ -901,7 +912,7 @@ rec {
         inherit interpreter;
       } "nu-check-wrapper" "def main [path] { nu-check --debug $path }";
     in
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
+    if isAttrs argsOrScript && !isDerivation argsOrScript then
       makeScriptWriter (
         {
           inherit check;
@@ -1055,12 +1066,12 @@ rec {
       strip ? true,
     }:
     let
-      darwinArgs = lib.optionals stdenv.hostPlatform.isDarwin [ "-L${lib.getLib libiconv}/lib" ];
+      darwinArgs = optionals stdenv.hostPlatform.isDarwin [ "-L${getLib libiconv}/lib" ];
     in
     makeBinWriter {
       compileScript = ''
         cp "$contentPath" tmp.rs
-        PATH=${lib.makeBinPath [ pkgs.gcc ]} ${rustc}/bin/rustc ${lib.escapeShellArgs rustcArgs} ${lib.escapeShellArgs darwinArgs} -o "$out" tmp.rs
+        PATH=${makeBinPath [ pkgs.gcc ]} ${rustc}/bin/rustc ${escapeShellArgs rustcArgs} ${escapeShellArgs darwinArgs} -o "$out" tmp.rs
       '';
       inherit makeWrapperArgs strip;
     } name;
@@ -1115,7 +1126,7 @@ rec {
     in
     writeDash name ''
       export NODE_PATH=${node-env}/lib/node_modules
-      exec ${lib.getExe pkgs.nodejs-slim} ${pkgs.writeText "js" content} "$@"
+      exec ${getExe pkgs.nodejs-slim} ${pkgs.writeText "js" content} "$@"
     '';
 
   /**
@@ -1137,9 +1148,9 @@ rec {
       ''
         printf "%s" "$text" | nginxfmt --max-empty-lines 0 - > $out
         sed -i 's/ ;/;/g' $out
-        echo "gixy flags: ${lib.cli.toCommandLineShellGNU { } gixyArgs}"
+        echo "gixy flags: ${toCommandLineShellGNU { } gixyArgs}"
         gixy ${
-          lib.cli.toCommandLineShellGNU { } gixyArgs
+          toCommandLineShellGNU { } gixyArgs
         } $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
       '';
 
@@ -1169,7 +1180,7 @@ rec {
     makeScriptWriter (
       (removeAttrs args [ "libraries" ])
       // {
-        interpreter = "${lib.getExe (pkgs.perl.withPackages (p: libraries))}";
+        interpreter = "${getExe (pkgs.perl.withPackages (p: libraries))}";
       }
     ) name;
 
@@ -1329,8 +1340,8 @@ rec {
     }@args:
     nameOrPath:
     let
-      fname = last (builtins.split "/" nameOrPath);
-      path = if strings.hasSuffix ".fsx" nameOrPath then nameOrPath else "${nameOrPath}.fsx";
+      fname = last (split "/" nameOrPath);
+      path = if hasSuffix ".fsx" nameOrPath then nameOrPath else "${nameOrPath}.fsx";
       _nugetDeps = mkNugetDeps {
         name = "${fname}-nuget-deps";
         nugetDeps = libraries;
@@ -1351,10 +1362,10 @@ rec {
         export DOTNET_SKIP_WORKLOAD_INTEGRITY_CHECK=1
         script="$1"; shift
         (
-          ${lib.getExe dotnet-sdk} new nugetconfig
-          ${lib.getExe dotnet-sdk} nuget disable source nuget
+          ${getExe dotnet-sdk} new nugetconfig
+          ${getExe dotnet-sdk} nuget disable source nuget
         ) > /dev/null
-        ${lib.getExe dotnet-sdk} fsi --quiet --nologo --readline- ${fsi-flags} "$@" < "$script"
+        ${getExe dotnet-sdk} fsi --quiet --nologo --readline- ${fsi-flags} "$@" < "$script"
       '';
 
     in
@@ -1493,7 +1504,7 @@ rec {
   writeCosh =
     name: argsOrScript:
     let
-      interpreter = lib.getExe pkgs.cosh;
+      interpreter = getExe pkgs.cosh;
       check = writeDash "cosh-compile-check" ''
         set -euf
         checkfile="check.chc"
@@ -1501,7 +1512,7 @@ rec {
         [ -f "$checkfile" ]
       '';
     in
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
+    if isAttrs argsOrScript && !isDerivation argsOrScript then
       makeScriptWriter ({ inherit interpreter check; } // argsOrScript) name
     else
       makeScriptWriter { inherit interpreter check; } name argsOrScript;
@@ -1540,8 +1551,8 @@ rec {
   writeCoshBin =
     name: argsOrScript:
     let
-      interpreter = lib.getExe pkgs.cosh;
-      makeWrapperArgs = lib.optionals (lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript) (
+      interpreter = getExe pkgs.cosh;
+      makeWrapperArgs = optionals (isAttrs argsOrScript && !isDerivation argsOrScript) (
         argsOrScript.makeWrapperArgs or [ ]
       );
       bytecode =
@@ -1570,5 +1581,5 @@ rec {
           inherit makeWrapperArgs;
         } "/bin/${name}" content;
     in
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then writer else writer argsOrScript;
+    if isAttrs argsOrScript && !isDerivation argsOrScript then writer else writer argsOrScript;
 }
