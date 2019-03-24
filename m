From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Setting stdenv in crateOverrides
Date: Sun, 24 Mar 2019 18:27:42 +0000
Message-ID: <58212.patch.1377b3b686dc@nixpkgs.nixlore.dev>
In-Reply-To: <58212@nixpkgs.nixlore.dev>
References: <58212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58212/commits/1377b3b686dc97053c658fc438f63a0a9ec54fd0
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-crate/default.nix          | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 9baa0bd25c70..29bba9e9ec95 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -63,8 +63,8 @@ let
     configureCrate = import ./configure-crate.nix { inherit lib echo_build_heading noisily makeDeps; };
     buildCrate = import ./build-crate.nix { inherit lib echo_build_heading noisily makeDeps; };
     installCrate = import ./install-crate.nix;
-
- crate = crate_ // (lib.attrByPath [ crate_.crateName ] (attr: {}) crateOverrides crate_);
+    crate = crate_ // (lib.attrByPath [ crate_.crateName ] (attr: {}) crateOverrides crate_);
+    stdenv_ = crate.stdenv or stdenv;
     dependencies_ = dependencies;
     buildDependencies_ = buildDependencies;
     processedAttrs = [
@@ -77,7 +77,7 @@ let
     propagatedBuildInputs_ = propagatedBuildInputs;
     extraRustcOpts_ = extraRustcOpts;
 in
-stdenv.mkDerivation (rec {
+stdenv_.mkDerivation (rec {
 
     inherit (crate) crateName;
     inherit preUnpack postUnpack prePatch patches postPatch preConfigure postConfigure preBuild postBuild preInstall postInstall;
@@ -87,7 +87,7 @@ stdenv.mkDerivation (rec {
       else
         fetchCrate { inherit (crate) crateName version sha256; };
     name = "rust_${crate.crateName}-${crate.version}";
-    depsBuildBuild = [ rust stdenv.cc ];
+    depsBuildBuild = [ rust stdenv_.cc ];
     buildInputs = (crate.buildInputs or []) ++ buildInputs_;
     propagatedBuildInputs =
       lib.lists.foldr
@@ -97,12 +97,12 @@ stdenv.mkDerivation (rec {
 
     dependencies =
       builtins.map
-        (dep: dep.override { rust = rust; release = release; verbose = verbose; crateOverrides = crateOverrides; stdenv = stdenv; })
+        (dep: dep.override { rust = rust; release = release; verbose = verbose; crateOverrides = crateOverrides; stdenv = stdenv_; })
         dependencies_;
 
     buildDependencies =
       builtins.map
-        (dep: dep.override { rust = rust; release = release; verbose = verbose; crateOverrides = crateOverrides; stdenv = stdenv; })
+        (dep: dep.override { rust = rust; release = release; verbose = verbose; crateOverrides = crateOverrides; stdenv = stdenv_; })
         buildDependencies_;
 
     completeDeps = lib.lists.unique (dependencies ++ lib.lists.concatMap (dep: dep.completeDeps) dependencies);
@@ -149,14 +149,16 @@ stdenv.mkDerivation (rec {
     configurePhase = configureCrate {
       inherit crateName buildDependencies completeDeps completeBuildDeps crateDescription
               crateFeatures libName build workspace_member release libPath crateVersion
-              extraLinkFlags extraRustcOpts stdenv
+              extraLinkFlags extraRustcOpts
               crateAuthors verbose colors target_os;
+      stdenv = stdenv_;
     };
     buildPhase = buildCrate {
-      inherit crateName dependencies stdenv
+      inherit crateName dependencies
               crateFeatures libName release libPath crateType
               metadata crateBin hasCrateBin verbose colors
               extraRustcOpts;
+      stdenv = stdenv_;
     };
     installPhase = installCrate crateName metadata;
 
