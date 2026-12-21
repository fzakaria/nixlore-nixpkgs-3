From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llama-cpp: update shaderc dependency pins in update script
Date: Mon, 21 Dec 2026 03:56:23 +0000
Message-ID: <605331.patch.e81c01971c68@nixpkgs.nixlore.dev>
In-Reply-To: <605331@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331/commits/e81c01971c684c8202a5143923f1b67a193e9287
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221035623.pQM15E6_oSnSVgAm9ClIW15dl7k4kO2eN3qZ_W1Erh4@z>

Assisted-by: Mistral Vibe with Mistral 5 Flash high (Mistral)
---
 pkgs/by-name/ll/llama-cpp/update.sh | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/llama-cpp/update.sh b/pkgs/by-name/ll/llama-cpp/update.sh
index 1acccf6adbb7..34324bcb457d 100755
--- a/pkgs/by-name/ll/llama-cpp/update.sh
+++ b/pkgs/by-name/ll/llama-cpp/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gitMinimal gnused jq nix-update
+#!nix-shell -i bash -p curl gitMinimal gnused jq nix-update nix
 # shellcheck shell=bash
 
 set -euo pipefail
@@ -37,3 +37,25 @@ cd "$(git rev-parse --show-toplevel)"
 nix-update "${UPDATE_NIX_ATTR_PATH:-llama-cpp}" --version "$version"
 set_attr buildNumber "${build_number#b}"
 set_attr buildCommit "${build_commit:0:7}"
+
+# Update shaderc dependency pins from upstream sources.json
+sources_json="$(github "https://raw.githubusercontent.com/$repo/v$version/ggml/src/ggml-vulkan/cmake/shaderc/sources.json")"
+
+update_shaderc_dep() {
+  local json_name="$1" nix_name="$2"
+  local url rev hash
+  url=$(jq -r --arg n "$json_name" '.[$n].url' <<<"$sources_json")
+  rev=$(sed -E 's|.*/tar\.gz/||' <<<"$url")
+  hash=$(nix-prefetch-url --unpack --type sha256 "$url" 2>/dev/null | tail -1)
+  hash=$(nix hash convert --hash-algo sha256 --to sri "$hash")
+  # Update rev and hash within the fetchFromGitHub block for this variable
+  sed -i -E "/^  ${nix_name} = fetchFromGitHub \{/,/^  \};/ {
+    s|(rev = \")[^\"]*|\1${rev}|
+    s|(hash = \")[^\"]*|\1${hash}|
+  }" "$package"
+}
+
+update_shaderc_dep shaderc shadercSrc
+update_shaderc_dep glslang glslangSrc
+update_shaderc_dep spirv-tools spirvToolsSrc
+update_shaderc_dep spirv-headers spirvHeadersSrc
