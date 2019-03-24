From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Overridable stdenv, and propagatedBuildInputs, both necessary to build crate nettle-sys.
Date: Sun, 24 Mar 2019 18:27:40 +0000
Message-ID: <58212.patch.9c9808095a7c@nixpkgs.nixlore.dev>
In-Reply-To: <58212@nixpkgs.nixlore.dev>
References: <58212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58212/commits/9c9808095a7c6e5e7b7c18c0a78cf62a2e0547ee
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-crate/build-crate.nix     |  4 +-
 .../rust/build-rust-crate/configure-crate.nix |  4 +-
 .../rust/build-rust-crate/default.nix         | 42 +++++++++++--------
 .../rust/default-crate-overrides.nix          | 11 ++++-
 4 files changed, 39 insertions(+), 22 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 0978f7e1756f..53e869742181 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, echo_build_heading, noisily, makeDeps }:
-{ crateName,
+{ lib, echo_build_heading, noisily, makeDeps }:
+{ crateName, stdenv,
   dependencies,
   crateFeatures, libName, release, libPath,
   crateType, metadata, crateBin, hasCrateBin,
diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index b184d363d554..9b4758143e93 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, echo_build_heading, noisily, makeDeps }:
+{ lib, echo_build_heading, noisily, makeDeps }:
 { build
 , buildDependencies
 , colors
@@ -14,6 +14,7 @@
 , libName
 , libPath
 , release
+, stdenv
 , target_os
 , verbose
 , workspace_member }:
@@ -104,6 +105,7 @@ in ''
   elif [[ -e "build.rs" ]]; then
      BUILD="build.rs"
   fi
+
   if [[ ! -z "$BUILD" ]] ; then
      echo_build_heading "$BUILD" ${libName}
      mkdir -p target/build/${crateName}
diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 81e8a7ca0afa..9baa0bd25c70 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -6,6 +6,13 @@
 
 { lib, stdenv, defaultCrateOverrides, fetchCrate, rustc }:
 
+crate_: lib.makeOverridable ({ rust, stdenv, release, verbose, features, buildInputs,
+  propagatedBuildInputs, crateOverrides,
+  dependencies, buildDependencies,
+  extraRustcOpts,
+  preUnpack, postUnpack, prePatch, patches, postPatch,
+  preConfigure, postConfigure, preBuild, postBuild, preInstall, postInstall }:
+
 let
     # This doesn't appear to be officially documented anywhere yet.
     # See https://github.com/rust-lang-nursery/rust-forge/issues/101.
@@ -53,28 +60,21 @@ let
       }
     '';
 
-    configureCrate = import ./configure-crate.nix { inherit lib stdenv echo_build_heading noisily makeDeps; };
-    buildCrate = import ./build-crate.nix { inherit lib stdenv echo_build_heading noisily makeDeps; };
+    configureCrate = import ./configure-crate.nix { inherit lib echo_build_heading noisily makeDeps; };
+    buildCrate = import ./build-crate.nix { inherit lib echo_build_heading noisily makeDeps; };
     installCrate = import ./install-crate.nix;
 
-    in
-
-crate_: lib.makeOverridable ({ rust, release, verbose, features, buildInputs, crateOverrides,
-  dependencies, buildDependencies,
-  extraRustcOpts,
-  preUnpack, postUnpack, prePatch, patches, postPatch,
-  preConfigure, postConfigure, preBuild, postBuild, preInstall, postInstall }:
-
-let crate = crate_ // (lib.attrByPath [ crate_.crateName ] (attr: {}) crateOverrides crate_);
+ crate = crate_ // (lib.attrByPath [ crate_.crateName ] (attr: {}) crateOverrides crate_);
     dependencies_ = dependencies;
     buildDependencies_ = buildDependencies;
     processedAttrs = [
-      "src" "buildInputs" "crateBin" "crateLib" "libName" "libPath"
-      "buildDependencies" "dependencies" "features"
+      "src" "buildInputs" "propagatedBuildInputs" "crateBin" "crateLib"
+      "libName" "libPath" "buildDependencies" "dependencies" "features"
       "crateName" "version" "build" "authors" "colors" "edition"
     ];
     extraDerivationAttrs = lib.filterAttrs (n: v: ! lib.elem n processedAttrs) crate;
     buildInputs_ = buildInputs;
+    propagatedBuildInputs_ = propagatedBuildInputs;
     extraRustcOpts_ = extraRustcOpts;
 in
 stdenv.mkDerivation (rec {
@@ -89,14 +89,20 @@ stdenv.mkDerivation (rec {
     name = "rust_${crate.crateName}-${crate.version}";
     depsBuildBuild = [ rust stdenv.cc ];
     buildInputs = (crate.buildInputs or []) ++ buildInputs_;
+    propagatedBuildInputs =
+      lib.lists.foldr
+        (dep: inputs: inputs ++ dep.propagatedBuildInputs)
+        ((crate.propagatedBuildInputs or []) ++ propagatedBuildInputs_)
+        dependencies_;
+
     dependencies =
       builtins.map
-        (dep: dep.override { rust = rust; release = release; verbose = verbose; crateOverrides = crateOverrides; })
+        (dep: dep.override { rust = rust; release = release; verbose = verbose; crateOverrides = crateOverrides; stdenv = stdenv; })
         dependencies_;
 
     buildDependencies =
       builtins.map
-        (dep: dep.override { rust = rust; release = release; verbose = verbose; crateOverrides = crateOverrides; })
+        (dep: dep.override { rust = rust; release = release; verbose = verbose; crateOverrides = crateOverrides; stdenv = stdenv; })
         buildDependencies_;
 
     completeDeps = lib.lists.unique (dependencies ++ lib.lists.concatMap (dep: dep.completeDeps) dependencies);
@@ -143,11 +149,11 @@ stdenv.mkDerivation (rec {
     configurePhase = configureCrate {
       inherit crateName buildDependencies completeDeps completeBuildDeps crateDescription
               crateFeatures libName build workspace_member release libPath crateVersion
-              extraLinkFlags extraRustcOpts
+              extraLinkFlags extraRustcOpts stdenv
               crateAuthors verbose colors target_os;
     };
     buildPhase = buildCrate {
-      inherit crateName dependencies
+      inherit crateName dependencies stdenv
               crateFeatures libName release libPath crateType
               metadata crateBin hasCrateBin verbose colors
               extraRustcOpts;
@@ -157,11 +163,13 @@ stdenv.mkDerivation (rec {
 } // extraDerivationAttrs
 )) {
   rust = rustc;
+  stdenv = stdenv;
   release = crate_.release or true;
   verbose = crate_.verbose or true;
   extraRustcOpts = [];
   features = [];
   buildInputs = [];
+  propagatedBuildInputs = [];
   crateOverrides = defaultCrateOverrides;
   preUnpack = crate_.preUnpack or "";
   postUnpack = crate_.postUnpack or "";
diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 46b70ce6bace..0d3808529766 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -1,6 +1,6 @@
-{ stdenv, pkgconfig, curl, darwin, libiconv, libgit2, libssh2,
+{ stdenv, clangStdenv, pkgconfig, curl, darwin, libiconv, libgit2, libssh2,
   openssl, sqlite, zlib, dbus, dbus-glib, gdk_pixbuf, cairo, python3,
-  libsodium, postgresql, gmp, foundationdb, ... }:
+  libsodium, postgresql, gmp, foundationdb, nettle, llvmPackages, ... }:
 
 let
   inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
@@ -81,6 +81,13 @@ in
     buildInputs = [ pkgconfig dbus ];
   };
 
+  nettle-sys = attrs: {
+    buildInputs = [ pkgconfig nettle ];
+    propagatedBuildInputs = [ gmp ];
+    stdenv = clangStdenv;
+    LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
+  };
+
   openssl = attrs: {
     buildInputs = [ openssl ];
   };
