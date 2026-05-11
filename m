From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] trivial-builders: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:15:02 +0000
Message-ID: <519141.patch.c19c79c8b983@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/c19c79c8b9838c2a17d16e4f5afbdf655b640ebf
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 209 ++++++++++--------
 1 file changed, 122 insertions(+), 87 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index dcd69ab5f1dc..98978fbec6bc 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -11,14 +11,57 @@
 
 let
   inherit (lib)
+    all
+    appendContext
+    attrNames
+    concatMapAttrsStringSep
+    concatMapStringsSep
+    concatStrings
+    concatStringsSep
+    elem
+    escapeShellArg
+    escapeShellArgs
+    extendMkDerivation
+    filter
+    filterAttrs
+    filterSource
+    flatten
+    getBin
+    getContext
+    getExe
+    hasPrefix
+    head
+    isAttrs
+    isList
+    isPath
+    isString
+    length
+    listToAttrs
+    makeBinPath
+    map
+    mapAttrs'
+    mapAttrsToList
+    match
     optionalAttrs
     optionalString
-    hasPrefix
+    optionals
+    remove
+    reverseList
+    split
+    splitString
+    toFunction
+    toShellVar
+    typeOf
+    unique
+    unsafeGetAttrPos
     warn
-    map
-    isList
-    foldl'
+    warnIf
     ;
+
+  inherit (builtins) storeDir;
+  inherit (lib.strings) escapeNixString isConvertibleWithToString;
+  inherit (lib.licenses) unfree;
+
   hasRootPrefix = hasPrefix "/";
 in
 
@@ -80,18 +123,18 @@ rec {
     stdenv.mkDerivation (
       finalAttrs:
       let
-        userAttrs = lib.toFunction derivationArgs finalAttrs;
+        userAttrs = toFunction derivationArgs finalAttrs;
       in
       {
         enableParallelBuilding = true;
         inherit name;
-        buildCommand = lib.toFunction buildCommand finalAttrs;
+        buildCommand = toFunction buildCommand finalAttrs;
         passAsFile = defaultPassAsFile ++ (userAttrs.passAsFile or [ ]);
         ${if !userAttrs ? meta then "pos" else null} =
           let
-            args = builtins.attrNames userAttrs;
+            args = attrNames userAttrs;
           in
-          if builtins.length args > 0 then builtins.unsafeGetAttrPos (builtins.head args) userAttrs else null;
+          if length args > 0 then unsafeGetAttrPos (head args) userAttrs else null;
         ${if runLocal then "preferLocalBuild" else null} = true;
         ${if runLocal then "allowSubstitutes" else null} = false;
       }
@@ -100,7 +143,7 @@ rec {
 
   # Docs in doc/build-helpers/trivial-build-helpers.chapter.md
   # See https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeTextFile
-  writeTextFile = lib.extendMkDerivation {
+  writeTextFile = extendMkDerivation {
     constructDrv = stdenvNoCC.mkDerivation;
 
     excludeDrvArgNames = [
@@ -128,7 +171,7 @@ rec {
         allowSubstitutes ? false,
         preferLocalBuild ? true,
         derivationArgs ? { },
-        pos ? builtins.unsafeGetAttrPos (if pname != null then "pname" else "name") args,
+        pos ? unsafeGetAttrPos (if pname != null then "pname" else "name") args,
       }@args:
       {
         inherit
@@ -177,11 +220,11 @@ rec {
 
         meta =
           let
-            matches = builtins.match "/bin/([^/]+)" finalAttrs.destination;
+            matches = match "/bin/([^/]+)" finalAttrs.destination;
             isProgram = finalAttrs.executable && matches != null;
           in
           {
-            ${if isProgram then "mainProgram" else null} = lib.head matches;
+            ${if isProgram then "mainProgram" else null} = head matches;
           }
           // meta
           // derivationArgs.meta or { };
@@ -199,10 +242,10 @@ rec {
     name: text:
     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
     assert
-      lib.strings.isConvertibleWithToString text
-      || throw "pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.";
-    lib.warnIf (!lib.isString text)
-      "pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead, which is deprecated. Use `toString` to convert the value to a string first."
+      isConvertibleWithToString text
+      || throw "pkgs.writeText ${escapeNixString name}: The second argument should be a string, but it's a ${typeOf text} instead.";
+    warnIf (!isString text)
+      "pkgs.writeText ${escapeNixString name}: The second argument should be a string, but it's a ${typeOf text} instead, which is deprecated. Use `toString` to convert the value to a string first."
       writeTextFile
       { inherit name text; };
 
@@ -292,7 +335,7 @@ rec {
       inheritPath ? true,
     }@args:
     writeTextFile {
-      pos = builtins.unsafeGetAttrPos "name" args;
+      pos = unsafeGetAttrPos "name" args;
       inherit
         name
         meta
@@ -305,20 +348,20 @@ rec {
       preferLocalBuild = false;
       text = ''
         #!${runtimeShell}
-        ${lib.concatMapStringsSep "\n" (option: "set -o ${option}") bashOptions}
+        ${concatMapStringsSep "\n" (option: "set -o ${option}") bashOptions}
       ''
-      + lib.optionalString (runtimeEnv != null) (
-        lib.concatMapAttrsStringSep "" (name: value: ''
-          ${lib.toShellVar name value}
+      + optionalString (runtimeEnv != null) (
+        concatMapAttrsStringSep "" (name: value: ''
+          ${toShellVar name value}
           export ${name}
         '') runtimeEnv
       )
       + ''
 
         export PATH="${
-          lib.concatStringsSep ":" (
-            (lib.optionals (runtimeInputs != [ ]) [ (lib.makeBinPath runtimeInputs) ])
-            ++ (lib.optionals inheritPath [ "$PATH" ])
+          concatStringsSep ":" (
+            (optionals (runtimeInputs != [ ]) [ (makeBinPath runtimeInputs) ])
+            ++ (optionals inheritPath [ "$PATH" ])
           )
         }"
       ''
@@ -330,18 +373,16 @@ rec {
 
       checkPhase =
         let
-          excludeFlags = lib.optionals (excludeShellChecks != [ ]) [
+          excludeFlags = optionals (excludeShellChecks != [ ]) [
             "--exclude"
-            (lib.concatStringsSep "," excludeShellChecks)
+            (concatStringsSep "," excludeShellChecks)
           ];
           # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
           # but we still want to use writeShellApplication on those platforms
-          shellcheckCommand = lib.optionalString shellcheck-minimal.compiler.bootstrapAvailable ''
+          shellcheckCommand = optionalString shellcheck-minimal.compiler.bootstrapAvailable ''
             # use shellcheck which does not include docs
             # pandoc takes long to build and documentation isn't needed for just running the cli
-            ${lib.getExe shellcheck-minimal} ${
-              lib.escapeShellArgs (excludeFlags ++ extraShellCheckFlags)
-            } "$target"
+            ${getExe shellcheck-minimal} ${escapeShellArgs (excludeFlags ++ extraShellCheckFlags)} "$target"
           '';
         in
         if checkPhase == null then
@@ -558,7 +599,7 @@ rec {
     other derivations.  A derivation created with `linkFarm` is often used in CI
     as a easy way to build multiple derivations at once.
   */
-  symlinkJoin = lib.extendMkDerivation {
+  symlinkJoin = extendMkDerivation {
     constructDrv = stdenvNoCC.mkDerivation;
 
     excludeDrvArgNames = [
@@ -626,10 +667,7 @@ rec {
           ${postBuild}
         '';
         ${if !args ? meta then "pos" else null} =
-          if args ? pname then
-            builtins.unsafeGetAttrPos "pname" args
-          else
-            builtins.unsafeGetAttrPos "name" args;
+          if args ? pname then unsafeGetAttrPos "pname" args else unsafeGetAttrPos "name" args;
       };
   };
 
@@ -673,13 +711,13 @@ rec {
     name: entries:
     let
       entries' =
-        if (lib.isAttrs entries) then
+        if (isAttrs entries) then
           entries
-        else if (lib.isList entries) then
+        else if (isList entries) then
           # listToAttrs takes the first attribute with a given name, so we
           # reverse the list to get last-wins semantics in case of repeated entries
-          lib.listToAttrs (
-            lib.reverseList (
+          listToAttrs (
+            reverseList (
               map (entry: {
                 inherit (entry) name;
                 value = entry.path;
@@ -689,9 +727,9 @@ rec {
         else
           throw "linkFarm entries must be either attrs or a list!";
 
-      linkCommands = lib.mapAttrsToList (name: path: ''
-        mkdir -p -- "$(dirname -- ${lib.escapeShellArg "${name}"})"
-        ln -s -- ${lib.escapeShellArg "${path}"} ${lib.escapeShellArg "${name}"}
+      linkCommands = mapAttrsToList (name: path: ''
+        mkdir -p -- "$(dirname -- ${escapeShellArg "${name}"})"
+        ln -s -- ${escapeShellArg "${path}"} ${escapeShellArg "${name}"}
       '') entries';
     in
     runCommand name
@@ -700,8 +738,8 @@ rec {
         # This is the best we can do since the other attrs are either defined here, or curried values that
         # we cannot extract a position from
         pos =
-          if (lib.isAttrs entries) && (entries != { }) then
-            builtins.unsafeGetAttrPos (builtins.head (builtins.attrNames entries)) entries
+          if (isAttrs entries) && (entries != { }) then
+            unsafeGetAttrPos (head (attrNames entries)) entries
           else
             null;
         preferLocalBuild = true;
@@ -711,7 +749,7 @@ rec {
       ''
         mkdir -p $out
         cd $out
-        ${lib.concatStrings linkCommands}
+        ${concatStrings linkCommands}
       '';
 
   /**
@@ -760,14 +798,14 @@ rec {
     drv:
     runCommand "${drv.name}-only-bin" { } ''
       mkdir -p $out
-      ln -s ${lib.getBin drv}/bin $out/bin
+      ln -s ${getBin drv}/bin $out/bin
     '';
 
   # Docs in doc/build-helpers/special/makesetuphook.section.md
   # See https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs.makeSetupHook
   makeSetupHook =
     {
-      name ? lib.warn "calling makeSetupHook without passing a name is deprecated." "hook",
+      name ? warn "calling makeSetupHook without passing a name is deprecated." "hook",
       # hooks go in nativeBuildInputs so these will be nativeBuildInputs
       propagatedBuildInputs ? [ ],
       propagatedNativeBuildInputs ? [ ],
@@ -784,7 +822,7 @@ rec {
         // {
           # Make the position of the derivation accurate.
           # Since not having `name` is deprecated, this should be fairly accurate.
-          pos = lib.unsafeGetAttrPos "name" args;
+          pos = unsafeGetAttrPos "name" args;
           pname = name;
           version = "26.05pre-git";
           inherit meta;
@@ -802,9 +840,9 @@ rec {
           cp ${script} $out/nix-support/setup-hook
           recordPropagatedDependencies
         ''
-        + lib.optionalString (substitutions != { }) ''
+        + optionalString (substitutions != { }) ''
           substitute ${script} $out/nix-support/setup-hook ${
-            lib.concatMapAttrsStringSep " " (name: _: "--subst-var ${name}") substitutions
+            concatMapAttrsStringSep " " (name: _: "--subst-var ${name}") substitutions
           }
         ''
       );
@@ -882,14 +920,14 @@ rec {
     let
       # Taken from https://github.com/NixOS/nix/blob/130284b8508dad3c70e8160b15f3d62042fc730a/src/libutil/hash.cc#L84
       nixHashChars = "0123456789abcdfghijklmnpqrsvwxyz";
-      context = builtins.getContext string;
-      derivations = lib.filterAttrs (n: v: v ? outputs) context;
+      context = getContext string;
+      derivations = filterAttrs (n: v: v ? outputs) context;
       # Objects copied from outside of the store, such as paths and
       # `builtins.fetch*`ed ones
-      sources = lib.attrNames (lib.filterAttrs (n: v: v ? path) context);
-      packages = lib.mapAttrs' (name: value: {
+      sources = attrNames (filterAttrs (n: v: v ? path) context);
+      packages = mapAttrs' (name: value: {
         inherit value;
-        name = lib.head (builtins.match "${builtins.storeDir}/[${nixHashChars}]+-(.*)\\.drv" name);
+        name = head (match "${storeDir}/[${nixHashChars}]+-(.*)\\.drv" name);
       }) derivations;
       # The syntax of output paths differs between outputs named `out`
       # and other, explicitly named ones. For explicitly named ones,
@@ -898,37 +936,34 @@ rec {
       # from named output paths. Therefore, we find all the named ones
       # first so we can use them to remove false matches when looking
       # for `out` outputs (see the definition of `outputPaths`).
-      namedOutputPaths = lib.flatten (
-        lib.mapAttrsToList (
+      namedOutputPaths = flatten (
+        mapAttrsToList (
           name: value:
-          (map (
-            output:
-            lib.filter lib.isList (
-              builtins.split "(${builtins.storeDir}/[${nixHashChars}]+-${name}-${output})" string
-            )
-          ) (lib.remove "out" value.outputs))
+          (map (output: filter isList (split "(${storeDir}/[${nixHashChars}]+-${name}-${output})" string)) (
+            remove "out" value.outputs
+          ))
         ) packages
       );
       # Only `out` outputs
-      outputPaths = lib.flatten (
-        lib.mapAttrsToList (
+      outputPaths = flatten (
+        mapAttrsToList (
           name: value:
-          if lib.elem "out" value.outputs then
-            lib.filter (
+          if elem "out" value.outputs then
+            filter (
               x:
-              lib.isList x
+              isList x
               &&
                 # If the matched path is in `namedOutputPaths`,
                 # it's a partial match of an output path where
                 # the output name isn't `out`
-                lib.all (o: !lib.hasPrefix (lib.head x) o) namedOutputPaths
-            ) (builtins.split "(${builtins.storeDir}/[${nixHashChars}]+-${name})" string)
+                all (o: !hasPrefix (head x) o) namedOutputPaths
+            ) (split "(${storeDir}/[${nixHashChars}]+-${name})" string)
           else
             [ ]
         ) packages
       );
-      allPaths = lib.concatStringsSep "\n" (lib.unique (sources ++ namedOutputPaths ++ outputPaths));
-      allPathsWithContext = builtins.appendContext allPaths context;
+      allPaths = concatStringsSep "\n" (unique (sources ++ namedOutputPaths ++ outputPaths));
+      allPathsWithContext = appendContext allPaths context;
     in
     if builtins ? getContext then
       writeText "string-references" allPathsWithContext
@@ -937,7 +972,7 @@ rec {
 
   # Docs in doc/build-helpers/fetchers.chapter.md
   # See https://nixos.org/manual/nixpkgs/unstable/#requirefile
-  requireFile = lib.extendMkDerivation {
+  requireFile = extendMkDerivation {
     constructDrv = stdenvNoCC.mkDerivation;
 
     excludeDrvArgNames = [
@@ -979,7 +1014,7 @@ rec {
             '';
         hashAlgo =
           if hash != null then
-            (builtins.head (lib.strings.splitString "-" hash))
+            (head (splitString "-" hash))
           else if sha256 != null then
             "sha256"
           else
@@ -1000,24 +1035,24 @@ rec {
         outputHash = hash_;
         preferLocalBuild = true;
         builder = writeScript "restrict-message" ''
-          printf '%s' ${lib.escapeShellArg msg}
+          printf '%s' ${escapeShellArg msg}
           exit 1
         '';
         meta = {
-          license = lib.licenses.unfree;
+          license = unfree;
         }
         // meta;
       }
-      // (lib.optionalAttrs (name == null) {
+      // (optionalAttrs (name == null) {
         # The case of providing `url`, but not `name`. This has
         # weird interactions with the positioning system
 
         # When we set `name` explicitly here, we override where the
         # position is read from. So we must fix it here.
-        pos = lib.unsafeGetAttrPos "url" args;
+        pos = unsafeGetAttrPos "url" args;
 
         # If a name is not provided, use the basename of the url
-        name = builtins.warn "providing a URL without a name is deprecated" baseNameOf (toString url);
+        name = warn "providing a URL without a name is deprecated" baseNameOf (toString url);
       });
 
     inheritFunctionArgs = false;
@@ -1029,7 +1064,7 @@ rec {
     If you need the store path of a file, `${copyPathToStore <path>}` can be
     shortened to `${<path>}`.
   */
-  copyPathToStore = builtins.filterSource (p: t: true);
+  copyPathToStore = filterSource (p: t: true);
 
   /**
     Copy a list of paths to the Nix store.
@@ -1055,7 +1090,7 @@ rec {
     }
     ```
   */
-  applyPatches = lib.extendMkDerivation {
+  applyPatches = extendMkDerivation {
     constructDrv = stdenvNoCC.mkDerivation;
 
     extendDrvArgs =
@@ -1068,9 +1103,9 @@ rec {
       assert
         !args ? passthru || throw "applyPatches will not merge 'passthru', change it in 'src' instead";
       let
-        keepAttrs = names: lib.filterAttrs (name: val: lib.elem name names);
+        keepAttrs = names: filterAttrs (name: val: elem name names);
         # enables tools like nix-update to determine what src attributes to replace
-        extraPassthru = lib.optionalAttrs (lib.isAttrs finalAttrs.src) (
+        extraPassthru = optionalAttrs (isAttrs finalAttrs.src) (
           keepAttrs [
             "rev"
             "tag"
@@ -1083,9 +1118,9 @@ rec {
       {
         name =
           args.name or (
-            if builtins.isPath finalAttrs.src then
+            if isPath finalAttrs.src then
               baseNameOf finalAttrs.src + "-patched"
-            else if builtins.isAttrs finalAttrs.src && (finalAttrs.src ? name) then
+            else if isAttrs finalAttrs.src && (finalAttrs.src ? name) then
               finalAttrs.src.name + "-patched"
             else
               throw "applyPatches: please supply a `name` argument because a default name can only be computed when the `src` is a path or is an attribute set with a `name` attribute."
@@ -1093,7 +1128,7 @@ rec {
 
         # Manually setting `name` can mess up positioning.
         # This should fix it.
-        pos = builtins.unsafeGetAttrPos "src" args;
+        pos = unsafeGetAttrPos "src" args;
 
         preferLocalBuild = true;
         allowSubstitutes = false;
@@ -1112,7 +1147,7 @@ rec {
         passthru = extraPassthru // finalAttrs.src.passthru or { };
 
         # Carry (and merge) information from the underlying `src` if present.
-        meta = lib.optionalAttrs (finalAttrs.src ? meta) (removeAttrs finalAttrs.src.meta [ "position" ]);
+        meta = optionalAttrs (finalAttrs.src ? meta) (removeAttrs finalAttrs.src.meta [ "position" ]);
       };
   };
 
