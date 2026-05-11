From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] rust/buildRustCrate: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:58 +0000
Message-ID: <519141.patch.6da02ff42894@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/6da02ff4289463510a0b8411a03d66a778821bc1
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-crate/default.nix         | 117 +++++++++++-------
 1 file changed, 72 insertions(+), 45 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 574af45c0575..7e873a2f434d 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -22,37 +22,65 @@
 }:
 
 let
+  inherit (lib)
+    any
+    attrByPath
+    attrNames
+    concatMap
+    concatMapStringsSep
+    concatStringsSep
+    filter
+    findFirst
+    foldl'
+    getLib
+    hasAttr
+    hasInfix
+    hasPrefix
+    hashString
+    isList
+    isString
+    makeOverridable
+    mapAttrsToList
+    optional
+    optionalString
+    optionals
+    replaceStrings
+    sort
+    substring
+    unique
+    ;
+
   # Create rustc arguments to link against the given list of dependencies
   # and renames.
   #
   # See docs for crateRenames below.
   mkRustcDepArgs =
     dependencies: crateRenames:
-    lib.concatMapStringsSep " " (
+    concatMapStringsSep " " (
       dep:
       let
-        normalizeName = lib.replaceStrings [ "-" ] [ "_" ];
+        normalizeName = replaceStrings [ "-" ] [ "_" ];
         extern = normalizeName dep.libName;
         # Find a choice that matches in name and optionally version.
         findMatchOrUseExtern =
           choices:
-          lib.findFirst (choice: (!(choice ? version) || choice.version == dep.version or "")) {
+          findFirst (choice: (!(choice ? version) || choice.version == dep.version or "")) {
             rename = extern;
           } choices;
         name =
-          if lib.hasAttr dep.crateName crateRenames then
+          if hasAttr dep.crateName crateRenames then
             let
               choices = crateRenames.${dep.crateName};
             in
-            normalizeName (if builtins.isList choices then (findMatchOrUseExtern choices).rename else choices)
+            normalizeName (if isList choices then (findMatchOrUseExtern choices).rename else choices)
           else
             extern;
-        opts = lib.optionalString (dep.stdlib or false) "noprelude:";
+        opts = optionalString (dep.stdlib or false) "noprelude:";
         filename =
-          if lib.any (x: x == "lib" || x == "rlib") dep.crateType then
+          if any (x: x == "lib" || x == "rlib") dep.crateType then
             "${dep.metadata}.rlib"
           # Adjust lib filename for crates of type proc-macro. Proc macros are compiled/run on the build platform architecture.
-          else if (lib.attrByPath [ "procMacro" ] false dep) then
+          else if (attrByPath [ "procMacro" ] false dep) then
             "${dep.metadata}${stdenv.buildPlatform.extensions.library}"
           else
             "${dep.metadata}${stdenv.hostPlatform.extensions.library}";
@@ -61,7 +89,7 @@ let
     ) dependencies;
 
   # Create feature arguments for rustc.
-  mkRustcFeatureArgs = lib.concatMapStringsSep " " (f: ''--cfg feature=\"${f}\"'');
+  mkRustcFeatureArgs = concatMapStringsSep " " (f: ''--cfg feature=\"${f}\"'');
 
   # Translate a Cargo.toml `[lints]` table into rustc flags.
   #
@@ -98,16 +126,16 @@ let
       toolPrefix = tool: if tool == "rust" then "" else "${tool}::";
       normalize =
         val:
-        if builtins.isString val then
+        if isString val then
           {
             level = val;
             priority = 0;
           }
         else
           { priority = 0; } // val;
-      entries = lib.concatMap (
+      entries = concatMap (
         tool:
-        lib.mapAttrsToList (
+        mapAttrsToList (
           name: val:
           let
             e = normalize val;
@@ -117,8 +145,8 @@ let
             flag = "${levelFlag.${e.level}} ${toolPrefix tool}${name}";
           }
         ) lints.${tool}
-      ) (builtins.attrNames lints);
-      sorted = lib.sort (a: b: a.priority < b.priority) entries;
+      ) (attrNames lints);
+      sorted = sort (a: b: a.priority < b.priority) entries;
     in
     map (e: e.flag) sorted;
 
@@ -128,7 +156,7 @@ let
   # special "noprelude:" modifier. If in later versions of Rust this is
   # stabilized we can account for that here, too, so we don't opt into
   # instability unnecessarily.
-  needUnstableCLI = dependencies: lib.any (dep: dep.stdlib or false) dependencies;
+  needUnstableCLI = dependencies: any (dep: dep.stdlib or false) dependencies;
 
   inherit (import ./log.nix { inherit lib; }) noisily echo_colored;
 
@@ -153,7 +181,7 @@ in
   * the underlying stdenv.mkDerivation.
 */
 crate_:
-lib.makeOverridable
+makeOverridable
   (
     # The rust compiler to use.
     {
@@ -357,7 +385,7 @@ lib.makeOverridable
     }:
 
     let
-      crate = crate_ // (lib.attrByPath [ crate_.crateName ] (attr: { }) crateOverrides crate_);
+      crate = crate_ // (attrByPath [ crate_.crateName ] (attr: { }) crateOverrides crate_);
       dependencies_ = dependencies;
       buildDependencies_ = buildDependencies;
       devDependencies_ = devDependencies;
@@ -394,7 +422,7 @@ lib.makeOverridable
       extraRustcOptsForBuildRs_ = extraRustcOptsForBuildRs;
       extraRustcOptsForProcMacro_ = extraRustcOptsForProcMacro;
       buildTests_ = buildTests;
-      procMacro = lib.attrByPath [ "procMacro" ] false crate;
+      procMacro = attrByPath [ "procMacro" ] false crate;
       # For proc-macros, prefer the *ForProcMacro variant at each level
       # (crate attr, override arg) and fall back to extraRustcOpts.
       crateExtraRustcOpts =
@@ -423,7 +451,7 @@ lib.makeOverridable
       # crate2nix has a hack for the old bash based build script that did split
       # entries at `,`. No we have to work around that hack.
       # https://github.com/kolloch/crate2nix/blame/5b19c1b14e1b0e5522c3e44e300d0b332dc939e7/crate2nix/templates/build.nix.tera#L89
-      crateBin = lib.filter (bin: !(bin ? name && bin.name == ",")) (crate.crateBin or [ ]);
+      crateBin = filter (bin: !(bin ? name && bin.name == ",")) (crate.crateBin or [ ]);
       hasCrateBin = crate ? crateBin;
 
       buildCrate = import ./build-crate.nix {
@@ -457,7 +485,7 @@ lib.makeOverridable
           ;
 
         src = crate.src or (fetchCrate { inherit (crate) crateName version sha256; });
-        name = "rust_${crate.crateName}-${crate.version}${lib.optionalString buildTests_ "-test"}";
+        name = "rust_${crate.crateName}-${crate.version}${optionalString buildTests_ "-test"}";
         version = crate.version;
         depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
         nativeBuildInputs = [
@@ -465,26 +493,25 @@ lib.makeOverridable
           cargo
           jq
         ]
-        ++ lib.optional useClippy clippy
-        ++ lib.optionals stdenv.hasCC [ stdenv.cc ]
-        ++ lib.optionals stdenv.buildPlatform.isDarwin [ libiconv ]
+        ++ optional useClippy clippy
+        ++ optionals stdenv.hasCC [ stdenv.cc ]
+        ++ optionals stdenv.buildPlatform.isDarwin [ libiconv ]
         ++ (crate.nativeBuildInputs or [ ])
         ++ nativeBuildInputs_;
         buildInputs =
-          lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
+          optionals stdenv.hostPlatform.isDarwin [ libiconv ]
           ++ (crate.buildInputs or [ ])
           ++ buildInputs_
           ++ completePropagatedBuildInputs;
         # Dev-dependencies are only linked when building tests, mirroring
         # Cargo. When buildTests is false this is a no-op, so the metadata
         # hash and store path of normal lib/bin builds are unchanged.
-        dependencies = map lib.getLib (dependencies_ ++ lib.optionals buildTests_ devDependencies_);
-        buildDependencies = map lib.getLib buildDependencies_;
+        dependencies = map getLib (dependencies_ ++ optionals buildTests_ devDependencies_);
+        buildDependencies = map getLib buildDependencies_;
 
-        completeDeps = lib.unique (dependencies ++ lib.concatMap (dep: dep.completeDeps) dependencies);
-        completeBuildDeps = lib.unique (
-          buildDependencies
-          ++ lib.concatMap (dep: dep.completeBuildDeps ++ dep.completeDeps) buildDependencies
+        completeDeps = unique (dependencies ++ concatMap (dep: dep.completeDeps) dependencies);
+        completeBuildDeps = unique (
+          buildDependencies ++ concatMap (dep: dep.completeBuildDeps ++ dep.completeDeps) buildDependencies
         );
 
         # Propagated native build inputs from this crate and all transitive Rust
@@ -492,9 +519,9 @@ lib.makeOverridable
         # a crate can declare `propagatedBuildInputs` in its override and they
         # will automatically be added to the buildInputs of every crate that
         # depends on it, without having to repeat them up the dependency tree.
-        completePropagatedBuildInputs = lib.unique (
+        completePropagatedBuildInputs = unique (
           (crate.propagatedBuildInputs or [ ])
-          ++ lib.concatMap (dep: dep.completePropagatedBuildInputs or [ ]) dependencies
+          ++ concatMap (dep: dep.completePropagatedBuildInputs or [ ]) dependencies
         );
 
         # Create a list of features that are enabled by the crate itself and
@@ -502,19 +529,19 @@ lib.makeOverridable
         # with a forward slash, since they are passed through to dependencies,
         # and dep: features, since they're internal-only and do nothing except
         # enable optional dependencies.
-        crateFeatures = lib.optionals (crate ? features) (
-          builtins.filter (f: !(lib.hasInfix "/" f || lib.hasPrefix "dep:" f)) (crate.features ++ features)
+        crateFeatures = optionals (crate ? features) (
+          filter (f: !(hasInfix "/" f || hasPrefix "dep:" f)) (crate.features ++ features)
         );
 
         libName = if crate ? libName then crate.libName else crate.crateName;
-        libPath = lib.optionalString (crate ? libPath) crate.libPath;
+        libPath = optionalString (crate ? libPath) crate.libPath;
 
         # Seed the symbol hashes with something unique every time.
         # https://doc.rust-lang.org/1.0.0/rustc/metadata/loader/index.html#frobbing-symbols
         metadata =
           let
-            depsMetadata = lib.foldl' (str: dep: str + dep.metadata) "" (dependencies ++ buildDependencies);
-            hashedMetadata = builtins.hashString "sha256" (
+            depsMetadata = foldl' (str: dep: str + dep.metadata) "" (dependencies ++ buildDependencies);
+            hashedMetadata = hashString "sha256" (
               crateName
               + "-"
               + crateVersion
@@ -526,13 +553,13 @@ lib.makeOverridable
               + stdenv.hostPlatform.rust.rustcTarget
             );
           in
-          lib.substring 0 10 hashedMetadata;
+          substring 0 10 hashedMetadata;
 
         build = crate.build or "";
         # Either set to a concrete sub path to the crate root
         # or use `null` for auto-detect.
         workspace_member = crate.workspace_member or ".";
-        crateAuthors = if crate ? authors && lib.isList crate.authors then crate.authors else [ ];
+        crateAuthors = if crate ? authors && isList crate.authors then crate.authors else [ ];
         crateDescription = crate.description or "";
         crateHomepage = crate.homepage or "";
         crateLicense = crate.license or "";
@@ -545,24 +572,24 @@ lib.makeOverridable
         crateType =
           if procMacro then
             [ "proc-macro" ]
-          else if lib.attrByPath [ "plugin" ] false crate then
+          else if attrByPath [ "plugin" ] false crate then
             [ "dylib" ]
           else
             (crate.type or [ "lib" ]);
-        colors = lib.attrByPath [ "colors" ] "always" crate;
-        extraLinkFlags = lib.concatStringsSep " " (crate.extraLinkFlags or [ ]);
+        colors = attrByPath [ "colors" ] "always" crate;
+        extraLinkFlags = concatStringsSep " " (crate.extraLinkFlags or [ ]);
         edition = crate.edition or null;
         codegenUnits = if crate ? codegenUnits then crate.codegenUnits else defaultCodegenUnits;
         extraRustcOpts =
           crateExtraRustcOpts
           ++ overrideExtraRustcOpts
           ++ lintFlags
-          ++ (lib.optional (edition != null) "--edition ${edition}");
+          ++ (optional (edition != null) "--edition ${edition}");
         extraRustcOptsForBuildRs =
-          lib.optionals (crate ? extraRustcOptsForBuildRs) crate.extraRustcOptsForBuildRs
+          optionals (crate ? extraRustcOptsForBuildRs) crate.extraRustcOptsForBuildRs
           ++ extraRustcOptsForBuildRs_
           ++ lintFlags
-          ++ (lib.optional (edition != null) "--edition ${edition}");
+          ++ (optional (edition != null) "--edition ${edition}");
         capLints = resolvedCapLints;
 
         configurePhase = configureCrate {
