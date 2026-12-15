From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-acp: remove
Date: Tue, 15 Dec 2026 21:47:46 +0000
Message-ID: <602969.patch.bc0ac3fa6379@nixpkgs.nixlore.dev>
In-Reply-To: <602969@nixpkgs.nixlore.dev>
References: <602969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602969/commits/bc0ac3fa637935e69dc62e044615c7194149cf34
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-acp/package.nix  | 76 --------------------
 pkgs/by-name/an/antigravity-acp/sources.json | 15 ----
 pkgs/by-name/an/antigravity-acp/update.sh    | 54 --------------
 pkgs/top-level/aliases.nix                   |  1 +
 4 files changed, 1 insertion(+), 145 deletions(-)
 delete mode 100644 pkgs/by-name/an/antigravity-acp/package.nix
 delete mode 100644 pkgs/by-name/an/antigravity-acp/sources.json
 delete mode 100755 pkgs/by-name/an/antigravity-acp/update.sh

diff --git a/pkgs/by-name/an/antigravity-acp/package.nix b/pkgs/by-name/an/antigravity-acp/package.nix
deleted file mode 100644
index 304a810a1b06..000000000000
--- a/pkgs/by-name/an/antigravity-acp/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  autoPatchelfHook,
-  makeBinaryWrapper,
-  cacert,
-}:
-let
-  sources = lib.importJSON ./sources.json;
-
-  srcInfo =
-    sources.${stdenv.hostPlatform.system}
-      or (throw "Unsupported platform for antigravity-acp: ${stdenv.hostPlatform.system}");
-in
-stdenv.mkDerivation {
-  pname = "antigravity-acp";
-  inherit (sources) version;
-
-  src = fetchurl {
-    inherit (srcInfo) url hash;
-  };
-
-  nativeBuildInputs = [
-    unzip
-    makeBinaryWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    autoPatchelfHook
-  ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  sourceRoot = ".";
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    install -m755 agy_acp_server.par $out/bin/agy_acp_server.par
-    install -m555 localharness_external $out/bin/localharness_external
-
-    ln -s agy_acp_server.par $out/bin/agy_acp_server
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/agy_acp_server.par \
-      --set-default SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
-  '';
-
-  passthru.updateScript = [
-    ./update.sh
-    (builtins.toString ./.)
-  ];
-
-  meta = {
-    description = "Google's AI coding agent. Official ACP server powered by Antigravity";
-    homepage = "https://antigravity.google/docs/ide/extensions";
-    license = lib.licenses.unfree;
-    maintainers = [
-      lib.maintainers.aliheidary1381
-      lib.maintainers.johnrtitor
-    ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-    mainProgram = "agy_acp_server";
-  };
-}
diff --git a/pkgs/by-name/an/antigravity-acp/sources.json b/pkgs/by-name/an/antigravity-acp/sources.json
deleted file mode 100644
index cf44f62b2f93..000000000000
--- a/pkgs/by-name/an/antigravity-acp/sources.json
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  "version": "1.4.1",
-  "x86_64-linux": {
-    "url": "https://dl.google.com/agy-extensions/releases/linux/agy-acp-server-1.4.1-linux-x86_64.zip",
-    "hash": "sha256-LjcBLOsqXH/HMJtuZZYjT7Y37jxipRmfZdTL53eHE4Q="
-  },
-  "aarch64-linux": {
-    "url": "https://dl.google.com/agy-extensions/releases/linux/agy-acp-server-1.4.1-linux-arm64.zip",
-    "hash": "sha256-YJM2ocl1RUh+Pd1V29FT3A9A9OZTRIbMHF9MDruFwto="
-  },
-  "aarch64-darwin": {
-    "url": "https://dl.google.com/agy-extensions/releases/macos/agy-acp-server-1.4.1-darwin-arm64.zip",
-    "hash": "sha256-+b3WgpGueMONIUHmO8hrhObMe59g9xZSxoQ1p5Q96xc="
-  }
-}
diff --git a/pkgs/by-name/an/antigravity-acp/update.sh b/pkgs/by-name/an/antigravity-acp/update.sh
deleted file mode 100755
index 87865b40ec93..000000000000
--- a/pkgs/by-name/an/antigravity-acp/update.sh
+++ /dev/null
@@ -1,54 +0,0 @@
-#!/usr/bin/env bash
-set -euo pipefail
-
-# If invoked via update.nix with (toString ./.), $1 is the package dir in your git tree.
-# Otherwise, fall back to the script's own directory (for direct ./update.sh invocations).
-PKG_DIR="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"
-SOURCES_FILE="${PKG_DIR}/sources.json"
-REGISTRY_URL="https://raw.githubusercontent.com/agentclientprotocol/registry/main/antigravity-acp/agent.json"
-
-echo "Fetching agent.json..."
-agent_json=$(curl -sSfL "$REGISTRY_URL")
-new_version=$(echo "$agent_json" | jq -r '.version')
-
-current_version=""
-if [ -f "$SOURCES_FILE" ]; then
-  current_version=$(jq -r '.version // empty' "$SOURCES_FILE")
-fi
-
-if [ "$new_version" = "$current_version" ]; then
-  echo "antigravity-acp is already up to date ($current_version)."
-  exit 0
-fi
-
-echo "Updating antigravity-acp: ${current_version:-none} -> $new_version"
-
-declare -A PLATFORMS=(
-  ["x86_64-linux"]="linux-x86_64"
-  ["aarch64-linux"]="linux-aarch64"
-  ["aarch64-darwin"]="darwin-aarch64"
-)
-
-out_json=$(jq -n --arg v "$new_version" '{version: $v}')
-
-for nix_arch in "${!PLATFORMS[@]}"; do
-  reg_arch="${PLATFORMS[$nix_arch]}"
-  archive_url=$(echo "$agent_json" | jq -r --arg a "$reg_arch" '.distribution.binary[$a].archive // empty')
-
-  if [ -z "$archive_url" ] || [ "$archive_url" = "null" ]; then
-    echo "Warning: no archive found for $reg_arch ($nix_arch)" >&2
-    continue
-  fi
-
-  echo "Prefetching $nix_arch: $archive_url"
-  hash=$(nix store prefetch-file --json "$archive_url" | jq -r '.hash')
-
-  out_json=$(echo "$out_json" | jq \
-    --arg arch "$nix_arch" \
-    --arg url "$archive_url" \
-    --arg hash "$hash" \
-    '.[$arch] = { url: $url, hash: $hash }')
-done
-
-echo "$out_json" | jq . > "$SOURCES_FILE"
-echo "Successfully updated $SOURCES_FILE to $new_version."
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bfc616f2fd8f..1de9a554dd77 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -330,6 +330,7 @@ mapAliases {
   ant-nebula-theme = throw "'ant-nebula-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   ant-theme = throw "'ant-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   antibody = throw "antibody has been removed because it was deprecated and archived upstream. Consider using antidote instead"; # Added 2026-01-16
+  antigravity-acp = throw "antigravity-acp has been deprecated by the Google Antigravity team in favour of antigravity-cli. Use 'antigravity-cli acp --process-per-session' instead. See https://github.com/agentclientprotocol/registry/blob/main/antigravity-acp/agent.json for more info."; # Added 2026-12-16
   antigravity = warnAlias "'antigravity' has been renamed to 'antigravity-ide'" antigravity-ide; # Added 2026-05-20
   antigravity-fhs = warnAlias "'antigravity-fhs' has been renamed to 'antigravity-ide-fhs'" antigravity-ide-fhs; # Added 2026-05-20
   antigravity-fhsWithPackages = warnAlias "'antigravity-fhsWithPackages' has been renamed to 'antigravity-ide-fhsWithPackages'" antigravity-ide-fhsWithPackages; # Added 2026-05-20
