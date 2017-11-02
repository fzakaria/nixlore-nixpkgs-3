From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/48] Carnix 0.4.9
Date: Thu, 02 Nov 2017 20:08:24 +0000
Message-ID: <31150.patch.c82be14741cc@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/c82be14741cc23907595ea3f843a8208871daa42
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md       |  2 +-
 pkgs/build-support/rust/carnix.nix     | 16 +++++-----------
 pkgs/build-support/rust/rust-utils.nix |  4 ++--
 pkgs/top-level/all-packages.nix        |  2 +-
 4 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index 3f9e79829b8d..b75303a1bbd9 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -74,7 +74,7 @@ an example for a minimal `hello` crate:
     $ cargo build
      Compiling hello v0.1.0 (file:///tmp/hello)
       Finished dev [unoptimized + debuginfo] target(s) in 0.20 secs
-    $ carnix -o hello.nix --src ./. Cargo.lock
+    $ carnix -o hello.nix --src ./. Cargo.lock --standalone
     $ nix-build hello.nix
 
 Now, the file produced by the call to `carnix`, called `hello.nix`, looks like:
diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
index 5ace06bb398f..80480e25ce6f 100644
--- a/pkgs/build-support/rust/carnix.nix
+++ b/pkgs/build-support/rust/carnix.nix
@@ -1,10 +1,4 @@
-# This file contains the nix expression necessary to compile carnix, a
-# tool to generate nix expression from Rust Cargo.lock files.
-#
-# Starts with functions that output crates, and then calls them with
-# the proper dependencies computed from the carnix's own Cargo.lock.
-{ pkgs, ... }:
-with pkgs;
+{ buildPlatform, buildRustCrate, ... }:
 let aho_corasick_0_6_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "aho-corasick";
       version = "0.6.3";
@@ -50,10 +44,10 @@ let aho_corasick_0_6_3_ = { dependencies?[], buildDependencies?[], features?[] }
       sha256 = "18h073l5jd88rx4qdr95fjddr9rk79pb1aqnshzdnw16cfmb9rws";
       inherit dependencies buildDependencies features;
     };
-    carnix_0_4_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
+    carnix_0_4_9_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
       crateName = "carnix";
-      version = "0.4.8";
-      sha256 = "0n56wbbivmz0r0nyvpsnnqksmlpqc7f7m8jidj1pywm026jhh5yg";
+      version = "0.4.9";
+      sha256 = "18h073l5jd88rx4qdr95fjddr9rk79pb1aqnshzdnw16cfmb9rws";
       inherit dependencies buildDependencies features;
     };
     cc_1_0_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
@@ -398,7 +392,7 @@ rec {
   bitflags_0_9_1 = bitflags_0_9_1_ {
     features = [ "example_generated" ];
   };
-  carnix_0_4_8 = carnix_0_4_8_ {
+  carnix_0_4_9 = carnix_0_4_9_ {
     dependencies = [ clap_2_27_1 env_logger_0_4_3 error_chain_0_11_0 log_0_3_8 nom_3_2_1 regex_0_2_2 rusqlite_0_12_0 serde_1_0_19 serde_derive_1_0_19 serde_json_1_0_5 tempdir_0_3_5 toml_0_4_5 ];
   };
   cc_1_0_3 = cc_1_0_3_ {
diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index 73f026fd68fa..5baf0e0ff90b 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -118,7 +118,7 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
           ${crateFeatures} --out-dir target/bin --emit=dep-info,link -L dependency=target/deps \
           $LINK ${deps}$EXTRA_LIB --cap-lints allow \
           $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES --color ${colors}
-        if [ "$crate_name_" -ne "$crate_name"]; then
+        if [ "$crate_name_" -ne "$crate_name" ]; then
           mv target/bin/$crate_name_ target/bin/$crate_name
         fi
       }
@@ -195,7 +195,7 @@ let buildCrate = { crateName, crateVersion, buildDependencies, dependencies,
          EXTRA_FEATURES=$(sed -n "s/^cargo:rustc-cfg=\(.*\)/--cfg \1/p" target/build/${crateName}.opt | tr '\n' ' ')
          EXTRA_LINK=$(sed -n "s/^cargo:rustc-link-lib=\(.*\)/\1/p" target/build/${crateName}.opt | tr '\n' ' ')
          EXTRA_LINK_SEARCH=$(sed -n "s/^cargo:rustc-link-search=\(.*\)/\1/p" target/build/${crateName}.opt | tr '\n' ' ')
-         CRATENAME=$(echo ${crateName} | sed -e "s/\(.*\)-sys$/\1/" | tr '[:lower:]' '[:upper:]')
+         CRATENAME=$(echo ${crateName} | sed -e "s/\(.*\)-sys$/\U\1/")
          grep -P "^cargo:(?!(rustc-|warning=|rerun-if-changed=|rerun-if-env-changed))" target/build/${crateName}.opt \
            | sed -e "s/cargo:\([^=]*\)=\(.*\)/export DEP_$(echo $CRATENAME)_\U\1\E=\2/" > target/env
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 230abd6d4555..a13a8f74142a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6219,7 +6219,7 @@ with pkgs;
 
   buildRustCrate = callPackage ../build-support/rust/rust-utils.nix { };
 
-  carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix_0_4_8;
+  carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix_0_4_9;
 
   defaultCrateOverrides = callPackage ../build-support/rust/defaultCrateOverrides.nix { };
 
