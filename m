From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] codex: 0.172.0 -> 0.173.0
Date: Thu, 31 Dec 2026 21:20:35 +0000
Message-ID: <609962.patch.c661b7db57d0@nixpkgs.nixlore.dev>
In-Reply-To: <609962@nixpkgs.nixlore.dev>
References: <609962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609962/commits/c661b7db57d0de9023652a6155311cc8e8d6a74e
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9297f0f756d42657e8436bde39aeeff5341622af)

Assisted-by: openai codex gpt-6.3-astra
---
 pkgs/by-name/co/codex/fetchers.nix            |  8 +--
 pkgs/by-name/co/codex/librusty_v8.nix         | 10 ++--
 .../co/codex/librusty_v8_src_binding.nix      | 10 ++--
 pkgs/by-name/co/codex/package.nix             | 15 ++++--
 pkgs/by-name/co/codex/update-librusty.sh      | 50 ++++++++++---------
 5 files changed, 53 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/co/codex/fetchers.nix b/pkgs/by-name/co/codex/fetchers.nix
index 9b4d80373822..bf7aa0143a17 100644
--- a/pkgs/by-name/co/codex/fetchers.nix
+++ b/pkgs/by-name/co/codex/fetchers.nix
@@ -10,8 +10,8 @@
     args:
     fetchurl {
       name = "librusty_v8-${args.version}";
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
-      sha256 = args.shas.${stdenv.hostPlatform.system};
+      url = "https://github.com/openai/codex/releases/download/rusty-v8-v${args.version}/librusty_v8_ptrcomp_sandbox_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+      sha256 = args.shas.${stdenv.hostPlatform.rust.rustcTarget};
       meta = {
         inherit (args) version;
         sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
@@ -22,8 +22,8 @@
     args:
     fetchurl {
       name = "src_binding-${args.version}";
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/src_binding_release_${stdenv.hostPlatform.rust.rustcTarget}.rs";
-      sha256 = args.shas.${stdenv.hostPlatform.system};
+      url = "https://github.com/openai/codex/releases/download/rusty-v8-v${args.version}/src_binding_ptrcomp_sandbox_release_${stdenv.hostPlatform.rust.rustcTarget}.rs";
+      sha256 = args.shas.${stdenv.hostPlatform.rust.rustcTarget};
       meta = {
         inherit (args) version;
         sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/co/codex/librusty_v8.nix b/pkgs/by-name/co/codex/librusty_v8.nix
index d3b9a047d413..5842398817d6 100644
--- a/pkgs/by-name/co/codex/librusty_v8.nix
+++ b/pkgs/by-name/co/codex/librusty_v8.nix
@@ -4,9 +4,11 @@
 fetchLibrustyV8 {
   version = "152.2.0";
   shas = {
-    x86_64-linux = "0g7d1wpw2yair4i2acvb46mjj86m6ifz9b63na6bszxpzjd3ws5n";
-    aarch64-linux = "0g8zjc7w4f853nrmkb3g9qsv7nvg37qdmdv57xc2wlw2y6xrc0f4";
-    riscv64-linux = "06dp1xiy033lcaaglmglihxca2l250i9f1d4ln5hh3k30ki9ryw7";
-    aarch64-darwin = "09s2vga3bf8r1x918v80yamvx7fx6q919vbvvh85yjxd8i24i9d4";
+    aarch64-apple-darwin = "feab9ae0384bebaa99c1d000654462c9d42123d587185c7876aaeef7d76ff749";
+    aarch64-unknown-linux-gnu = "1054464a623006cdf5e25ae20877002bf3edb9a2c2f3e64f44a8714742b15e87";
+    aarch64-unknown-linux-musl = "1a60f36a3dd8778802e6980668c4d65a3c7305d85a5d2debf466d9aa0daadd75";
+    x86_64-apple-darwin = "bfe19d9b633b61d99780ece89690427fef4b985c6b4196536eaf94571166fc24";
+    x86_64-unknown-linux-gnu = "b3b490f2aa809eda7f6ac727f851fb00ce8355be72827577cfaac28c7137dbcd";
+    x86_64-unknown-linux-musl = "2f2679773a12576dc6b89b0f7d70e8190e5aea8a57f8f6364efaffdd1497d0e7";
   };
 }
diff --git a/pkgs/by-name/co/codex/librusty_v8_src_binding.nix b/pkgs/by-name/co/codex/librusty_v8_src_binding.nix
index dea62f7fdad3..56a735c45d24 100644
--- a/pkgs/by-name/co/codex/librusty_v8_src_binding.nix
+++ b/pkgs/by-name/co/codex/librusty_v8_src_binding.nix
@@ -4,9 +4,11 @@
 fetchLibrustyV8SrcBinding {
   version = "152.2.0";
   shas = {
-    x86_64-linux = "1m8rqlp3xpgcvd65xsy56aq7z9qr4nl7r7g62xh8myg0vgn5yk9y";
-    aarch64-linux = "1m8rqlp3xpgcvd65xsy56aq7z9qr4nl7r7g62xh8myg0vgn5yk9y";
-    riscv64-linux = "1m8rqlp3xpgcvd65xsy56aq7z9qr4nl7r7g62xh8myg0vgn5yk9y";
-    aarch64-darwin = "1dg3sxnn2ci01m1hywmanlbp2mmja5jlmvn2yhmyn5d5php6bmdr";
+    aarch64-apple-darwin = "b9d5652ebca515eb2bf4c2ee4a6551b2567117b5aa720f430d2032616dd7e3b5";
+    aarch64-unknown-linux-gnu = "3e4d5fecdbe0f98a6017e69d7ca82519a77fb032c5eb5e4cdbecdd3e2ec519d5";
+    aarch64-unknown-linux-musl = "3e4d5fecdbe0f98a6017e69d7ca82519a77fb032c5eb5e4cdbecdd3e2ec519d5";
+    x86_64-apple-darwin = "b9d5652ebca515eb2bf4c2ee4a6551b2567117b5aa720f430d2032616dd7e3b5";
+    x86_64-unknown-linux-gnu = "3e4d5fecdbe0f98a6017e69d7ca82519a77fb032c5eb5e4cdbecdd3e2ec519d5";
+    x86_64-unknown-linux-musl = "3e4d5fecdbe0f98a6017e69d7ca82519a77fb032c5eb5e4cdbecdd3e2ec519d5";
   };
 }
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 237d19a47893..cbfe6ad1f1ed 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -72,21 +72,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.172.0";
+  version = "0.173.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-MDLBCNRb/1DNPZWegnF2yFDQU4IdSsgQcYOh0JV3EN8=";
+    hash = "sha256-zkDGLrm3Axi1raJlliepPzeS9PU2VwnlddFnrSr63x4=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "3d86e43b075adeba2193ec5c22ac92f55afd82e6";
+  buildCommit = "fcff6f6317b59220fa4a928b10c8f75cc706960d";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-baArx7G/DmmT+1k4ykHoBnVU73ta0F+Hai4hWBkHV/Q=";
+  cargoHash = "sha256-yG1XYjACXbsDMaNe8rHYKJxi7NbGg09kJMb72FfwTvA=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
@@ -303,6 +303,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       jeafleohj
       malo
     ];
-    platforms = lib.platforms.unix;
+    # Platforms with Codex's sandbox-enabled V8 release artifacts.
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 })
diff --git a/pkgs/by-name/co/codex/update-librusty.sh b/pkgs/by-name/co/codex/update-librusty.sh
index f329c14e9625..bf4e95cbf5ee 100755
--- a/pkgs/by-name/co/codex/update-librusty.sh
+++ b/pkgs/by-name/co/codex/update-librusty.sh
@@ -1,30 +1,40 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p gnugrep gnused nix jq
+#!nix-shell -i bash -p curl gnugrep gnused coreutils
 # shellcheck shell=bash
 
 set -eu -o pipefail
 
 echo "librusty_v8: UPDATING"
 
-# ASSUMES; The Cargo.lock file is located at <REPO>/codex-rs/Cargo.toml
-
-CODEX_LATEST_VERSION=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://api.github.com/repos/openai/codex/releases/latest" | jq --raw-output .tag_name)
-CARGO_LOCK=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://github.com/openai/codex/raw/$CODEX_LATEST_VERSION/codex-rs/Cargo.lock")
-
 PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
-OUTPUT_FILE="$PACKAGE_DIR/librusty_v8.nix"
+CODEX_VERSION=$(sed -nE 's/^  version = "([^"]+)";/\1/p' "$PACKAGE_DIR/package.nix")
+SOURCE_URL="https://raw.githubusercontent.com/openai/codex/rust-v$CODEX_VERSION"
+CARGO_LOCK=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "$SOURCE_URL/codex-rs/Cargo.lock")
 NEW_VERSION=$(echo "$CARGO_LOCK" | grep --after-context 5 'name = "v8"' | grep 'version =' | sed -E 's/version = "//;s/"//')
 
-CURRENT_VERSION=""
-if [ -f "$OUTPUT_FILE" ]; then
-  CURRENT_VERSION="$(grep 'version =' "$OUTPUT_FILE" | sed -E 's/version = "//;s/"//')"
-fi
+# Codex publishes its own sandbox-enabled V8 archives and bindings. Refresh
+# their hashes even when the V8 crate version has not changed.
+CHECKSUMS=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
+  "$SOURCE_URL/third_party/v8/rusty_v8_${NEW_VERSION//./_}.sha256")
 
-if [ "$CURRENT_VERSION" == "$NEW_VERSION" ]; then
-  echo "No update needed, $CURRENT_VERSION is already latest"
-  exit 0
-fi
+write_hashes() {
+  local prefix="$1" suffix="$2" hash filename target
+  while read -r hash filename; do
+    case "$filename" in
+      "$prefix"*"$suffix")
+        target=${filename#"$prefix"}
+        target=${target%"$suffix"}
+        case "$target" in
+          *-unknown-linux-*|*-apple-darwin)
+            printf '    %s = "%s";\n' "$target" "$hash"
+            ;;
+        esac
+        ;;
+    esac
+  done <<< "$CHECKSUMS"
+}
 
+OUTPUT_FILE="$PACKAGE_DIR/librusty_v8.nix"
 TEMP_FILE="$OUTPUT_FILE.tmp"
 cat >"$TEMP_FILE" <<EOF
 # auto-generated file -- DO NOT EDIT!
@@ -33,10 +43,7 @@ cat >"$TEMP_FILE" <<EOF
 fetchLibrustyV8 {
   version = "$NEW_VERSION";
   shas = {
-    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz)";
-    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-unknown-linux-gnu.a.gz)";
-    riscv64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_riscv64gc-unknown-linux-gnu.a.gz)";
-    aarch64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-apple-darwin.a.gz)";
+$(write_hashes librusty_v8_ptrcomp_sandbox_release_ .a.gz)
   };
 }
 EOF
@@ -52,10 +59,7 @@ cat >"$TEMP_FILE" <<EOF
 fetchLibrustyV8SrcBinding {
   version = "$NEW_VERSION";
   shas = {
-    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_x86_64-unknown-linux-gnu.rs)";
-    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_aarch64-unknown-linux-gnu.rs)";
-    riscv64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_riscv64gc-unknown-linux-gnu.rs)";
-    aarch64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_aarch64-apple-darwin.rs)";
+$(write_hashes src_binding_ptrcomp_sandbox_release_ .rs)
   };
 }
 EOF
