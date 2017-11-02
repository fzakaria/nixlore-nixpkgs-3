From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/48] Add CARGO_PKG_VERSION_* variables
Date: Thu, 02 Nov 2017 20:08:19 +0000
Message-ID: <31150.patch.68b786733401@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/68b786733401b95f15a7647f5d1cee360119d4a3
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rust-utils.nix | 148 +++++++++++++------------
 1 file changed, 75 insertions(+), 73 deletions(-)

diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index ad60acfbd8cd..108382f18442 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -19,9 +19,9 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
             (lib.concatMapStringsSep " " (dep:
               let extern = lib.strings.replaceStrings ["-"] ["_"] dep.libName; in
               (if dep.crateType == "lib" then
-                 " --extern ${extern}=${dep.out}/rlibs/lib${extern}-${dep.metadata}.rlib"
+                 " --extern ${extern}=${dep.out}/lib${extern}-${dep.metadata}.rlib"
               else
-                 " --extern ${extern}=${dep.out}/rlibs/lib${extern}-${dep.metadata}${buildPlatform.extensions.sharedLibrary}")
+                 " --extern ${extern}=${dep.out}/lib${extern}-${dep.metadata}${buildPlatform.extensions.sharedLibrary}")
             ) dependencies);
           deps = makeDeps dependencies;
           buildDeps = makeDeps buildDependencies;
@@ -39,25 +39,26 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
         green="$(printf '\033[0;32m')" #set green
         boldgreen="$(printf '\033[0;1;32m')" #set bold, and set green.
       fi
-      runHook preBuild
-      mkdir -p target/{deps,lib,build,buildDeps}
+      mkdir -p target/deps
+      mkdir -p target/build
+      mkdir -p target/buildDeps
       chmod uga+w target -R
       for i in ${completeDepsDir}; do
-         ln -s -f $i/rlibs/*.rlib target/deps #*/
-         ln -s -f $i/rlibs/*.so $i/rlibs/*.dylib target/deps #*/
-         if [ -e "$i/rlibs/link" ]; then
-            cat $i/rlibs/link >> target/link
-            cat $i/rlibs/link >> target/link.final
+         ln -s -f $i/*.rlib target/deps #*/
+         ln -s -f $i/*.so $i/*.dylib target/deps #*/
+         if [ -e "$i/link" ]; then
+            cat $i/link >> target/link
+            cat $i/link >> target/link.final
          fi
          if [ -e $i/env ]; then
             source $i/env
          fi
       done
       for i in ${completeBuildDepsDir}; do
-         ln -s -f $i/rlibs/*.rlib target/buildDeps #*/
-         ln -s -f $i/rlibs/*.so $i/rlibs/*.dylib target/buildDeps #*/
-         if [ -e "$i/rlibs/link" ]; then
-            cat $i/rlibs/link >> target/link.build
+         ln -s -f $i/*.rlib target/buildDeps #*/
+         ln -s -f $i/*.so $i/*.dylib target/buildDeps #*/
+         if [ -e "$i/link" ]; then
+            cat $i/link >> target/link.build
          fi
          if [ -e $i/env ]; then
             source $i/env
@@ -85,6 +86,14 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
       export HOST="${buildPlatform.config}"
       export PROFILE=${if release then "release" else "debug"}
       export OUT_DIR=$(pwd)/target/build/${crateName}.out
+      export CARGO_PKG_VERSION_MAJOR=$(echo ${crateVersion} | sed -e "s/\([^\.]*\)\..*/\1/")
+      export CARGO_PKG_VERSION_MINOR=$(echo ${crateVersion} | sed -e "s/[^\.]*\.\([^\.]*\)\..*\..*/\1/")
+      export CARGO_PKG_VERSION_PATCH=$(echo ${crateVersion} | sed -e "s/[^\.]*\.[^\.]*\.\([^\.]*\)\..*\..*/\1/")
+      export CARGO_PKG_VERSION_PRE=$(echo ${crateVersion} | sed -e "s/[^-]*-\(.*\)/\1/")
+      if [ -n "$CARGO_PKG_VERSION_PRE" ]; then
+        unset CARGO_PKG_VERSION_PRE
+      fi
+
 
       BUILD=""
       if [[ ! -z "${build}" ]] ; then
@@ -94,7 +103,7 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
       fi
       if [[ ! -z "$BUILD" ]] ; then
          echo "$boldgreen""Building $BUILD (${libName})""$norm"
-         mkdir -p target/build/{${crateName},${crateName}.out}
+         mkdir -p target/build/${crateName}
          EXTRA_BUILD_FLAGS=""
          if [ -e target/link_ ]; then
            EXTRA_BUILD_FLAGS=$(cat target/link_)
@@ -102,15 +111,17 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
          if [ -e target/link.build ]; then
            EXTRA_BUILD_FLAGS="$EXTRA_BUILD_FLAGS $(cat target/link.build)"
          fi
-         ${lib.optionalString verbose ''
+         if ${toString verbose}; then
            echo $boldgreen""Running$norm rustc --crate-name build_script_build $BUILD --crate-type bin ${rustcOpts} ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link -L dependency=target/buildDeps ${buildDeps} --cap-lints allow $EXTRA_BUILD_FLAGS
-         ''}
+         fi
          rustc --crate-name build_script_build $BUILD --crate-type bin ${rustcOpts} \
            ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link \
            -L dependency=target/buildDeps ${buildDeps} --cap-lints allow $EXTRA_BUILD_FLAGS --color ${colors}
 
+         mkdir -p target/build/${crateName}.out
          export RUST_BACKTRACE=1
          BUILD_OUT_DIR="-L $OUT_DIR"
+         mkdir -p $OUT_DIR
          target/build/${crateName}/build_script_build > target/build/${crateName}.opt
          set +e
          EXTRA_BUILD=$(sed -n "s/^cargo:rustc-flags=\(.*\)/\1/p" target/build/${crateName}.opt | tr '\n' ' ')
@@ -141,11 +152,11 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
 
       if [ -e "${libPath}" ] ; then
 
-         ${lib.optionalString verbose ''
-           echo $boldgreen""Building ${libPath}$norm rustc --crate-name $CRATE_NAME ${libPath} --crate-type ${crateType} ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/lib --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES
-         ''}
+         if ${toString verbose}; then
+           echo $boldgreen""Building ${libPath}$norm rustc --crate-name $CRATE_NAME ${libPath} --crate-type ${crateType} ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/deps --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES
+         fi
          rustc --crate-name $CRATE_NAME ${libPath} --crate-type ${crateType} \
-           ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/lib \
+           ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/deps \
            --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow \
            $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES --color ${colors}
 
@@ -157,11 +168,11 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
 
          echo "$boldgreen""Building src/lib.rs (${libName})""$norm"
 
-         ${lib.optionalString verbose ''
-           echo $boldgreen""Running$norm rustc --crate-name $CRATE_NAME src/lib.rs --crate-type ${crateType} ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/lib --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES
-         ''}
+         if ${toString verbose}; then
+           echo $boldgreen""Running$norm rustc --crate-name $CRATE_NAME src/lib.rs --crate-type ${crateType} ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/deps --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES
+         fi
          rustc --crate-name $CRATE_NAME src/lib.rs --crate-type ${crateType} \
-           ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/lib \
+           ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/deps \
            --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow \
            $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES --color ${colors}
 
@@ -173,11 +184,11 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
       elif [ -e src/${libName}.rs ] ; then
 
          echo "$boldgreen""Building src/${libName}.rs""$norm"
-         ${lib.optionalString verbose ''
-           echo $boldgreen""Running$norm rustc --crate-name $CRATE_NAME src/${libName}.rs --crate-type ${crateType} ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/lib --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES
-         ''}
+         if ${toString verbose}; then
+           echo $boldgreen""Running$norm rustc --crate-name $CRATE_NAME src/${libName}.rs --crate-type ${crateType} ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/deps --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES
+         fi
          rustc --crate-name $CRATE_NAME src/${libName}.rs --crate-type ${crateType} \
-           ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/lib \
+           ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/deps \
            --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow \
            $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES --color ${colors}
 
@@ -192,7 +203,7 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
          if [ ! -z "$i" ]; then
            for lib in $i; do
              echo "-L $lib" >> target/link
-             L=$(echo $lib | sed -e "s#$(pwd)/target/build#$out/rlibs#")
+             L=$(echo $lib | sed -e "s#$(pwd)/target/build#$out#")
              echo "-L $L" >> target/link.final
            done
          fi
@@ -220,9 +231,9 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
       echo "${crateBin}" | sed -n 1'p' | tr ',' '\n' | while read BIN; do
          if [ ! -z "$BIN" ]; then
            echo "$boldgreen""Building $BIN$norm"
-           ${lib.optionalString verbose ''
+           if ${toString verbose}; then
              echo "$boldgreen""Running$norm rustc --crate-name $BIN --crate-type bin ${rustcOpts} ${crateFeatures} --out-dir target/bin --emit=dep-info,link -L dependency=target/deps $LINK ${deps}$EXTRA_LIB --cap-lints allow $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES"
-           ''}
+           fi
            rustc --crate-name $BIN --crate-type bin ${rustcOpts} ${crateFeatures} \
              --out-dir target/bin --emit=dep-info,link -L dependency=target/deps \
              $LINK ${deps}$EXTRA_LIB --cap-lints allow \
@@ -231,9 +242,9 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
       done
       if [[ (-z "${crateBin}") && (-e src/main.rs) ]]; then
          echo "$boldgreen""Building src/main.rs (${crateName})$norm"
-         ${lib.optionalString verbose ''
+         if ${toString verbose}; then
            echo "$boldgreen""Running$norm rustc --crate-name $CRATE_NAME src/main.rs --crate-type bin ${rustcOpts} ${crateFeatures} --out-dir target/bin --emit=dep-info,link -L dependency=target/deps $LINK ${deps}$EXTRA_LIB --cap-lints allow $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES"
-         ''}
+         fi
          rustc --crate-name $CRATE_NAME src/main.rs --crate-type bin ${rustcOpts} \
            ${crateFeatures} --out-dir target/bin --emit=dep-info,link \
            -L dependency=target/deps $LINK ${deps}$EXTRA_LIB --cap-lints allow \
@@ -241,39 +252,29 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
       fi
       # Remove object files to avoid "wrong ELF type"
       find target -type f -name "*.o" -print0 | xargs -0 rm -f
-
-      runHook postBuild
     '' + finalBins;
 
     installCrate = crateName: ''
-      runHook preInstall
       mkdir -p $out
-      mkdir $out/rlibs
       if [ -s target/env ]; then
         cp target/env $out/env
       fi
       if [ -s target/link.final ]; then
-        cp target/link.final $out/rlibs/link
-      fi
-      if [ "$(ls -A target/lib)" ]; then
-      cp target/lib/* $out/rlibs # */
+        cp target/link.final $out/link
       fi
+      cp target/deps/* $out # */
       if [ "$(ls -A target/build)" ]; then # */
-	cp -r target/build/* $out/rlibs # */
+        cp -r target/build/* $out # */
       fi
       if [ "$(ls -A target/bin)" ]; then # */
         mkdir -p $out/bin
         cp -P target/bin/* $out/bin # */
       fi
-      runHook postInstall
     '';
 
 in
 
-crate_: lib.makeOverridable ({ rust, release, verbose, crateOverrides }:
-
-let crate = crate_ // (lib.attrByPath [ crate_.crateName ] (attr: {}) crateOverrides crate_); in
-stdenv.mkDerivation rec {
+crate: lib.makeOverridable ({ rust, release, verbose }: stdenv.mkDerivation rec {
 
     inherit (crate) crateName;
 
@@ -282,53 +283,59 @@ stdenv.mkDerivation rec {
       else
         pkgs.fetchCrate { inherit (crate) crateName version sha256; };
     name = "rust_${crate.crateName}-${crate.version}";
-    buildInputs = [ rust pkgs.ncurses ] ++ (crate.buildInputs or []);
+    buildInputs = [ rust pkgs.ncurses ] ++ (lib.attrByPath ["buildInputs"] [] crate);
     dependencies =
       builtins.map
         (dep: dep.override { rust = rust; release = release; verbose = verbose; })
-        (crate.dependencies or []);
+        (lib.attrByPath ["dependencies"] [] crate);
 
     buildDependencies =
       builtins.map
         (dep: dep.override { rust = rust; release = release; verbose = verbose; })
-        (crate.buildDependencies or []);
+        (lib.attrByPath ["buildDependencies"] [] crate);
 
-    completeDeps = lib.lists.unique (dependencies ++ lib.lists.concatMap (dep: dep.completeDeps) dependencies);
-    completeBuildDeps = lib.lists.unique (buildDependencies ++ lib.lists.concatMap (dep: dep.completeBuildDeps) buildDependencies);
+    completeDeps = builtins.foldl' (comp: dep: if lib.lists.any (x: x == comp) dep.completeDeps then comp ++ dep.complete else comp) dependencies dependencies;
+    completeBuildDeps = builtins.foldl' (comp: dep: if lib.lists.any (x: x == comp) dep.completeBuildDeps then comp ++ dep.complete else comp) buildDependencies buildDependencies;
 
-    crateFeatures = lib.concatMapStringsSep " " (f: "--cfg feature=\\\"${f}\\\"") (crate.features or []);
+    crateFeatures = if crate ? features then
+       lib.concatMapStringsSep " " (f: "--cfg feature=\\\"${f}\\\"") crate.features
+    else "";
 
-    libName = crate.libName or crate.crateName;
-    libPath = crate.libPath or "";
+    libName = if crate ? libName then crate.libName else crate.crateName;
+    libPath = if crate ? libPath then crate.libPath else "";
 
     metadata = builtins.substring 0 10 (builtins.hashString "sha256" (crateName + "-" + crateVersion));
 
-    crateBin =
+    crateBin = if crate ? crateBin then
        builtins.foldl' (bins: bin:
           let name =
-              lib.strings.replaceStrings ["-"] ["_"] (bin.name or crateName);
-              path = bin.path or "src/main.rs";
+              lib.strings.replaceStrings ["-"] ["_"]
+                 (if bin ? name then bin.name else crateName);
+              path = if bin ? path then bin.path else "src/main.rs";
           in
           bins + (if bin == "" then "" else ",") + "${name} ${path}"
 
-       ) "" (crate.crateBin or []);
+       ) "" crate.crateBin
+    else "";
 
-    finalBins =
+    finalBins = if crate ? crateBin then
        builtins.foldl' (bins: bin:
-          let name = lib.strings.replaceStrings ["-"] ["_"] (bin.name or crateName);
-              new_name = bin.name or crateName;
+          let name = lib.strings.replaceStrings ["-"] ["_"]
+                      (if bin ? name then bin.name else crateName);
+              new_name = if bin ? name then bin.name else crateName;
           in
           if name == new_name then bins else
           (bins + "mv target/bin/${name} target/bin/${new_name};")
 
-       ) "" (crate.crateBin or []);
+       ) "" crate.crateBin
+    else "";
 
-    build = crate.build or "";
+    build = if crate ? build then crate.build else "";
     crateVersion = crate.version;
     crateType =
-      if crate ? procMacro then "proc-macro" else
-      if crate ? plugin then "dylib" else "lib";
-    colors = crate.colors or "always";
+      if lib.attrByPath ["procMacro"] false crate then "proc-macro" else
+      if lib.attrByPath ["plugin"] false crate then "dylib" else "lib";
+    colors = lib.attrByPath [ "colors" ] "always" crate;
     buildPhase = buildCrate {
       inherit crateName dependencies buildDependencies completeDeps completeBuildDeps
               crateFeatures libName build release libPath crateType crateVersion
@@ -336,9 +343,4 @@ stdenv.mkDerivation rec {
     };
     installPhase = installCrate crateName;
 
-}) {
-  rust = pkgs.rustc;
-  release = true;
-  verbose = true;
-  crateOverrides = import ./defaultCrateOverrides.nix { pkgs = pkgs; };
-}
+}) { rust = pkgs.rustc; release = true; verbose = true; }
