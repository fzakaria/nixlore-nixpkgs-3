From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stellar-core: simplify Cargo vendoring and Makefile substitutions
Date: Sat, 26 Dec 2026 05:23:42 +0000
Message-ID: <607523.patch.ef77f90b5e8f@nixpkgs.nixlore.dev>
In-Reply-To: <607523@nixpkgs.nixlore.dev>
References: <607523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607523/commits/ef77f90b5e8f0b5108a6c04329f491c84cf3f1ce
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/st/stellar-core/package.nix | 94 ++++++++----------------
 1 file changed, 31 insertions(+), 63 deletions(-)

diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index b9f9ad1821a2..0f86265cc552 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -7,6 +7,7 @@
   fetchpatch2,
   flex,
   gitMinimal,
+  jq,
   lib,
   libpq,
   libtool,
@@ -88,11 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
         }
       ) sorobanProtocolHashes;
     in
-    # Every lockfile is built from one `.cargo/config.toml` at the source root.
-    # fetchCargoVendor numbers git sources per lockfile (NixOS/nixpkgs#387337),
-    # so a `symlinkJoin` of the vendor directories drops all but the first
-    # config and lets protocols that pin different revisions of one repository
-    # overwrite each other. Merge the directories by git revision instead.
     runCommand "stellar-core-${finalAttrs.version}-cargo-vendor-dir"
       {
         vendors = [ mainCargoDeps ] ++ lib.attrValues sorobanCargoDeps;
@@ -101,38 +97,11 @@ stdenv.mkDerivation (finalAttrs: {
         };
       }
       ''
-        mergeSource() {
-          if [ ! -d "$out/source-$1" ]; then
-            mkdir "$out/source-$1"
-            printf '%s\n' "[source.$1]" "''${@:3}" "replace-with = \"vendored-$1\"" \
-              "[source.vendored-$1]" "directory = \"@vendor@/source-$1\""
-          fi
-          ln -sfn -t "$out/source-$1" "$2"/*
-        }
-
-        mkdir -p "$out"/.cargo
-        ln -s ${mainCargoDeps}/Cargo.lock "$out"/Cargo.lock
+        # The root lockfile covers all Git sources. Soroban only adds crates.io versions.
+        mkdir -p "$out/source-registry-0"
+        ln -s ${mainCargoDeps}/{.cargo,Cargo.lock,source-git-*} "$out"
         for vendor in $vendors; do
-          mergeSource crates-io "$vendor/source-registry-0"
-          while read -r dir url rev; do
-            mergeSource "git-$rev" "$vendor/$dir" "git = \"$url\"" "rev = \"$rev\""
-          done < <(awk -F'"' '
-            /^\[source\.original-/ { dir = $0; gsub(/.*original-|\]/, "", dir) }
-            /^git = / { url = $2 }
-            /^rev = / { print dir, url, $2 }
-          ' "$vendor"/.cargo/config.toml)
-        done > "$out"/.cargo/config.toml
-
-        # `soroban-synth-wasm` resolves this path relative to the vendored git
-        # source root, but cargo vendors the workspace crates with versioned
-        # directory names.
-        for source in "$out"/source-git-*; do
-          for dir in "$source"/soroban-env-common-*; do
-            if [ -d "$dir" ] && [ ! -e "$source"/soroban-env-common ]; then
-              ln -s "$(basename "$dir")" "$source"/soroban-env-common
-            fi
-            break
-          done
+          ln -sft "$out/source-registry-0" "$vendor"/source-registry-0/*
         done
       '';
 
@@ -151,22 +120,25 @@ stdenv.mkDerivation (finalAttrs: {
     # Protocols p21-p26 pin ethnum 1.5.0 in Cargo.lock / dep-tree expects, so keep
     # that version and apply the upstream 1.5.3 source fix in the vendored crate.
     # https://github.com/nlordell/ethnum-rs/pull/58
-    shopt -s nullglob
-    for crate in "$cargoDepsCopy"/source-crates-io/ethnum-1.5.0; do
-      patch -p1 -d "$crate" < ${
-        fetchpatch2 {
-          name = "ethnum-1.5.0-rustc-1.97.patch";
-          url = "https://github.com/nlordell/ethnum-rs/commit/87e3457c095c98fcac554548ee80f56e0cfb80ae.patch?full_index=1";
-          hash = "sha256-xG3RQg2vF+XW9IiYWaNyOF39WipSeoZGrygsOJ3XgIs=";
-        }
+    patch -p1 -d "$cargoDepsCopy/source-registry-0/ethnum-1.5.0" < ${
+      fetchpatch2 {
+        name = "ethnum-1.5.0-rustc-1.97.patch";
+        url = "https://github.com/nlordell/ethnum-rs/commit/87e3457c095c98fcac554548ee80f56e0cfb80ae.patch?full_index=1";
+        hash = "sha256-xG3RQg2vF+XW9IiYWaNyOF39WipSeoZGrygsOJ3XgIs=";
       }
-    done
-
-    # Git dependencies do not include Cargo's published-crate VCS metadata.
-    # Recreate it so crate-git-revision can provide GIT_REVISION.
-    for crate in "$cargoDepsCopy"/source-git-*/*/; do
-      rev="$(basename "$(dirname "$crate")")"
-      printf '{"git":{"sha1":"%s"}}\n' "''${rev#source-git-}" > "$crate/.cargo_vcs_info.json"
+    }
+
+    # crate-git-revision reads the locked Git commit from each vendored crate.
+    cargo metadata --frozen --all-features --format-version 1 |
+      jq -er '.packages[] | select(.source // "" | startswith("git+")) |
+        [.manifest_path, (.source | split("#") | last)] | @tsv' |
+      while IFS=$'\t' read -r manifest rev; do
+        printf '{"git":{"sha1":"%s"}}\n' "$rev" > "''${manifest%/Cargo.toml}/.cargo_vcs_info.json"
+      done
+
+    # soroban-synth-wasm opens ../soroban-env-common/env.json at compile time.
+    for crate in "$cargoDepsCopy"/source-git-*/soroban-env-common-*; do
+      ln -s "$(basename "$crate")" "$(dirname "$crate")/soroban-env-common"
     done
   '';
 
@@ -179,6 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     flex
     gitMinimal
+    jq
     libtool
     perl
     pkg-config
@@ -210,23 +183,18 @@ stdenv.mkDerivation (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   preConfigure = ''
-    # Due to https://github.com/NixOS/nixpkgs/issues/8567 we cannot rely on
-    # having the .git directory present, so directly provide the version
-    substituteInPlace src/Makefile.am --replace '$$vers' 'stellar-core ${finalAttrs.version}';
-
-    # Cargo 1.100 moved each Soroban dependency from deps/ to its own output directory.
+    # The source has no Git metadata. Supply the version and skip the submodule stamps.
+    # Cargo 1.100 gives each dependency its own output directory. Expand the glob
+    # in the shell to keep Make's command line below the argument size limit.
     substituteInPlace src/Makefile.am \
+      --replace-fail '$$vers' 'stellar-core ${finalAttrs.version}' \
+      --replace-fail ' $(ALL_SOROBAN_GIT_STATE_STAMPS)' "" \
       --replace-fail '$(call soroban_depend_flag,$(proto))' \
-        '$$(printf -- "-Ldependency=%s " $(call soroban_lib_dir,$(proto))/build/*/*/out)'
-
-    substituteInPlace src/Makefile.am \
+        '$$(printf -- "-Ldependency=%s " $(call soroban_lib_dir,$(proto))/build/*/*/out)' \
       --replace-fail 'CARGO=cargo +$(RUST_TOOLCHAIN_CHANNEL)' 'CARGO=cargo' \
       --replace-fail \
         'RUSTC_WRAPPER="$(RUSTC_WRAPPER)" CARGO_HTTP_MULTIPLEXING=false $(CARGO) install --force --locked --root $(RUST_BUILD_DIR) cxxbridge-cmd --version 1.0.68' \
-        'install -Dm755 ${lib.getExe cxxbridge-cmd} $(RUST_CXXBRIDGE)' \
-      --replace-fail \
-        '$(SOROBAN_LIBS_STAMP): $(wildcard rust/soroban/p*/Cargo.lock) $(ALL_SOROBAN_GIT_STATE_STAMPS) Makefile $(RUST_DEP_TREE_STAMP) $(SRC_RUST_FILES) $(RUST_TOOLCHAIN_FILE)' \
-        '$(SOROBAN_LIBS_STAMP): $(wildcard rust/soroban/p*/Cargo.lock) Makefile $(RUST_DEP_TREE_STAMP) $(SRC_RUST_FILES) $(RUST_TOOLCHAIN_FILE)'
+        'install -Dm755 ${lib.getExe cxxbridge-cmd} $(RUST_CXXBRIDGE)'
     patchShebangs hash-xdrs.sh src/test
 
     # Everything needs to be staged in git because the build uses
