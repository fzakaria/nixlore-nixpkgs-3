From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] BuildRustCrate: Fixing compilation issue for dylib (and possibly other crate types) on Darwin
Date: Fri, 29 Nov 2019 18:32:47 +0000
Message-ID: <74664.patch.145f11567dfb@nixpkgs.nixlore.dev>
In-Reply-To: <74664@nixpkgs.nixlore.dev>
References: <74664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74664/commits/145f11567dfbf930457314f7e7149ddda31609ee
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-crate/build-crate.nix            |  9 +++++----
 .../rust/build-rust-crate/configure-crate.nix        |  3 ++-
 pkgs/build-support/rust/build-rust-crate/default.nix |  8 ++++++--
 .../rust/build-rust-crate/install-crate.nix          | 12 ++++++------
 4 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index db187d2ac14a..484f867da74c 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -7,7 +7,8 @@
 
   let
 
-    deps = makeDeps dependencies crateRenames;
+    deps = makeDeps false dependencies crateRenames;
+    linkedDeps = makeDeps true dependencies crateRenames;
     rustcOpts =
       lib.lists.foldl' (opts: opt: opts + " " + opt)
         (if release then "-C opt-level=3" else "-C debuginfo=2")
@@ -35,10 +36,10 @@
        noisily rustc --crate-name $CRATE_NAME $lib_src \
          ${lib.strings.concatStrings (map (x: " --crate-type ${x}") crateType)}  \
          ${rustcOpts} ${rustcMeta} ${crateFeatures} --out-dir target/lib \
-         --emit=dep-info,link -L dependency=target/deps ${deps} --cap-lints allow \
+         --emit=dep-info,metadata,link -L dependency=target/deps ${if lib.lists.any (x: x == "proc-macro" || x == "dylib") crateType then linkedDeps else deps} --cap-lints allow \
          $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES --color ${colors}
 
-       EXTRA_LIB=" --extern $CRATE_NAME=target/lib/lib$CRATE_NAME-${metadata}.rlib"
+       EXTRA_LIB=" --extern $CRATE_NAME=target/lib/lib$CRATE_NAME-${metadata}.${if lib.lists.any (x: x == "proc-macro" || x == "dylib") crateType then "rlib" else "rmeta"}"
        if [ -e target/deps/lib$CRATE_NAME-${metadata}${stdenv.hostPlatform.extensions.sharedLibrary} ]; then
           EXTRA_LIB="$EXTRA_LIB --extern $CRATE_NAME=target/lib/lib$CRATE_NAME-${metadata}${stdenv.hostPlatform.extensions.sharedLibrary}"
        fi
@@ -54,7 +55,7 @@
       echo_build_heading $@
       noisily rustc --crate-name $crate_name_ $main_file --crate-type bin ${rustcOpts}\
         ${crateFeatures} --out-dir target/bin --emit=dep-info,link -L dependency=target/deps \
-        $LINK ${deps}$EXTRA_LIB --cap-lints allow \
+        $LINK ${linkedDeps}$EXTRA_LIB --cap-lints allow \
         $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES --color ${colors} \
         ${if stdenv.hostPlatform != stdenv.buildPlatform then "--target ${rust.toRustTarget stdenv.hostPlatform} -C linker=${stdenv.hostPlatform.config}-gcc" else ""}
       if [ "$crate_name_" != "$crate_name" ]; then
diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index 2c7226b09622..29b1b1a1be0b 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -25,7 +25,7 @@ let version_ = lib.splitString "-" crateVersion;
     rustcOpts = lib.lists.foldl' (opts: opt: opts + " " + opt)
         (if release then "-C opt-level=3" else "-C debuginfo=2")
         (["-C codegen-units=$NIX_BUILD_CORES"] ++ extraRustcOpts);
-    buildDeps = makeDeps buildDependencies crateRenames;
+    buildDeps = makeDeps true buildDependencies crateRenames;
     authors = lib.concatStringsSep ":" crateAuthors;
     optLevel = if release then 3 else 0;
     completeDepsDir = lib.concatStringsSep " " completeDeps;
@@ -40,6 +40,7 @@ in ''
     # $2 is the target path
     i=$1
     ln -s -f $i/lib/*.rlib $2 #*/
+    ln -s -f $i/lib/*.rmeta $2 #*/
     ln -s -f $i/lib/*.so $i/lib/*.dylib $2 #*/
     if [ -e "$i/lib/link" ]; then
         cat $i/lib/link >> target/link
diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index edff3941636c..6ff6d86e0129 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -13,7 +13,7 @@ let
       then "macos"
       else stdenv.hostPlatform.parsed.kernel.name;
 
-    makeDeps = dependencies: crateRenames:
+    makeDeps = linked: dependencies: crateRenames:
       (lib.concatMapStringsSep " " (dep:
         let
           extern = lib.strings.replaceStrings ["-"] ["_"] dep.libName;
@@ -22,7 +22,10 @@ let
           else
             extern;
         in (if lib.lists.any (x: x == "lib") dep.crateType then
-           " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}.rlib"
+           if linked then
+              " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}.rlib"
+	   else
+	      " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}.rmeta"
          else
            " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}${stdenv.hostPlatform.extensions.sharedLibrary}")
       ) dependencies);
@@ -94,6 +97,7 @@ stdenv.mkDerivation (rec {
     name = "rust_${crate.crateName}-${crate.version}";
     depsBuildBuild = [ rust stdenv.cc ];
     buildInputs = (crate.buildInputs or []) ++ buildInputs_;
+    dontStrip = stdenv.hostPlatform.isDarwin;
     dependencies =
       builtins.map
         (dep: lib.getLib (dep.override { rust = rust; release = release; verbose = verbose; crateOverrides = crateOverrides; }))
diff --git a/pkgs/build-support/rust/build-rust-crate/install-crate.nix b/pkgs/build-support/rust/build-rust-crate/install-crate.nix
index 934c3a031764..4d347df8e26e 100644
--- a/pkgs/build-support/rust/build-rust-crate/install-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/install-crate.nix
@@ -5,27 +5,27 @@ crateName: metadata:
   mkdir $out
   if [[ -s target/env ]]; then
     mkdir -p $lib
-    cp target/env $lib/env
+    cp -r target/env $lib/env
   fi
   if [[ -s target/link.final ]]; then
     mkdir -p $lib/lib
-    cp target/link.final $lib/lib/link
+    cp -r target/link.final $lib/lib/link
   fi
-  if [[ "$(ls -A target/lib)" ]]; then
+  if [ "$(ls -A target/lib)" ]; then
     mkdir -p $lib/lib
-    cp target/lib/* $lib/lib #*/
+    cp -r target/lib/* $lib/lib #*/
     for library in $lib/lib/*.so $lib/lib/*.dylib; do #*/
       ln -s $library $(echo $library | sed -e "s/-${metadata}//")
     done
   fi
-  if [[ "$(ls -A target/build)" ]]; then # */
+  if [ "$(ls -A target/build)" ]; then # */
     mkdir -p $lib/lib
     cp -r target/build/* $lib/lib # */
   fi
   if [[ -d target/bin ]]; then
     if [[ "$(ls -A target/bin)" ]]; then
       mkdir -p $out/bin
-      cp -P target/bin/* $out/bin # */
+      cp -rP target/bin/* $out/bin # */
     fi
   fi
   runHook postInstall
