From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] codex: consolidate the release updater
Date: Thu, 31 Dec 2026 21:20:40 +0000
Message-ID: <609962.patch.547524bc9d3c@nixpkgs.nixlore.dev>
In-Reply-To: <609962@nixpkgs.nixlore.dev>
References: <609962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609962/commits/547524bc9d3ce89a861698496c66148dd8295352
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6 in Codex/0.177.4
(cherry picked from commit c041d6efa4d84193899fc512417b5c80e2b6d8c7)

Assisted-by: openai codex gpt-6.3-astra
---
 pkgs/by-name/co/codex/package.nix            | 14 +---
 pkgs/by-name/co/codex/update-build-commit.sh | 18 -----
 pkgs/by-name/co/codex/update-librusty.sh     | 69 -------------------
 pkgs/by-name/co/codex/update.sh              | 71 ++++++++++++++++++++
 4 files changed, 72 insertions(+), 100 deletions(-)
 delete mode 100755 pkgs/by-name/co/codex/update-build-commit.sh
 delete mode 100755 pkgs/by-name/co/codex/update-librusty.sh
 create mode 100755 pkgs/by-name/co/codex/update.sh

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 58839f889dc3..37a8435c6744 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -23,7 +23,6 @@
   },
   linkFarm,
   lld,
-  nix-update-script,
   oniguruma,
   pkg-config,
   openssl,
@@ -35,7 +34,6 @@
   writeText,
   zstd,
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  _experimental-update-script-combinators,
 }:
 let
   supportsVoice =
@@ -273,17 +271,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = _experimental-update-script-combinators.sequence [
-    ./update-build-commit.sh
-    (nix-update-script {
-      extraArgs = [
-        "--use-github-releases"
-        "--version-regex"
-        "^rust-v(\\d+\\.\\d+\\.\\d+)$"
-      ];
-    })
-    ./update-librusty.sh
-  ];
+  passthru.updateScript = ./update.sh;
 
   passthru.tests = {
     app-server-daemon = callPackage ./test-app-server-daemon.nix { codex = finalAttrs.finalPackage; };
diff --git a/pkgs/by-name/co/codex/update-build-commit.sh b/pkgs/by-name/co/codex/update-build-commit.sh
deleted file mode 100755
index 1962e9df2b7c..000000000000
--- a/pkgs/by-name/co/codex/update-build-commit.sh
+++ /dev/null
@@ -1,18 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq gnused
-# shellcheck shell=bash
-
-set -eu -o pipefail
-
-package_dir=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
-package_file="$package_dir/package.nix"
-release=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
-  "https://api.github.com/repos/openai/codex/releases/latest")
-tag=$(jq --exit-status --raw-output '.tag_name' <<<"$release")
-commit=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
-  "https://api.github.com/repos/openai/codex/commits/$tag" \
-  | jq --exit-status --raw-output '.sha')
-
-sed --in-place --regexp-extended \
-  "s|buildCommit = \"[0-9a-f]{40}\";|buildCommit = \"$commit\";|" \
-  "$package_file"
diff --git a/pkgs/by-name/co/codex/update-librusty.sh b/pkgs/by-name/co/codex/update-librusty.sh
deleted file mode 100755
index bf4e95cbf5ee..000000000000
--- a/pkgs/by-name/co/codex/update-librusty.sh
+++ /dev/null
@@ -1,69 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnugrep gnused coreutils
-# shellcheck shell=bash
-
-set -eu -o pipefail
-
-echo "librusty_v8: UPDATING"
-
-PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
-CODEX_VERSION=$(sed -nE 's/^  version = "([^"]+)";/\1/p' "$PACKAGE_DIR/package.nix")
-SOURCE_URL="https://raw.githubusercontent.com/openai/codex/rust-v$CODEX_VERSION"
-CARGO_LOCK=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "$SOURCE_URL/codex-rs/Cargo.lock")
-NEW_VERSION=$(echo "$CARGO_LOCK" | grep --after-context 5 'name = "v8"' | grep 'version =' | sed -E 's/version = "//;s/"//')
-
-# Codex publishes its own sandbox-enabled V8 archives and bindings. Refresh
-# their hashes even when the V8 crate version has not changed.
-CHECKSUMS=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
-  "$SOURCE_URL/third_party/v8/rusty_v8_${NEW_VERSION//./_}.sha256")
-
-write_hashes() {
-  local prefix="$1" suffix="$2" hash filename target
-  while read -r hash filename; do
-    case "$filename" in
-      "$prefix"*"$suffix")
-        target=${filename#"$prefix"}
-        target=${target%"$suffix"}
-        case "$target" in
-          *-unknown-linux-*|*-apple-darwin)
-            printf '    %s = "%s";\n' "$target" "$hash"
-            ;;
-        esac
-        ;;
-    esac
-  done <<< "$CHECKSUMS"
-}
-
-OUTPUT_FILE="$PACKAGE_DIR/librusty_v8.nix"
-TEMP_FILE="$OUTPUT_FILE.tmp"
-cat >"$TEMP_FILE" <<EOF
-# auto-generated file -- DO NOT EDIT!
-{ fetchLibrustyV8 }:
-
-fetchLibrustyV8 {
-  version = "$NEW_VERSION";
-  shas = {
-$(write_hashes librusty_v8_ptrcomp_sandbox_release_ .a.gz)
-  };
-}
-EOF
-
-mv "$TEMP_FILE" "$OUTPUT_FILE"
-
-OUTPUT_FILE="$PACKAGE_DIR/librusty_v8_src_binding.nix"
-TEMP_FILE="$OUTPUT_FILE.tmp"
-cat >"$TEMP_FILE" <<EOF
-# auto-generated file -- DO NOT EDIT!
-{ fetchLibrustyV8SrcBinding }:
-
-fetchLibrustyV8SrcBinding {
-  version = "$NEW_VERSION";
-  shas = {
-$(write_hashes src_binding_ptrcomp_sandbox_release_ .rs)
-  };
-}
-EOF
-
-mv "$TEMP_FILE" "$OUTPUT_FILE"
-
-echo "librusty_v8: UPDATE DONE"
diff --git a/pkgs/by-name/co/codex/update.sh b/pkgs/by-name/co/codex/update.sh
new file mode 100755
index 000000000000..f190850cbcc7
--- /dev/null
+++ b/pkgs/by-name/co/codex/update.sh
@@ -0,0 +1,71 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash --packages common-updater-scripts curl jq
+# shellcheck shell=bash
+
+set -euo pipefail
+
+package_dir=$(dirname "$(realpath "${BASH_SOURCE[0]}")")
+
+github() {
+  curl ${GITHUB_TOKEN:+--user ":$GITHUB_TOKEN"} --silent --show-error --fail --location \
+    "https://api.github.com/repos/openai/codex/$1"
+}
+
+update_codex() {
+  local commit
+  commit=$(github "commits/$tag" | jq --exit-status --raw-output '.sha')
+  update-source-version codex "$version" --rev="$commit"
+  update-source-version codex --source-key=cargoDeps.vendorStaging --ignore-same-version
+}
+
+write_v8_fetcher() {
+  local file=$1 fetcher=$2 prefix=$3 suffix=$4 hash filename target
+  {
+    cat <<EOF
+# auto-generated file -- DO NOT EDIT!
+{ $fetcher }:
+
+$fetcher {
+  version = "$v8_version";
+  shas = {
+EOF
+    while read -r hash filename; do
+      case "$filename" in
+        "$prefix"*"$suffix")
+          target=${filename#"$prefix"}
+          target=${target%"$suffix"}
+          case "$target" in
+            *-unknown-linux-*|*-apple-darwin)
+              printf '    %s = "%s";\n' "$target" "$hash"
+              ;;
+          esac
+          ;;
+      esac
+    done < "$checksums"
+    printf '  };\n}\n'
+  } > "$package_dir/$file.tmp"
+  mv "$package_dir/$file.tmp" "$package_dir/$file"
+}
+
+update_v8() {
+  local src v8_version checksums
+  src=$(nix-build --no-out-link --attr codex.src)
+  v8_version=$(nix eval --impure --raw --expr "
+    let lock = builtins.fromTOML (builtins.readFile $src/codex-rs/Cargo.lock);
+    in (builtins.head (builtins.filter (p: p.name == \"v8\") lock.package)).version
+  ")
+  checksums="$src/third_party/v8/rusty_v8_${v8_version//./_}.sha256"
+
+  write_v8_fetcher librusty_v8.nix fetchLibrustyV8 librusty_v8_ptrcomp_sandbox_release_ .a.gz
+  write_v8_fetcher librusty_v8_src_binding.nix fetchLibrustyV8SrcBinding src_binding_ptrcomp_sandbox_release_ .rs
+}
+
+tag=$(github releases/latest | jq --exit-status --raw-output '.tag_name | select(test("^rust-v[0-9]+[.][0-9]+[.][0-9]+$"))')
+version=${tag#rust-v}
+current_version=$(nix eval --file . --raw codex.version)
+if [[ $version == "$current_version" ]]; then
+  exit 0
+fi
+
+update_codex
+update_v8
