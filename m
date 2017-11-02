From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/48] Handling build dependencies for the latest generate-nix-pkg
Date: Thu, 02 Nov 2017 20:07:55 +0000
Message-ID: <31150.patch.4b5aa822e185@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/4b5aa822e185fab3aa4d9d92f7d49850eafe8392
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/rust-utils.nix | 54 +++++++++++++++++++-------
 1 file changed, 40 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index 62ed6582f20a..50c145b9986c 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -5,20 +5,24 @@
 
 { lib, buildPlatform, stdenv, pkgs }:
 
-let buildCrate = { crateName, crateVersion, dependencies, complete,
+let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
+                   completeDeps, completeBuildDeps,
                    crateFeatures, libName, build, release, libPath,
                    crateType, metadata, crateBin, finalBins, verboseBuild }:
 
       let depsDir = lib.concatStringsSep " " dependencies;
-          completeDepsDir = lib.concatStringsSep " " complete;
-          deps =
-            lib.concatMapStringsSep " " (dep:
+          completeDepsDir = lib.concatStringsSep " " completeDeps;
+          completeBuildDepsDir = lib.concatStringsSep " " completeBuildDeps;
+          makeDeps = dependencies:
+            (lib.concatMapStringsSep " " (dep:
               let extern = lib.strings.replaceStrings ["-"] ["_"] dep.libName; in
               (if dep.crateType == "lib" then
                  " --extern ${extern}=${dep.out}/lib${extern}-${dep.metadata}.rlib"
               else
                  " --extern ${extern}=${dep.out}/lib${extern}-${dep.metadata}.so")
-            ) dependencies;
+            ) dependencies);
+          deps = makeDeps dependencies;
+          buildDeps = makeDeps buildDependencies;
           optLevel = if release then 3 else 0;
           rustcOpts = (if release then "-C opt-level=3" else "-C debuginfo=2");
           rustcMeta = "-C metadata=${metadata} -C extra-filename=-${metadata}";
@@ -29,6 +33,7 @@ let buildCrate = { crateName, crateVersion, dependencies, complete,
       boldgreen="$(printf '\033[0;1;32m')" #set bold, and set red.
       mkdir -p target/deps
       mkdir -p target/build
+      mkdir -p target/buildDeps
       chmod uga+w target -R
       for i in ${completeDepsDir}; do
          ln -s -f $i/*.rlib target/deps #*/
@@ -41,6 +46,16 @@ let buildCrate = { crateName, crateVersion, dependencies, complete,
             source $i/env
          fi
       done
+      for i in ${completeBuildDepsDir}; do
+         ln -s -f $i/*.rlib target/buildDeps #*/
+         ln -s -f $i/*.so target/buildDeps #*/
+         if [ -e "$i/link" ]; then
+            cat $i/link >> target/link.build
+         fi
+         if [ -e $i/env ]; then
+            source $i/env
+         fi
+      done
       if [ -e target/link ]; then
         sort -u target/link > target/link.sorted
         mv target/link.sorted target/link
@@ -73,15 +88,20 @@ let buildCrate = { crateName, crateVersion, dependencies, complete,
       if [[ ! -z "$BUILD" ]] ; then
          echo "$boldgreen""Building $BUILD (${libName})""$norm"
          mkdir -p target/build/${crateName}
+         EXTRA_BUILD_FLAGS=""
          if [ -e target/link_ ]; then
-           rustc --crate-name build_script_build $BUILD --crate-type bin ${rustcOpts} \
-             ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link \
-             -L dependency=target/deps ${deps} --cap-lints allow $(cat target/link_)
-         else
-           rustc --crate-name build_script_build $BUILD --crate-type bin ${rustcOpts} \
-             ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link \
-             -L dependency=target/deps ${deps} --cap-lints allow
+           EXTRA_BUILD_FLAGS=$(cat target/link_)
+         fi
+         if [ -e target/link.build ]; then
+           EXTRA_BUILD_FLAGS="$EXTRA_BUILD_FLAGS $(cat target/link.build)"
          fi
+         if ${verboseBuild}; then
+           echo $boldgreen""Running$norm rustc --crate-name build_script_build $BUILD --crate-type bin ${rustcOpts} ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link -L dependency=target/buildDeps ${buildDeps} --cap-lints allow $EXTRA_BUILD_FLAGS
+         fi
+         rustc --crate-name build_script_build $BUILD --crate-type bin ${rustcOpts} \
+           ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link \
+           -L dependency=target/buildDeps ${buildDeps} --cap-lints allow $EXTRA_BUILD_FLAGS
+
          mkdir -p target/build/${crateName}.out
          export RUST_BACKTRACE=1
          BUILD_OUT_DIR="-L $OUT_DIR"
@@ -245,8 +265,10 @@ crate: rust: stdenv.mkDerivation rec {
     name = "rust_${crate.crateName}-${crate.version}";
     buildInputs = [ rust pkgs.ncurses ] ++ (lib.attrByPath ["buildInputs"] [] crate);
     dependencies = builtins.map (dep: dep rust) (lib.attrByPath ["dependencies"] [] crate);
+    buildDependencies = builtins.map (dep: dep rust) (lib.attrByPath ["buildDependencies"] [] crate);
 
-    complete = builtins.foldl' (comp: dep: if lib.lists.any (x: x == comp) dep.complete then comp ++ dep.complete else comp) dependencies dependencies;
+    completeDeps = builtins.foldl' (comp: dep: if lib.lists.any (x: x == comp) dep.completeDeps then comp ++ dep.complete else comp) dependencies dependencies;
+    completeBuildDeps = builtins.foldl' (comp: dep: if lib.lists.any (x: x == comp) dep.completeBuildDeps then comp ++ dep.complete else comp) buildDependencies buildDependencies;
 
     crateFeatures = if crate ? features then
        lib.concatMapStringsSep " " (f: "--cfg feature=\\\"${f}\\\"") crate.features
@@ -287,6 +309,10 @@ crate: rust: stdenv.mkDerivation rec {
       if lib.attrByPath ["procMacro"] false crate then "proc-macro" else
       if lib.attrByPath ["plugin"] false crate then "dylib" else "lib";
     verboseBuild = if lib.attrByPath [ "verbose" ] false crate then "true" else "false";
-    buildPhase = buildCrate { inherit crateName dependencies complete crateFeatures libName build release libPath crateType crateVersion metadata crateBin finalBins verboseBuild; };
+    buildPhase = buildCrate {
+      inherit crateName dependencies buildDependencies completeDeps completeBuildDeps
+              crateFeatures libName build release libPath crateType crateVersion
+              metadata crateBin finalBins verboseBuild;
+    };
     installPhase = installCrate crateName;
 }
