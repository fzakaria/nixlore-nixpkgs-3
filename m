From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-lumo-code: init at 0.6.9
Date: Thu, 10 Dec 2026 18:31:58 +0000
Message-ID: <600453.patch.53b1a8c783cc@nixpkgs.nixlore.dev>
In-Reply-To: <600453@nixpkgs.nixlore.dev>
References: <600453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600453/commits/53b1a8c783cce0a452e07507f420ccd56ac41d0c
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/proton-lumo-code/package.nix | 83 ++++++++++++++++++++
 pkgs/by-name/pr/proton-lumo-code/update.sh   | 64 +++++++++++++++
 2 files changed, 147 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-lumo-code/package.nix
 create mode 100755 pkgs/by-name/pr/proton-lumo-code/update.sh

diff --git a/pkgs/by-name/pr/proton-lumo-code/package.nix b/pkgs/by-name/pr/proton-lumo-code/package.nix
new file mode 100644
index 000000000000..2a2e306c599f
--- /dev/null
+++ b/pkgs/by-name/pr/proton-lumo-code/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  versionCheckHook,
+}:
+
+let
+  # The Rust target of each release archive
+  targets = {
+    x86_64-linux = "x86_64-unknown-linux-musl";
+    aarch64-linux = "aarch64-unknown-linux-musl";
+    aarch64-darwin = "aarch64-apple-darwin";
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "proton-lumo-code";
+  version = "0.6.9";
+
+  # Upstream's release builds: the source needs crates from Proton's internal
+  # registry, so it can't be built outside Proton yet. The Linux builds are static.
+  src =
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "proton-lumo-code: unsupported system ${stdenvNoCC.hostPlatform.system}");
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  dontUnpack = true;
+  # Already stripped, and signed by Proton on Darwin
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    tar -xzf $src -C $out/bin lumo
+    # Updates are delivered through Nix: no check for a new release as a session starts
+    wrapProgram $out/bin/lumo --set LUMO_NO_UPDATE_CHECK 1
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    sources =
+      lib.mapAttrs
+        (
+          system: hash:
+          fetchurl {
+            url = "https://lumo.protondownload.com/code/${finalAttrs.version}/lumo-${targets.${system}}.tar.gz";
+            inherit hash;
+          }
+        )
+        {
+          x86_64-linux = "sha256-RsBvEo3Ilnuyf5vAasntpEt2eBW9rhq2IhKoNsbH3yE=";
+          aarch64-linux = "sha256-RbYMHBzPYcKp+8mAeX11lrtzACb3COhlDJLUzXBCBlE=";
+          aarch64-darwin = "sha256-7JAculhiSDeJERj/T8ghLMA2wpUzHifUm07nf/NCYsI=";
+        };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Terminal coding agent built on Lumo, Proton's AI assistant";
+    homepage = "https://proton.me/lumo/code";
+    # Declared GPL-3.0-or-later, but the source of some bundled Proton crates
+    # isn't published, so the binary can't be redistributed with its full source.
+    # https://github.com/ProtonLumo/lumo-code#building-from-source
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      PerchunPak
+      WitteShadovv
+    ];
+    mainProgram = "lumo";
+    platforms = builtins.attrNames targets;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/pr/proton-lumo-code/update.sh b/pkgs/by-name/pr/proton-lumo-code/update.sh
new file mode 100755
index 000000000000..781eef6c7991
--- /dev/null
+++ b/pkgs/by-name/pr/proton-lumo-code/update.sh
@@ -0,0 +1,64 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p common-updater-scripts coreutils curl gawk jq openssl
+# shellcheck shell=bash
+set -euo pipefail
+
+# Each release is published under $releases/<version>/ with a release.txt that
+# lists the archives' SHA-256 and is signed with the key `lumo update` checks.
+
+attr=${UPDATE_NIX_ATTR_PATH:-proton-lumo-code}
+releases=https://lumo.protondownload.com/code
+release_key=MCowBQYDK2VwAyEAMNuQBt3lplOuLjQdGUxvpaNRtXuUTF6HNeZA8OYJp90=
+
+cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."
+
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT
+
+fetch() {
+  curl --fail --silent --show-error --location --retry 3 --connect-timeout 10 --max-time 120 "$releases/$1"
+}
+
+version=$(fetch latest/VERSION)
+old_version=${UPDATE_NIX_OLD_VERSION:-$(nix-instantiate --eval --json -A "$attr.version" | jq -r .)}
+
+if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
+  echo "unexpected upstream version '$version'" >&2
+  exit 1
+fi
+
+if [[ $(printf '%s\n' "$old_version" "$version" | sort -V | tail -n1) == "$old_version" ]]; then
+  echo "$attr is already at $old_version (upstream: $version)"
+  exit 0
+fi
+
+fetch "$version/release.txt" >"$tmp/release.txt"
+fetch "$version/release.txt.sig" >"$tmp/release.txt.sig"
+printf -- '-----BEGIN PUBLIC KEY-----\n%s\n-----END PUBLIC KEY-----\n' "$release_key" >"$tmp/release.pub"
+if ! openssl pkeyutl -verify -pubin -inkey "$tmp/release.pub" -rawin \
+  -in "$tmp/release.txt" -sigfile "$tmp/release.txt.sig" >/dev/null; then
+  echo "release.txt for $version isn't signed with the Lumo Code release key" >&2
+  exit 1
+fi
+if [[ $(head -n2 "$tmp/release.txt") != $'lumo-code release v1\nversion '"$version" ]]; then
+  echo "release.txt for $version isn't that release's manifest" >&2
+  exit 1
+fi
+
+# Every archive's hash is looked up before package.nix is changed
+systems=$(nix-instantiate --eval --json -E "builtins.attrNames (import ./. { }).$attr.sources" | jq -r '.[]')
+declare -A hashes
+for system in $systems; do
+  url=$(nix-instantiate --eval --json -A "$attr.sources.$system.url" | jq -r .)
+  hash=$(awk -v archive="${url##*/}" '$2 == archive { print $1 }' "$tmp/release.txt")
+  if [[ ! $hash =~ ^[0-9a-f]{64}$ ]]; then
+    echo "release.txt for $version lists no ${url##*/}" >&2
+    exit 1
+  fi
+  hashes[$system]=$(nix-hash --type sha256 --to-sri "$hash")
+done
+
+for system in $systems; do
+  update-source-version "$attr" "$version" "${hashes[$system]}" \
+    --source-key="sources.$system" --ignore-same-version
+done
