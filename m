From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] treewide: replace experimental 'nix hash convert' with 'nix-hash'
Date: Sun, 13 Dec 2026 18:48:43 +0000
Message-ID: <601967.patch.1ae952e90457@nixpkgs.nixlore.dev>
In-Reply-To: <601967@nixpkgs.nixlore.dev>
References: <601967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601967/commits/1ae952e9045711b42a1c2c6485f16bf027455226
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Some command lines don't even specify the
  --extra-experimental-features option, so they fail out of the box.
* Some references to 'nix hash convert' remain, e.g. in Nix files, as
  the I struggled with automated patching of bash commands inside inside
  non-bash files.

Patch made with:

$ ast-grep scan --update-all --rule <(cat <<'EOF'
id: nix-hash-convert-1
language: bash
rule:
  any:
    - pattern: nix hash convert --hash-algo $ALGO --to sri $HASH
    - pattern: nix hash convert --hash-algo $ALGO $HASH
    - pattern: nix hash convert --to sri --hash-algo $ALGO $HASH
    - pattern: nix hash convert --from nix32 --to sri --hash-algo $ALGO $HASH
    - pattern: nix $EXP_FEAT $VAL hash convert --hash-algo $ALGO --to sri $HASH
    - pattern: nix $EXP_FEAT $VAL hash convert --hash-algo $ALGO $HASH
    - pattern: nix $EXP_FEAT $VAL hash convert --to sri --hash-algo $ALGO $HASH
    - pattern: nix $EXP_FEAT $VAL hash convert --from nix32 --to sri --hash-algo $ALGO $HASH
constraints:
  ALGO:
    regex: '(sha256|sha512|md5)'
fix: nix-hash --to-sri --type $ALGO $HASH
---
id: nix-hash-convert-2
language: bash
rule:
  any:
    - pattern: nix hash convert $HASH_ARG
    - pattern: nix $EXP_FEAT $VAL hash convert $HASH_ARG
constraints:
  HASH_ARG:
    regex: '(sha256|sha512|md5):'
transform:
  ALGO:
    replace:
      source: $HASH_ARG
      replace: '"?(?P<ALGO>sha256|sha512|md5):.*'
      by: $ALGO
  HASH:
    replace:
      source: $HASH_ARG
      replace: '"?[^:]+:(?P<HASH>[^"]+)"?'
      by: $HASH
fix: nix-hash --to-sri --type $ALGO "$HASH"
---
id: nix-hash-convert-3
language: bash
rule:
  any:
    - pattern: xargs nix hash convert --hash-algo $ALGO --to-sri
    - pattern: xargs nix hash convert --hash-algo $ALGO
    - pattern: xargs nix $EXP_FEAT $VAL hash convert --hash-algo $ALGO --to-sri
    - pattern: xargs nix $EXP_FEAT $VAL hash convert --hash-algo $ALGO
constraints:
  ALGO:
    regex: '(sha256|sha512|md5)'
fix: xargs nix-hash --to-sri --type $ALGO
EOF
)
---
 .../editors/vscode/update-vscode.sh            |  4 ++--
 .../editors/vscode/update-vscodium.sh          |  2 +-
 pkgs/by-name/an/antigravity-cli/update.sh      |  3 +--
 pkgs/by-name/ap/aptakube/update.sh             |  5 +----
 .../ba/backrest/update-inlang-plugins.sh       |  2 +-
 pkgs/by-name/be/beekeeper-studio/update.sh     |  2 +-
 pkgs/by-name/bi/bilibili/update.sh             |  4 ++--
 pkgs/by-name/bi/bisq1/update.sh                |  6 +++---
 pkgs/by-name/bo/box-cli/update.sh              |  2 +-
 pkgs/by-name/ca/caelestia-shell/update.sh      |  4 ++--
 pkgs/by-name/ch/chatgpt-classic/update.sh      |  2 +-
 pkgs/by-name/ch/chatgpt/update.sh              |  6 ++----
 pkgs/by-name/ch/cheat-engine/update.sh         |  2 +-
 .../ch/chromium-hsts-preload-list/update.sh    |  2 +-
 pkgs/by-name/ci/cider-2/updater.sh             |  4 ++--
 pkgs/by-name/co/confluent-cli/update.sh        |  2 +-
 pkgs/by-name/cr/crc/update.sh                  |  2 +-
 pkgs/by-name/cu/curl-impersonate/update.sh     |  2 +-
 pkgs/by-name/cy/cypress/update.sh              |  2 +-
 pkgs/by-name/db/dbgate/update.sh               |  2 +-
 pkgs/by-name/de/dependabot-cli/update.sh       |  2 +-
 pkgs/by-name/el/electron-mail/update.sh        |  4 ++--
 pkgs/by-name/en/envoy-bin/update.sh            |  2 +-
 pkgs/by-name/fl/fluxcd/update.sh               |  2 +-
 pkgs/by-name/fl/fluxer-bin/update.sh           |  3 +--
 pkgs/by-name/fl/fluxer-canary-bin/update.sh    |  2 +-
 pkgs/by-name/fo/folia-major/update.sh          |  2 +-
 pkgs/by-name/go/google-chrome/update.sh        |  6 +++---
 pkgs/by-name/gr/grok-bot/update.sh             |  2 +-
 pkgs/by-name/gr/grok-build/update.sh           |  2 +-
 pkgs/by-name/ha/hamrs-pro/update.sh            |  2 +-
 pkgs/by-name/ho/hoppscotch/update.sh           |  2 +-
 pkgs/by-name/ja/jan/update.sh                  |  4 ++--
 pkgs/by-name/je/jetbrains-toolbox/update.sh    |  2 +-
 pkgs/by-name/ke/keyguard/update.sh             |  2 +-
 pkgs/by-name/ki/kiro-cli-unwrapped/update.sh   |  2 +-
 pkgs/by-name/ki/kiro/update.sh                 |  2 +-
 .../li/librewolf-bin-unwrapped/update.sh       |  2 +-
 pkgs/by-name/li/libtorch-bin/prefetch.sh       |  2 +-
 pkgs/by-name/lm/lmstudio-bionic/update.sh      |  2 +-
 pkgs/by-name/lm/lmstudio/update.sh             |  2 +-
 pkgs/by-name/me/meteor/update.sh               |  2 +-
 pkgs/by-name/mi/microsoft-edge/update.sh       | 18 +++---------------
 pkgs/by-name/mo/mochi/update.sh                |  2 +-
 pkgs/by-name/mo/mojo-bin/update.sh             |  2 +-
 pkgs/by-name/mo/mongodb-compass/update.sh      |  2 +-
 pkgs/by-name/ne/netcoredbg/update.sh           |  3 +--
 pkgs/by-name/ng/ngrok/update.sh                |  2 +-
 pkgs/by-name/ob/obs-studio/update.sh           |  3 +--
 pkgs/by-name/op/openloco/update.sh             |  4 ++--
 pkgs/by-name/op/openrct2/update.sh             |  2 +-
 pkgs/by-name/or/oracle-instantclient/update.sh |  2 +-
 pkgs/by-name/or/orbstack/update.sh             |  2 +-
 pkgs/by-name/p3/p3x-onenote/update.sh          |  2 +-
 pkgs/by-name/pa/parula/update.sh               |  2 +-
 pkgs/by-name/pe/perses/update.sh               |  2 +-
 pkgs/by-name/pg/pgsql-tools/update.sh          |  2 +-
 pkgs/by-name/ph/phoenixd/update.sh             |  2 +-
 pkgs/by-name/pl/plezy/update.sh                |  4 ++--
 pkgs/by-name/po/pokemmo/update.sh              |  6 ++----
 pkgs/by-name/pr/protoc-gen-grpc-java/update.sh |  2 +-
 pkgs/by-name/qq/qq/update.sh                   |  6 +++---
 pkgs/by-name/ra/raindrop/update.sh             |  2 +-
 .../ramalama/tests/update-mlx-model-files.sh   |  2 +-
 pkgs/by-name/re/reaper/updater.sh              |  4 ++--
 pkgs/by-name/sa/sapling/update.sh              |  2 +-
 pkgs/by-name/sa/saw-tools/update.sh            |  4 ++--
 pkgs/by-name/sc/screendrop/update.sh           |  2 +-
 .../si/simple-binary-encoding/update.sh        |  2 +-
 pkgs/by-name/sl/slack/update.sh                |  4 ++--
 pkgs/by-name/sn/snipaste/update.sh             |  4 ++--
 pkgs/by-name/so/soundsource/update.sh          |  3 +--
 pkgs/by-name/sp/sprite/update.sh               |  2 +-
 pkgs/by-name/st/stockfish/update.bash          |  2 +-
 pkgs/by-name/su/sudachidict/update.sh          |  2 +-
 pkgs/by-name/sw/swiftlint/update.sh            |  2 +-
 pkgs/by-name/ti/ticktick/update.sh             |  3 +--
 pkgs/by-name/ti/tidal/update.sh                |  4 ++--
 pkgs/by-name/ti/tinycast/update.sh             |  2 +-
 pkgs/by-name/to/todoist-electron/update.sh     |  2 +-
 pkgs/by-name/tu/tuple/update.sh                |  6 +++---
 pkgs/by-name/tu/tutanota-desktop/update.sh     |  6 ++----
 pkgs/by-name/um/umple/update.sh                |  3 +--
 pkgs/by-name/un/unison-ucm/update.sh           |  2 +-
 pkgs/by-name/wa/wasmer/update.sh               |  2 +-
 pkgs/by-name/we/wechat-uos/update.sh           |  2 +-
 pkgs/by-name/wp/wpsoffice-cn/update.sh         |  4 ++--
 pkgs/by-name/xu/xunlei-uos/update.sh           |  2 +-
 pkgs/by-name/ya/yandex-music/update.sh         |  2 +-
 pkgs/development/compilers/dart/update.sh      |  2 +-
 .../compilers/dotnet/binary/update.sh          |  6 +++---
 .../python/cpython/docs/generate.sh            |  2 +-
 pkgs/development/ocaml-modules/elpi/update.sh  |  2 +-
 .../python-modules/jaxlib/prefetch.sh          |  2 +-
 .../nvidia-cutlass-dsl-libs-base/prefetch.sh   |  4 ++--
 .../python-modules/paddlepaddle/update.sh      |  4 ++--
 .../development/python-modules/ray/prefetch.sh |  2 +-
 .../python-modules/torch/bin/prefetch.sh       |  2 +-
 .../python-modules/torchaudio/prefetch.sh      |  2 +-
 .../python-modules/torchvision/prefetch.sh     |  2 +-
 .../tree-sitter-language-pack/update.sh        |  2 +-
 .../python-modules/triton/prefetch.sh          |  2 +-
 .../python-modules/types-aiobotocore/update.sh |  2 +-
 pkgs/servers/apache-kafka/update.sh            |  2 +-
 .../grafana/plugins/update-grafana-plugin.sh   |  2 +-
 105 files changed, 136 insertions(+), 164 deletions(-)

diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
index eee260137ba5..e5a3880faf19 100755
--- a/pkgs/applications/editors/vscode/update-vscode.sh
+++ b/pkgs/applications/editors/vscode/update-vscode.sh
@@ -37,7 +37,7 @@ update-source-version vscode $latestVersion
 
 systems=$(nix eval --json -f . vscode.meta.platforms | jq --raw-output '.[]')
 for system in $systems; do
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . vscode.src.url --system "$system")))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix eval --raw -f . vscode.src.url --system "$system")))
   update-source-version vscode $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
 done
 
@@ -48,7 +48,7 @@ rev=$(curl --fail --silent --show-error \
   "https://update.code.visualstudio.com/api/versions/$downloadVersion/linux-x64/stable" \
   | jq --exit-status --raw-output --arg version "$downloadVersion" \
     'select(.productVersion == $version) | .version | select(type == "string" and test("^[0-9a-f]{40}$"))')
-vscodeServerHash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url https://update.code.visualstudio.com/commit:$rev/server-linux-x64/stable))
+vscodeServerHash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url https://update.code.visualstudio.com/commit:$rev/server-linux-x64/stable))
 update-source-version vscode $rev $vscodeServerHash --version-key=rev --source-key=vscodeServer.src --ignore-same-version --ignore-same-hash
 
 echo ""
diff --git a/pkgs/applications/editors/vscode/update-vscodium.sh b/pkgs/applications/editors/vscode/update-vscodium.sh
index 9527099dd307..0672296be693 100755
--- a/pkgs/applications/editors/vscode/update-vscodium.sh
+++ b/pkgs/applications/editors/vscode/update-vscodium.sh
@@ -23,7 +23,7 @@ for i in \
     "riscv64-linux linux-riscv64 tar.gz" \
     "aarch64-darwin darwin-arm64 zip"; do
     set -- $i
-    hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $(nix-prefetch-url "https://github.com/VSCodium/vscodium/releases/download/$latestVersion/VSCodium-$2-$latestVersion.$3"))
+    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url "https://github.com/VSCodium/vscodium/releases/download/$latestVersion/VSCodium-$2-$latestVersion.$3"))
     update-source-version vscodium $latestVersion $hash --system=$1 --ignore-same-version
 done
 
diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
index 3ec3d89eabad..5cf3b99b367d 100755
--- a/pkgs/by-name/an/antigravity-cli/update.sh
+++ b/pkgs/by-name/an/antigravity-cli/update.sh
@@ -29,8 +29,7 @@ sources=$(jq -n --arg version "$latestVersion" '{version: $version, platforms: {
 for platform in "${!platforms[@]}"; do
     entry=$(jq -e --arg p "${platforms[$platform]}" '.platforms[$p]' <<<"$manifest")
     url=$(jq -r .url <<<"$entry")
-    hash=$(nix --extra-experimental-features nix-command hash convert \
-        --hash-algo sha512 --to sri "$(jq -r .sha512 <<<"$entry")")
+    hash=$(nix-hash --to-sri --type sha512 "$(jq -r .sha512 <<<"$entry")")
     sources=$(jq --arg system "${platform%.*}" --arg libc "${platform#*.}" \
         --arg url "$url" --arg hash "$hash" \
         '.platforms[$system][$libc] = {url: $url, hash: $hash}' <<<"$sources")
diff --git a/pkgs/by-name/ap/aptakube/update.sh b/pkgs/by-name/ap/aptakube/update.sh
index 44429f007d3a..89e3ec8c7f08 100755
--- a/pkgs/by-name/ap/aptakube/update.sh
+++ b/pkgs/by-name/ap/aptakube/update.sh
@@ -49,10 +49,7 @@ get_hash() {
       <<<"${release}"
   )"
 
-  nix hash convert \
-    --hash-algo sha256 \
-    --to sri \
-    "${digest#sha256:}"
+  nix-hash --to-sri --type sha256 "${digest#sha256:}"
 }
 
 get_url() {
diff --git a/pkgs/by-name/ba/backrest/update-inlang-plugins.sh b/pkgs/by-name/ba/backrest/update-inlang-plugins.sh
index cf85d67e74ec..41798fd1d014 100755
--- a/pkgs/by-name/ba/backrest/update-inlang-plugins.sh
+++ b/pkgs/by-name/ba/backrest/update-inlang-plugins.sh
@@ -43,7 +43,7 @@ for remote_url in $MODULES; do
     echo "  Pinned to $final_url" >&2
 
     hash=$(nix-prefetch-url "$final_url")
-    sri=$(nix hash convert --hash-algo sha256 --to sri "$hash")
+    sri=$(nix-hash --to-sri --type sha256 "$hash")
 
     # Add to JSON object using jq
     PLUGINS_JSON=$(echo "$PLUGINS_JSON" | jq --arg remote "$remote_url" --arg url "$final_url" --arg hash "$sri" \
diff --git a/pkgs/by-name/be/beekeeper-studio/update.sh b/pkgs/by-name/be/beekeeper-studio/update.sh
index 368a520ec24f..da9d357c33d2 100755
--- a/pkgs/by-name/be/beekeeper-studio/update.sh
+++ b/pkgs/by-name/be/beekeeper-studio/update.sh
@@ -15,6 +15,6 @@ nix-update beekeeper-studio --version "$latestVersion" || true
 
 systems=$(nix eval --json -f . beekeeper-studio.meta.platforms | jq --raw-output '.[]')
 for system in $systems; do
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . beekeeper-studio.src.url --system "$system")))
+    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix eval --raw -f . beekeeper-studio.src.url --system "$system")))
     update-source-version beekeeper-studio $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
 done
diff --git a/pkgs/by-name/bi/bilibili/update.sh b/pkgs/by-name/bi/bilibili/update.sh
index e515f08f6616..6a2bc98d61e3 100755
--- a/pkgs/by-name/bi/bilibili/update.sh
+++ b/pkgs/by-name/bi/bilibili/update.sh
@@ -14,8 +14,8 @@ amd64_hash=$(nix-prefetch-url $amd64_url)
 arm64_hash=$(nix-prefetch-url $arm64_url)
 
 # use friendlier hashes
-amd64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$amd64_hash")
-arm64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$arm64_hash")
+amd64_hash=$(nix-hash --to-sri --type sha256 "$amd64_hash")
+arm64_hash=$(nix-hash --to-sri --type sha256 "$arm64_hash")
 
 cat >sources.nix <<EOF
 # Generated by ./update.sh - do not update manually!
diff --git a/pkgs/by-name/bi/bisq1/update.sh b/pkgs/by-name/bi/bisq1/update.sh
index c162a4e6190b..c45f6626efc4 100755
--- a/pkgs/by-name/bi/bisq1/update.sh
+++ b/pkgs/by-name/bi/bisq1/update.sh
@@ -18,12 +18,12 @@ sig_url="https://github.com/bisq-network/bisq/releases/download/v${version}/Bisq
 # Fetch and compute hashes using nix-prefetch-url and convert to SRI format
 echo "Prefetching .deb package..."
 deb_hash_raw=$(nix-prefetch-url "$deb_url" 2>/dev/null)
-deb_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$deb_hash_raw")
+deb_hash=$(nix-hash --to-sri --type sha256 "$deb_hash_raw")
 echo "  deb hash: $deb_hash"
 
 echo "Prefetching signature..."
 sig_hash_raw=$(nix-prefetch-url "$sig_url" 2>/dev/null)
-sig_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sig_hash_raw")
+sig_hash=$(nix-hash --to-sri --type sha256 "$sig_hash_raw")
 echo "  signature hash: $sig_hash"
 
 # Fetch and compute hashes for public keys (these may not exist in all releases)
@@ -32,7 +32,7 @@ get_key_hash() {
   local url="https://github.com/bisq-network/bisq/releases/download/v${version}/${key_name}.asc"
   local hash_raw
   if hash_raw=$(nix-prefetch-url "$url" 2>/dev/null); then
-    nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$hash_raw"
+    nix-hash --to-sri --type sha256 "$hash_raw"
   else
     echo ""  # Return empty if key doesn't exist
   fi
diff --git a/pkgs/by-name/bo/box-cli/update.sh b/pkgs/by-name/bo/box-cli/update.sh
index 093689c68b3f..96944889a046 100755
--- a/pkgs/by-name/bo/box-cli/update.sh
+++ b/pkgs/by-name/bo/box-cli/update.sh
@@ -43,7 +43,7 @@ for platform in "${!platforms[@]}"; do
     url="https://github.com/${repo}/releases/download/${tag}/${filename}"
     echo "Fetching hash for $platform ($filename)..."
     sha256hash="$(nix-prefetch-url --type sha256 "$url")"
-    hash="$(nix hash convert --to sri --hash-algo sha256 "$sha256hash")"
+    hash="$(nix-hash --to-sri --type sha256 "$sha256hash")"
     jq --arg platform "$platform" \
        --arg filename "$filename" \
        --arg hash "$hash" \
diff --git a/pkgs/by-name/ca/caelestia-shell/update.sh b/pkgs/by-name/ca/caelestia-shell/update.sh
index e400eeac4da7..8cec915883ca 100755
--- a/pkgs/by-name/ca/caelestia-shell/update.sh
+++ b/pkgs/by-name/ca/caelestia-shell/update.sh
@@ -13,7 +13,7 @@ REV="$(curl -sL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/rep
 
 TAR_URL="https://github.com/caelestia-dots/shell/releases/download/v${VERSION}/caelestia-shell-v${VERSION}.tar.gz"
 SHELL_RAW="$(nix-prefetch-url "$TAR_URL" 2>/dev/null | tail -n 1)"
-SHELL_SRI="$(nix hash convert --to sri --hash-algo sha256 "$SHELL_RAW")"
+SHELL_SRI="$(nix-hash --to-sri --type sha256 "$SHELL_RAW")"
 
 M3_REV="$(curl -sL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://raw.githubusercontent.com/caelestia-dots/shell/$REV/flake.lock" | jq -r '.nodes.m3shapes.locked.rev // empty')"
 if [[ -z "$M3_REV" ]]; then
@@ -22,7 +22,7 @@ if [[ -z "$M3_REV" ]]; then
 fi
 
 M3_RAW="$(nix-prefetch-url --unpack "https://github.com/soramanew/m3shapes/archive/$M3_REV.tar.gz" 2>/dev/null | tail -n 1)"
-M3_SRI="$(nix hash convert --to sri --hash-algo sha256 "$M3_RAW")"
+M3_SRI="$(nix-hash --to-sri --type sha256 "$M3_RAW")"
 
 python3 - << PY
 import re
diff --git a/pkgs/by-name/ch/chatgpt-classic/update.sh b/pkgs/by-name/ch/chatgpt-classic/update.sh
index 871a6b4f6685..e425e21c0749 100755
--- a/pkgs/by-name/ch/chatgpt-classic/update.sh
+++ b/pkgs/by-name/ch/chatgpt-classic/update.sh
@@ -8,7 +8,7 @@ XML_DATA=$(curl -s $XML_URL)
 LATEST_VERSION=$(echo "$XML_DATA" | xmllint --xpath '/rss/channel/item[1]/*[local-name()="shortVersionString"]/text()' -)
 DOWNLOAD_URL=$(echo "$XML_DATA" | xmllint --xpath 'string(//item[1]/enclosure/@url)' -)
 
-HASH=$(nix-prefetch-url $DOWNLOAD_URL | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256)
+HASH=$(nix-prefetch-url $DOWNLOAD_URL | xargs nix-hash --to-sri --type sha256)
 
 SOURCE_NIX="$(dirname ${BASH_SOURCE[0]})/source.nix"
 
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index 5269bad10b4b..78351112a067 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -46,8 +46,7 @@ source_hash() {
   if [[ -n "$old_hash" ]]; then
     printf '%s\n' "$old_hash"
   else
-    nix --extra-experimental-features nix-command hash convert \
-      --hash-algo sha256 "$(nix-prefetch-url "$url")"
+    nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url")"
   fi
 }
 
@@ -127,8 +126,7 @@ for entry in \
         | IN("tar.gz", "tar.xz"))' \
     "$work/runtime.json" >/dev/null \
     || { echo "Unsupported primary runtime for $system: $(cat "$work/runtime.json")" >&2; exit 1; }
-  runtime_hash=$(nix --extra-experimental-features nix-command hash convert \
-    --hash-algo sha256 --to sri "$(jq -r '.archiveSha256' "$work/runtime.json")")
+  runtime_hash=$(nix-hash --to-sri --type sha256 "$(jq -r '.archiveSha256' "$work/runtime.json")")
   update_json --arg system "$system" --arg hash "$runtime_hash" --slurpfile runtime "$work/runtime.json" \
     '.[$system].primaryRuntime = {version: $runtime[0].bundleVersion, src: {url: $runtime[0].archiveUrl, hash: $hash}}'
 done
diff --git a/pkgs/by-name/ch/cheat-engine/update.sh b/pkgs/by-name/ch/cheat-engine/update.sh
index 2ab07d9806a4..fe21f4920ed2 100755
--- a/pkgs/by-name/ch/cheat-engine/update.sh
+++ b/pkgs/by-name/ch/cheat-engine/update.sh
@@ -55,7 +55,7 @@ if ! printf '%s' "$page" | grep -qF "$new_url"; then
 fi
 
 raw_new_hash=$(nix-prefetch-url --type sha256 "$new_url" 2>/dev/null)
-new_hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$raw_new_hash")
+new_hash=$(nix-hash --to-sri --type sha256 "$raw_new_hash")
 
 # Replace literally with perl: \Q..\E quotes the search string so the SRI hash
 # and URL (which contain '+', '/', etc.) are matched verbatim, unlike sed -E.
diff --git a/pkgs/by-name/ch/chromium-hsts-preload-list/update.sh b/pkgs/by-name/ch/chromium-hsts-preload-list/update.sh
index 4fa1d3459839..a7fa4c4a9812 100755
--- a/pkgs/by-name/ch/chromium-hsts-preload-list/update.sh
+++ b/pkgs/by-name/ch/chromium-hsts-preload-list/update.sh
@@ -11,7 +11,7 @@ latest_version=$(
 hash=$(
     nix-prefetch-url "https://raw.github.com/chromium/chromium/$latest_version/net/http/transport_security_state_static.json"
 )
-sri_hash=$(nix hash convert --hash-algo sha256 --to sri "$hash")
+sri_hash=$(nix-hash --to-sri --type sha256 "$hash")
 
 cd "$(dirname "$0")/../../../.."
 update-source-version chromium-hsts-preload-list "$latest_version" "$sri_hash"
diff --git a/pkgs/by-name/ci/cider-2/updater.sh b/pkgs/by-name/ci/cider-2/updater.sh
index c24229477e3d..5684964aa63c 100755
--- a/pkgs/by-name/ci/cider-2/updater.sh
+++ b/pkgs/by-name/ci/cider-2/updater.sh
@@ -32,8 +32,8 @@ cd ../../../..
 if [[ "${1-default}" != "--deps-only" ]]; then
   X64_SHA="$(nix-prefetch-url --quiet --type sha256 $X64_DEB_URL)"
   ARM64_SHA="$(nix-prefetch-url --quiet --type sha256 $ARM64_DEB_URL)"
-  X64_SRI=$(nix --experimental-features nix-command hash convert --hash-algo sha256 --to sri "$X64_SHA")
-  ARM64_SRI=$(nix --experimental-features nix-command hash convert --hash-algo sha256 --to sri "$ARM64_SHA")
+  X64_SRI=$(nix-hash --to-sri --type sha256 "$X64_SHA")
+  ARM64_SRI=$(nix-hash --to-sri --type sha256 "$ARM64_SHA")
   update-source-version cider-2 "$NEW_VERSION" "$X64_SRI"  --system=x86_64-linux
   update-source-version cider-2 "$NEW_VERSION" "$ARM64_SRI" --system=aarch64-linux --ignore-same-version
 fi
diff --git a/pkgs/by-name/co/confluent-cli/update.sh b/pkgs/by-name/co/confluent-cli/update.sh
index 402304aa903e..8c2b6b853760 100755
--- a/pkgs/by-name/co/confluent-cli/update.sh
+++ b/pkgs/by-name/co/confluent-cli/update.sh
@@ -25,6 +25,6 @@ for i in \
     "aarch64-linux linux_arm64" \
     "aarch64-darwin darwin_arm64"; do
     set -- $i
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/$latestVersion/confluent_${latestVersion}_$2.tar.gz"))
+    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/$latestVersion/confluent_${latestVersion}_$2.tar.gz"))
     update-source-version confluent-cli $latestVersion $hash --system=$1 --ignore-same-version
 done
diff --git a/pkgs/by-name/cr/crc/update.sh b/pkgs/by-name/cr/crc/update.sh
index 8921955d5fb6..ba0f3ebd4e0b 100755
--- a/pkgs/by-name/cr/crc/update.sh
+++ b/pkgs/by-name/cr/crc/update.sh
@@ -26,7 +26,7 @@ CRC_COMMIT=$(curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
     jq -r "map(select(.name == \"${LATEST_TAG_NAME}\")) | .[0] | .commit.sha")
 
 CRC_GIT_PREFETCH=$(nix-prefetch-url --unpack https://github.com/crc-org/crc/archive/${CRC_COMMIT}.tar.gz)
-CRC_GIT_HASH=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 ${CRC_GIT_PREFETCH})
+CRC_GIT_HASH=$(nix-hash --to-sri --type sha256 ${CRC_GIT_PREFETCH})
 
 FILE_MAKEFILE=${WORKDIR}/Makefile
 curl --silent https://raw.githubusercontent.com/crc-org/crc/${CRC_COMMIT}/Makefile >$FILE_MAKEFILE
diff --git a/pkgs/by-name/cu/curl-impersonate/update.sh b/pkgs/by-name/cu/curl-impersonate/update.sh
index b050c5724fce..75cf82e85c91 100755
--- a/pkgs/by-name/cu/curl-impersonate/update.sh
+++ b/pkgs/by-name/cu/curl-impersonate/update.sh
@@ -44,7 +44,7 @@ getcmakehash() {
     local var="$1" text="$2"
     local hex
     hex="$(getcmakevar "$var" "$text" | sed -e 's/^SHA256=//')"
-    nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hex"
+    nix-hash --to-sri --type sha256 "$hex"
 }
 
 attr="${UPDATE_NIX_ATTR_PATH:-curl-impersonate}"
diff --git a/pkgs/by-name/cy/cypress/update.sh b/pkgs/by-name/cy/cypress/update.sh
index 27a708e85078..e5d4e0b182bf 100755
--- a/pkgs/by-name/cy/cypress/update.sh
+++ b/pkgs/by-name/cy/cypress/update.sh
@@ -25,7 +25,7 @@ update_hash() {
   echo "Fetching hash for $nix_system ($platform)..."
   local hash sri_hash old_hash
   hash=$(nix-prefetch-url --unpack --type sha256 "$url" 2>/dev/null)
-  sri_hash=$(nix hash convert --hash-algo sha256 --to sri "$hash")
+  sri_hash=$(nix-hash --to-sri --type sha256 "$hash")
 
   old_hash=$(sed -n "/${nix_system}/,/hash/s/.*hash = \"\(.*\)\";/\1/p" "$package_nix")
 
diff --git a/pkgs/by-name/db/dbgate/update.sh b/pkgs/by-name/db/dbgate/update.sh
index d37000bac6a1..4f0c7fc924b3 100755
--- a/pkgs/by-name/db/dbgate/update.sh
+++ b/pkgs/by-name/db/dbgate/update.sh
@@ -16,6 +16,6 @@ for system in \
     x86_64-linux \
     aarch64-linux \
     aarch64-darwin; do
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; dbgate.src.url" --system "$system" | tr -d '"')))
+    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; dbgate.src.url" --system "$system" | tr -d '"')))
     update-source-version dbgate $latestVersion $hash --system=$system --ignore-same-version
 done
diff --git a/pkgs/by-name/de/dependabot-cli/update.sh b/pkgs/by-name/de/dependabot-cli/update.sh
index 0ba1bc9ffe5b..becfd614a696 100755
--- a/pkgs/by-name/de/dependabot-cli/update.sh
+++ b/pkgs/by-name/de/dependabot-cli/update.sh
@@ -21,7 +21,7 @@ if [ "$OLD_VERSION" = "$VERSION" ]; then
 fi
 
 SHA256="$(nix-prefetch-url --quiet --unpack https://github.com/dependabot/cli/archive/refs/tags/v${VERSION}.tar.gz)"
-HASH="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$SHA256")"
+HASH="$(nix-hash --to-sri --type sha256 "$SHA256")"
 
 nix-prefetch-docker --json --quiet --final-image-name dependabot-update-job-proxy --final-image-tag "nixpkgs-dependabot-cli-$VERSION" ghcr.io/dependabot/proxy latest > "$temp_dir/dependabot-update-job-proxy.json"
 
diff --git a/pkgs/by-name/el/electron-mail/update.sh b/pkgs/by-name/el/electron-mail/update.sh
index a2c1c4321560..f12da89a3757 100755
--- a/pkgs/by-name/el/electron-mail/update.sh
+++ b/pkgs/by-name/el/electron-mail/update.sh
@@ -19,9 +19,9 @@ echo "updating electron-mail: $currentVersion -> $latestVersion"
 sed -i "s/version = \".*\"/version = \"${latestVersion}\"/" "$ROOT/package.nix"
 
 APPIMAGE_URL="https://github.com/vladimiry/ElectronMail/releases/download/v${latestVersion}/electron-mail-${latestVersion}-linux-x86_64.AppImage"
-APPIMAGE_HASH=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url "$APPIMAGE_URL")")
+APPIMAGE_HASH=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$APPIMAGE_URL")")
 sed -i "/linux-x86_64\.AppImage/,/hash/{s|hash = \".*\"|hash = \"${APPIMAGE_HASH}\"|}" "$ROOT/package.nix"
 
 DMG_URL="https://github.com/vladimiry/ElectronMail/releases/download/v${latestVersion}/electron-mail-${latestVersion}-mac-arm64.dmg"
-DMG_SHA=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url "$DMG_URL")")
+DMG_SHA=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$DMG_URL")")
 sed -i "/mac-arm64\.dmg/,/hash/{s|hash = \".*\"|hash = \"${DMG_SHA}\"|}" "$ROOT/package.nix"
diff --git a/pkgs/by-name/en/envoy-bin/update.sh b/pkgs/by-name/en/envoy-bin/update.sh
index e3b467e95059..1ec410941996 100755
--- a/pkgs/by-name/en/envoy-bin/update.sh
+++ b/pkgs/by-name/en/envoy-bin/update.sh
@@ -14,7 +14,7 @@ fetch_arch() {
   VER="$1"
   ARCH="$2"
   URL="https://github.com/envoyproxy/envoy/releases/download/v${VER}/envoy-${VER}-linux-${ARCH}"
-  nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --type sha256 "$URL")"
+  nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")"
 }
 
 replace_hash() {
diff --git a/pkgs/by-name/fl/fluxcd/update.sh b/pkgs/by-name/fl/fluxcd/update.sh
index 641addedd533..91c78c9fa701 100755
--- a/pkgs/by-name/fl/fluxcd/update.sh
+++ b/pkgs/by-name/fl/fluxcd/update.sh
@@ -20,5 +20,5 @@ VERSION=$(sed -n 's/.*version = "\(.*\)".*/\1/p' "${SCRIPT_DIR}/package.nix" | h
 # This is idempotent and will run regardless of whether nix-update changes the package.nix version
 # note: tag format is assumed to be v${VERSION} which matches the fetchZip in package.nix
 MANIFESTS_SHA256=$(nix-prefetch-url --quiet --unpack "https://github.com/fluxcd/flux2/releases/download/v${VERSION}/manifests.tar.gz")
-MANIFESTS_HASH=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$MANIFESTS_SHA256")
+MANIFESTS_HASH=$(nix-hash --to-sri --type sha256 "$MANIFESTS_SHA256")
 sed -i "s|manifestsHash = \".*\"|manifestsHash = \"${MANIFESTS_HASH}\"|" "${SCRIPT_DIR}/package.nix"
diff --git a/pkgs/by-name/fl/fluxer-bin/update.sh b/pkgs/by-name/fl/fluxer-bin/update.sh
index 4fdc7d20df5f..2facab285207 100755
--- a/pkgs/by-name/fl/fluxer-bin/update.sh
+++ b/pkgs/by-name/fl/fluxer-bin/update.sh
@@ -14,8 +14,7 @@ for system in "${!arch_for[@]}"; do
   latest=$(curl -sSfL "https://pkgs.fluxer.com/desktop/stable/linux/${arch_for[$system]}/latest.json")
 
   current_version=$(jq -er '.version' <<<"$latest")
-  current_hash=$(nix hash convert --hash-algo sha256 --to sri \
-    "$(jq -er '.files.appimage.sha256' <<<"$latest")")
+  current_hash=$(nix-hash --to-sri --type sha256 "$(jq -er '.files.appimage.sha256' <<<"$latest")")
 
   if [[ -n $version && $version != "$current_version" ]]; then
     echo "error: $system published $current_version, expected $version" >&2
diff --git a/pkgs/by-name/fl/fluxer-canary-bin/update.sh b/pkgs/by-name/fl/fluxer-canary-bin/update.sh
index 7a380ceb2c53..7f4f520f57a1 100755
--- a/pkgs/by-name/fl/fluxer-canary-bin/update.sh
+++ b/pkgs/by-name/fl/fluxer-canary-bin/update.sh
@@ -6,7 +6,7 @@ while read -r system arch; do
   latest=$(curl -sSfL "https://pkgs.fluxer.com/desktop/canary/linux/$arch/latest.json")
 
   version=$(jq -r '.version' <<<"$latest")
-  hash=$(nix hash convert --hash-algo sha256 --to sri "$(jq -r '.files.appimage.sha256' <<<"$latest")")
+  hash=$(nix-hash --to-sri --type sha256 "$(jq -r '.files.appimage.sha256' <<<"$latest")")
 
   update-source-version fluxer-canary-bin "$version" "$hash" \
     --system="$system" --ignore-same-version
diff --git a/pkgs/by-name/fo/folia-major/update.sh b/pkgs/by-name/fo/folia-major/update.sh
index 655764d03feb..f2a23c4ca806 100755
--- a/pkgs/by-name/fo/folia-major/update.sh
+++ b/pkgs/by-name/fo/folia-major/update.sh
@@ -14,7 +14,7 @@ nix-update "$attr" --use-github-releases
 src=$(nix-build --no-out-link -A "$attr.src")
 
 to_sri() {
-  nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$1"
+  nix-hash --to-sri --type sha256 "$1"
 }
 
 prefetch_unpack() {
diff --git a/pkgs/by-name/go/google-chrome/update.sh b/pkgs/by-name/go/google-chrome/update.sh
index e4c027a6206b..1854f6a2eb63 100755
--- a/pkgs/by-name/go/google-chrome/update.sh
+++ b/pkgs/by-name/go/google-chrome/update.sh
@@ -44,7 +44,7 @@ update_linux() {
     for arch in amd64 arm64; do
         download_url="https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_${version}-1_${arch}.deb"
         new_hash="$(nix-prefetch-url "$download_url" 2>/dev/null)"
-        new_hashes["$arch"]="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$new_hash")"
+        new_hashes["$arch"]="$(nix-hash --to-sri --type sha256 "$new_hash")"
     done
 
     sed -i "/^  linux = stdenvNoCC.mkDerivation/,/^  });/s/version = \".*\"/version = \"$version\"/" "$DEFAULT_NIX"
@@ -93,8 +93,8 @@ update_darwin() {
     manifest_version="$(echo "$response" | xmllint --xpath "string(//manifest/@version)" -)"
 
     local download_url="$url$pkg"
-    new_hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url "$download_url" 2>/dev/null)")"
-    new_sri_hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$new_hash")"
+    new_hash="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$download_url" 2>/dev/null)")"
+    new_sri_hash="$(nix-hash --to-sri --type sha256 "$new_hash")"
 
     sed -i "/^  darwin = stdenvNoCC.mkDerivation/,/^  });/s/version = \".*\"/version = \"$manifest_version\"/" "$DEFAULT_NIX"
     sed -i "/^  darwin = stdenvNoCC.mkDerivation/,/^  });/s|hash = \".*\"|hash = \"$new_sri_hash\"|" "$DEFAULT_NIX"
diff --git a/pkgs/by-name/gr/grok-bot/update.sh b/pkgs/by-name/gr/grok-bot/update.sh
index ecbec2b03ae1..e9addb0023f9 100755
--- a/pkgs/by-name/gr/grok-bot/update.sh
+++ b/pkgs/by-name/gr/grok-bot/update.sh
@@ -49,7 +49,7 @@ for entry in "${systems[@]}"; do
   fi
 
   hash="$(
-    nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$(
+    nix-hash --to-sri --type sha256 "$(
       nix-prefetch-url "$url"
     )"
   )"
diff --git a/pkgs/by-name/gr/grok-build/update.sh b/pkgs/by-name/gr/grok-build/update.sh
index 5d7553dc2603..1f62901a5bf0 100755
--- a/pkgs/by-name/gr/grok-build/update.sh
+++ b/pkgs/by-name/gr/grok-build/update.sh
@@ -25,7 +25,7 @@ for system in "aarch64-darwin macos-aarch64" "aarch64-linux linux-aarch64" "x86_
 
   url="https://x.ai/cli/grok-${version}-${platform}"
   hash=$(
-    nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$(
+    nix-hash --to-sri --type sha256 "$(
       nix-prefetch-url "${url}"
     )"
   )
diff --git a/pkgs/by-name/ha/hamrs-pro/update.sh b/pkgs/by-name/ha/hamrs-pro/update.sh
index a12439b3a10e..3d9bd6bd46f3 100755
--- a/pkgs/by-name/ha/hamrs-pro/update.sh
+++ b/pkgs/by-name/ha/hamrs-pro/update.sh
@@ -18,6 +18,6 @@ for system in \
     x86_64-linux \
     aarch64-linux \
     aarch64-darwin; do
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; hamrs-pro.src.url" --system "$system" | tr -d '"')))
+    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; hamrs-pro.src.url" --system "$system" | tr -d '"')))
     update-source-version hamrs-pro $latestVersion $hash --system=$system --ignore-same-version
 done
diff --git a/pkgs/by-name/ho/hoppscotch/update.sh b/pkgs/by-name/ho/hoppscotch/update.sh
index ce3a73ceb62c..d18fbd91b180 100755
--- a/pkgs/by-name/ho/hoppscotch/update.sh
+++ b/pkgs/by-name/ho/hoppscotch/update.sh
@@ -18,6 +18,6 @@ update-source-version hoppscotch $latestVersion || true
 for system in \
     x86_64-linux \
     aarch64-darwin; do
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import $BASEDIR {}; hoppscotch.src.url" --system "$system" | tr -d '"')))
+    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import $BASEDIR {}; hoppscotch.src.url" --system "$system" | tr -d '"')))
     (cd $BASEDIR && update-source-version hoppscotch $latestVersion $hash --system=$system --ignore-same-version)
 done
diff --git a/pkgs/by-name/ja/jan/update.sh b/pkgs/by-name/ja/jan/update.sh
index 453ad670202c..d33f92044fba 100755
--- a/pkgs/by-name/ja/jan/update.sh
+++ b/pkgs/by-name/ja/jan/update.sh
@@ -16,9 +16,9 @@ if [[ "$latestVersion" == "$currentVersion" ]]; then
 fi
 
 linuxUrl="https://github.com/janhq/jan/releases/download/v$latestVersion/Jan_${latestVersion}_amd64.AppImage"
-linuxHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url "$linuxUrl")")
+linuxHash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$linuxUrl")")
 update-source-version jan "$latestVersion" "$linuxHash" --system=x86_64-linux --ignore-same-version
 
 darwinUrl="https://github.com/janhq/jan/releases/download/v$latestVersion/jan-mac-universal-${latestVersion}.zip"
-darwinHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url --unpack "$darwinUrl")")
+darwinHash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --unpack "$darwinUrl")")
 update-source-version jan "$latestVersion" "$darwinHash" --system=aarch64-darwin --ignore-same-version
diff --git a/pkgs/by-name/je/jetbrains-toolbox/update.sh b/pkgs/by-name/je/jetbrains-toolbox/update.sh
index 03f58c1829de..3021ab4940fc 100755
--- a/pkgs/by-name/je/jetbrains-toolbox/update.sh
+++ b/pkgs/by-name/je/jetbrains-toolbox/update.sh
@@ -28,6 +28,6 @@ for system in $systems; do
       unpack=""
     fi
     prefetch=$(nix-prefetch-url $unpack "$url")
-    hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $prefetch)
+    hash=$(nix-hash --to-sri --type sha256 $prefetch)
     update-source-version jetbrains-toolbox $latestVersion $hash --system=$system --ignore-same-version
 done
diff --git a/pkgs/by-name/ke/keyguard/update.sh b/pkgs/by-name/ke/keyguard/update.sh
index b7c6bb9a108d..e36c9b3de56b 100755
--- a/pkgs/by-name/ke/keyguard/update.sh
+++ b/pkgs/by-name/ke/keyguard/update.sh
@@ -22,7 +22,7 @@ if [[ "$latestVersion" == "$currentVersion" ]]; then
     exit 0
 fi
 
-hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $(nix-prefetch-url --unpack "https://github.com/AChep/keyguard-app/archive/refs/tags/${latestTag}.tar.gz"))
+hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url --unpack "https://github.com/AChep/keyguard-app/archive/refs/tags/${latestTag}.tar.gz"))
 update-source-version keyguard $latestVersion $hash
 
 sed -i 's/tag = "r[0-9]\+\(\.[0-9]\+\)\?";/tag = "'"$latestTag"'";/g' "$ROOT/package.nix"
diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh b/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh
index 23a6c094a00b..9b8dd415688a 100755
--- a/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh
@@ -37,7 +37,7 @@ get_darwin_hash() {
 
 hex_to_sri() {
     local hex="$1"
-    nix hash convert --to sri --hash-algo sha256 "$hex"
+    nix-hash --to-sri --type sha256 "$hex"
 }
 
 x86_64_linux_hex=$(get_linux_hash "x86_64")
diff --git a/pkgs/by-name/ki/kiro/update.sh b/pkgs/by-name/ki/kiro/update.sh
index 07652514b9c2..3426ad981a2f 100755
--- a/pkgs/by-name/ki/kiro/update.sh
+++ b/pkgs/by-name/ki/kiro/update.sh
@@ -85,7 +85,7 @@ echo "Updating to version: $max_version"
 echo "Calculating hashes..."
 for platform in "${!platform_urls[@]}"; do
     echo "  Calculating hash for $platform..."
-    platform_hashes["$platform"]=$(nix hash convert --hash-algo sha256 "$(nix-prefetch-url "${platform_urls[$platform]}")")
+    platform_hashes["$platform"]=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "${platform_urls[$platform]}")")
 done
 
 # Extract vscode version from the Linux tar.gz archive using nix-prefetch-url
diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/update.sh b/pkgs/by-name/li/librewolf-bin-unwrapped/update.sh
index 2185c5c64b87..46fa11e9b39d 100755
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/update.sh
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/update.sh
@@ -18,6 +18,6 @@ for i in \
     "x86_64-linux linux-x86_64" \
     "aarch64-linux linux-arm64"; do
     set -- $i
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(curl ${CODEBERG_TOKEN:+-H "Authorization: token $CODEBERG_TOKEN"} -sL https://codeberg.org/api/packages/librewolf/generic/librewolf/$latestVersion/librewolf-$latestVersion-$2-package.tar.xz.sha256sum))
+    hash=$(nix-hash --to-sri --type sha256 $(curl ${CODEBERG_TOKEN:+-H "Authorization: token $CODEBERG_TOKEN"} -sL https://codeberg.org/api/packages/librewolf/generic/librewolf/$latestVersion/librewolf-$latestVersion-$2-package.tar.xz.sha256sum))
     update-source-version librewolf-bin-unwrapped $latestVersion $hash --system=$1 --ignore-same-version
 done
diff --git a/pkgs/by-name/li/libtorch-bin/prefetch.sh b/pkgs/by-name/li/libtorch-bin/prefetch.sh
index 9b64e2541396..da2f9d3489e3 100755
--- a/pkgs/by-name/li/libtorch-bin/prefetch.sh
+++ b/pkgs/by-name/li/libtorch-bin/prefetch.sh
@@ -23,7 +23,7 @@ for url_and_key in "${url_and_key_list[@]}"; do
   name=$(echo "$url_and_key" | cut -d' ' -f3)
 
   echo "prefetching ${url}..."
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url --unpack "$url" --name "$name"))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url --unpack "$url" --name "$name"))
 
   echo "    $key = {" >> $hashfile
   echo "      name = \"$name\";" >> $hashfile
diff --git a/pkgs/by-name/lm/lmstudio-bionic/update.sh b/pkgs/by-name/lm/lmstudio-bionic/update.sh
index 8dce847598ec..d86c486a3123 100755
--- a/pkgs/by-name/lm/lmstudio-bionic/update.sh
+++ b/pkgs/by-name/lm/lmstudio-bionic/update.sh
@@ -18,7 +18,7 @@ for system in "${SUPPORTED_SYSTEMS[@]}"; do
 
   url=$(curl -ILs -o /dev/null -w %{url_effective} "https://lmstudio.ai/download/bionic/latest/${platform}")
   version="$(echo "${url}" | cut -d/ -f6)"
-  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$(nix-prefetch-url "${url}")")
+  hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "${url}")")
 
   if update-source-version lmstudio-bionic "${version}" "${hash}" --system="${arch}" --version-key="version_${arch}" \
       2> >(tee /dev/stderr) | grep -q "nothing to do"; then
diff --git a/pkgs/by-name/lm/lmstudio/update.sh b/pkgs/by-name/lm/lmstudio/update.sh
index ed94e0373491..3023f2c8f4a8 100755
--- a/pkgs/by-name/lm/lmstudio/update.sh
+++ b/pkgs/by-name/lm/lmstudio/update.sh
@@ -26,7 +26,7 @@ for system in "${SUPPORTED_SYSTEMS[@]}"; do
     continue
   fi
 
-  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$(nix-prefetch-url "${url}")")
+  hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "${url}")")
 
   # any failure propagates via set -e
   update-source-version lmstudio "${version}" "${hash}" --system="${arch}" --version-key="version_${arch}"
diff --git a/pkgs/by-name/me/meteor/update.sh b/pkgs/by-name/me/meteor/update.sh
index 393cc48f3d5f..5d6caf859084 100755
--- a/pkgs/by-name/me/meteor/update.sh
+++ b/pkgs/by-name/me/meteor/update.sh
@@ -17,6 +17,6 @@ update-source-version meteor $latestVersion
 
 systems=$(nix eval --json -f . meteor.meta.platforms | jq --raw-output '.[]')
 for system in $systems; do
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . meteor.src.url --system "$system")))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix eval --raw -f . meteor.src.url --system "$system")))
   update-source-version meteor $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
 done
diff --git a/pkgs/by-name/mi/microsoft-edge/update.sh b/pkgs/by-name/mi/microsoft-edge/update.sh
index 63d0312f0be5..7244a5bce28f 100755
--- a/pkgs/by-name/mi/microsoft-edge/update.sh
+++ b/pkgs/by-name/mi/microsoft-edge/update.sh
@@ -125,11 +125,7 @@ update_linux() {
     fi
 
     new_hash="$(
-        nix --extra-experimental-features nix-command \
-            hash convert \
-            --hash-algo sha256 \
-            --to sri \
-            "$(nix-prefetch-url "$download_url")"
+        nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$download_url")"
     )"
 
     sed -i \
@@ -165,11 +161,7 @@ update_darwin() {
     fi
 
     new_hash="$(
-        nix --extra-experimental-features nix-command \
-            hash convert \
-            --hash-algo sha256 \
-            --to sri \
-            "$(nix-prefetch-url "$url")"
+        nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url")"
     )"
 
     sed -i \
@@ -239,11 +231,7 @@ update_msedgedriver() {
         url="https://msedgedriver.microsoft.com/${version}/edgedriver_${driver_arch}.zip"
 
         new_hash="$(
-            nix --extra-experimental-features nix-command \
-                hash convert \
-                --hash-algo sha256 \
-                --to sri \
-                "$(nix-prefetch-url --unpack "$url")"
+            nix-hash --to-sri --type sha256 "$(nix-prefetch-url --unpack "$url")"
         )"
 
         hashes["$driver_arch"]="$new_hash"
diff --git a/pkgs/by-name/mo/mochi/update.sh b/pkgs/by-name/mo/mochi/update.sh
index 64c69ee0f4a9..608f6a9c1925 100755
--- a/pkgs/by-name/mo/mochi/update.sh
+++ b/pkgs/by-name/mo/mochi/update.sh
@@ -20,5 +20,5 @@ update-source-version mochi "$latestVersion" --system=x86_64-linux
 # Update hash for aarch64-darwin
 url=$(nix-instantiate --eval --json -E "with import ./. { system = \"aarch64-darwin\"; }; mochi.src.url" | tr -d '"')
 hash=$(nix-prefetch-url "$url")
-sriHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hash")
+sriHash=$(nix-hash --to-sri --type sha256 "$hash")
 update-source-version mochi "$latestVersion" "$sriHash" --system=aarch64-darwin  --ignore-same-version
diff --git a/pkgs/by-name/mo/mojo-bin/update.sh b/pkgs/by-name/mo/mojo-bin/update.sh
index dd298b7cf8ae..a44970300827 100755
--- a/pkgs/by-name/mo/mojo-bin/update.sh
+++ b/pkgs/by-name/mo/mojo-bin/update.sh
@@ -20,7 +20,7 @@ wheel() {
     '.urls[] | select(.filename == $filename) | .url' <<<"$metadata")
   digest=$(jq --exit-status --raw-output --arg filename "$filename" \
     '.urls[] | select(.filename == $filename) | .digests.sha256' <<<"$metadata")
-  hash=$(nix hash convert --hash-algo sha256 --to sri "$digest")
+  hash=$(nix-hash --to-sri --type sha256 "$digest")
 
   jq --null-input --compact-output --arg url "$url" --arg hash "$hash" \
     '{ $url, $hash }'
diff --git a/pkgs/by-name/mo/mongodb-compass/update.sh b/pkgs/by-name/mo/mongodb-compass/update.sh
index 3dcd381d73a3..036c6da896a1 100755
--- a/pkgs/by-name/mo/mongodb-compass/update.sh
+++ b/pkgs/by-name/mo/mongodb-compass/update.sh
@@ -15,6 +15,6 @@ update-source-version mongodb-compass "$latestVersion"
 systems=$(nix eval --json -f . mongodb-compass.meta.platforms | jq -r '.[]')
 for system in $systems; do
   url=$(nix eval --raw -f . mongodb-compass.src.url --system "$system")
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url "$url"))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url "$url"))
   update-source-version mongodb-compass "$latestVersion" "$hash" --system=$system --ignore-same-version --ignore-same-hash
 done
diff --git a/pkgs/by-name/ne/netcoredbg/update.sh b/pkgs/by-name/ne/netcoredbg/update.sh
index 3922e25906df..0eb7316e1052 100755
--- a/pkgs/by-name/ne/netcoredbg/update.sh
+++ b/pkgs/by-name/ne/netcoredbg/update.sh
@@ -17,8 +17,7 @@ setVar() {
 }
 
 prefetchSri() {
-  nix hash convert --hash-algo sha256 --to sri \
-    "$(nix-prefetch-url --unpack --type sha256 "$1" 2>/dev/null)"
+  nix-hash --to-sri --type sha256 "$(nix-prefetch-url --unpack --type sha256 "$1" 2>/dev/null)"
 }
 
 # latestTag <owner/repo> <ref glob> <regex>
diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
index b050164b96eb..ee99f9fda0b9 100755
--- a/pkgs/by-name/ng/ngrok/update.sh
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -45,7 +45,7 @@ latest_version=
 while read -r platform; do
   read -r version url checksum < <(get_download_info "$platform")
 
-  hash="$(nix hash convert --hash-algo sha256 --to sri "$checksum")"
+  hash="$(nix-hash --to-sri --type sha256 "$checksum")"
 
   if [[ -z "$latest_version" ]]; then
     latest_version="$version"
diff --git a/pkgs/by-name/ob/obs-studio/update.sh b/pkgs/by-name/ob/obs-studio/update.sh
index ba06aa7be590..96c47e0daaec 100755
--- a/pkgs/by-name/ob/obs-studio/update.sh
+++ b/pkgs/by-name/ob/obs-studio/update.sh
@@ -21,8 +21,7 @@ systems=(
 
 for entry in "${systems[@]}"; do
   read -r system key name <<<"$entry"
-  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
-    "$(jq -r --arg key "$key" '.hashes[$key]' <<<"$cef")")
+  hash=$(nix-hash --to-sri --type sha256 "$(jq -r --arg key "$key" '.hashes[$key]' <<<"$cef")")
   jq -n --arg system "$system" --arg name "$name" --arg hash "$hash" \
     --argjson revision "$(jq --arg key "$key" '.revision[$key]' <<<"$cef")" \
     '{key: $system, value: {name: $name, revision: $revision, hash: $hash}}'
diff --git a/pkgs/by-name/op/openloco/update.sh b/pkgs/by-name/op/openloco/update.sh
index 62194bb7d3b9..8c6ceeed7cf5 100755
--- a/pkgs/by-name/op/openloco/update.sh
+++ b/pkgs/by-name/op/openloco/update.sh
@@ -27,7 +27,7 @@ echo "Getting new asset versions ..."
 objects_decl=$(gh_curl "$raw/CMakeLists.txt" | rg -A1 'OpenGraphics/releases/download')
 objects_version=$(echo "$objects_decl" | rg -oP '(?<=/download/v)[^/]+')
 objects_hex=$(echo "$objects_decl" | rg -oP 'URL_HASH\s+SHA256=\K[0-9a-f]+')
-objects_sri=$(nix hash convert --hash-algo sha256 --from base16 --to sri "$objects_hex")
+objects_sri=$(nix-hash --to-sri --type sha256 --from)
 echo "objects version: $objects_version | sri: $objects_sri"
 
 sfl_version=$(gh_curl "$raw/thirdparty/CMakeLists.txt" | rg -A2 'slavenf/sfl-library' | rg -oP 'GIT_TAG\s+\K\S+')
@@ -49,7 +49,7 @@ sed -i \
 
 if [[ "$sfl_version" != "$current_sfl_version" ]]; then
   sfl_nix32=$(nix-prefetch-url --unpack "https://github.com/slavenf/sfl-library/archive/refs/tags/${sfl_version}.tar.gz")
-  sfl_sri=$(nix hash convert --hash-algo sha256 --to sri "$sfl_nix32")
+  sfl_sri=$(nix-hash --to-sri --type sha256 "$sfl_nix32")
   current_sfl_sri="$(rg -A4 'sfl-library' "$package_file" | rg -oP 'sha256-[^"]+')"
   echo "sfl sri: $sfl_sri"
   sed -i \
diff --git a/pkgs/by-name/op/openrct2/update.sh b/pkgs/by-name/op/openrct2/update.sh
index 98f7bd8e712e..b953bacde74c 100755
--- a/pkgs/by-name/op/openrct2/update.sh
+++ b/pkgs/by-name/op/openrct2/update.sh
@@ -30,7 +30,7 @@ for asset in "${!version_vars[@]}"; do
   url=$(jq -er --arg a "$asset" '.[$a].url' <<<"$latest_assets")
   hex=$(jq -er --arg a "$asset" '.[$a].sha256' <<<"$latest_assets")
   version=$(sed -E 's|.*/download/v([^/]+)/.*|\1|' <<<"$url")
-  sri=$(nix hash convert --hash-algo sha256 --from base16 --to sri "$hex")
+  sri=$(nix-hash --to-sri --type sha256 --from)
 
   echo "$asset version: $version | sri: $sri"
 
diff --git a/pkgs/by-name/or/oracle-instantclient/update.sh b/pkgs/by-name/or/oracle-instantclient/update.sh
index 92a471efc801..7e1ca8d25fbc 100755
--- a/pkgs/by-name/or/oracle-instantclient/update.sh
+++ b/pkgs/by-name/or/oracle-instantclient/update.sh
@@ -48,7 +48,7 @@ for platform in $(printf '%s\n' "${!platforms[@]}" | sort); do
   for component in "${components[@]}"; do
     componentUrl="$(dirname "$url")/instantclient-${component}-${arch}-${version}.${suffix}"
     hash="$(nix-prefetch-url --type sha256 "$componentUrl")"
-    hash="$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$hash")"
+    hash="$(nix-hash --to-sri --type sha256 "$hash")"
     hashes="$(jq --arg c "$component" --arg h "$hash" '. + {($c): $h}' <<<"$hashes")"
   done
 
diff --git a/pkgs/by-name/or/orbstack/update.sh b/pkgs/by-name/or/orbstack/update.sh
index 582719072a99..33cc33b05fdf 100755
--- a/pkgs/by-name/or/orbstack/update.sh
+++ b/pkgs/by-name/or/orbstack/update.sh
@@ -6,6 +6,6 @@ set -eu -o pipefail
 
 source_url="$(curl -L -I "https://orbstack.dev/download/stable/latest/arm64" | grep -i "location:" | awk '{print $2}' | tr -d '\r')"
 version="$(echo "$source_url" | grep -o '\([0-9]\+\.\)\{2\}[0-9]\+_[0-9]\+' | sed 's/_/-/')"
-hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --type sha256 "$source_url")")
+hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$source_url")")
 
 update-source-version orbstack "$version" "$hash" --ignore-same-version
diff --git a/pkgs/by-name/p3/p3x-onenote/update.sh b/pkgs/by-name/p3/p3x-onenote/update.sh
index 41ea564e1a5e..f0d6dc8e7613 100755
--- a/pkgs/by-name/p3/p3x-onenote/update.sh
+++ b/pkgs/by-name/p3/p3x-onenote/update.sh
@@ -23,7 +23,7 @@ fetch_sri() {
         return $error
     fi
 
-    nix hash convert --hash-algo sha256 --to sri $hash --extra-experimental-features nix-command
+    nix-hash --to-sri --type sha256 $hash
 }
 
 system_plat() {
diff --git a/pkgs/by-name/pa/parula/update.sh b/pkgs/by-name/pa/parula/update.sh
index 7e15e830e283..9f932bb8da69 100755
--- a/pkgs/by-name/pa/parula/update.sh
+++ b/pkgs/by-name/pa/parula/update.sh
@@ -39,6 +39,6 @@ jq -n \
 cp "$WORK_DIR/yarn.lock" "$LOCKFILE"
 
 RAW_HASH="$(prefetch-yarn-deps "$LOCKFILE")"
-SRI_HASH="$(nix hash convert --hash-algo sha256 --to sri "$RAW_HASH")"
+SRI_HASH="$(nix-hash --to-sri --type sha256 "$RAW_HASH")"
 
 sed -i "/yarnLock = \.\/yarn.lock;/{n;s|hash = \".*\";|hash = \"$SRI_HASH\";|}" "$PKG_NIX"
diff --git a/pkgs/by-name/pe/perses/update.sh b/pkgs/by-name/pe/perses/update.sh
index 68e4ec1fc08b..7f7003b0a9c5 100755
--- a/pkgs/by-name/pe/perses/update.sh
+++ b/pkgs/by-name/pe/perses/update.sh
@@ -23,7 +23,7 @@ src="$(nix-build -A "${UPDATE_NIX_ATTR_PATH}".src --no-out-link)"
     echo "    url = \"${url}\";"
 
     hash="$(nix-prefetch-url "${url}" --name "${UPDATE_NIX_PNAME}-${name,,}-${version}.tar.gz")"
-    hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "${hash}")"
+    hash="$(nix-hash --to-sri --type sha256 "${hash}")"
 
     echo "    hash = \"${hash}\";"
 
diff --git a/pkgs/by-name/pg/pgsql-tools/update.sh b/pkgs/by-name/pg/pgsql-tools/update.sh
index f6932338bd7f..755441fd2e84 100644
--- a/pkgs/by-name/pg/pgsql-tools/update.sh
+++ b/pkgs/by-name/pg/pgsql-tools/update.sh
@@ -27,6 +27,6 @@ for system in "${!platforms[@]}"; do
   url="https://github.com/microsoft/pgsql-tools/releases/download/v${latestVersion}/${filename}"
 
   echo "Updating hash for $system..."
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url "$url"))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url "$url"))
   update-source-version pgsql-tools "$latestVersion" "$hash" --system="$system" --ignore-same-version --ignore-same-hash
 done
diff --git a/pkgs/by-name/ph/phoenixd/update.sh b/pkgs/by-name/ph/phoenixd/update.sh
index 4c051abfede3..a4cd67d6f1c3 100755
--- a/pkgs/by-name/ph/phoenixd/update.sh
+++ b/pkgs/by-name/ph/phoenixd/update.sh
@@ -18,6 +18,6 @@ fi
 for system in \
     aarch64-linux \
     aarch64-darwin; do
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; phoenixd.src.url" --system "$system" | tr -d '"')))
+    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; phoenixd.src.url" --system "$system" | tr -d '"')))
     update-source-version phoenixd $latestVersion $hash --system=$system --ignore-same-version
 done
diff --git a/pkgs/by-name/pl/plezy/update.sh b/pkgs/by-name/pl/plezy/update.sh
index 6cba0df4c373..f25436ecc071 100755
--- a/pkgs/by-name/pl/plezy/update.sh
+++ b/pkgs/by-name/pl/plezy/update.sh
@@ -19,11 +19,11 @@ echo "updating plezy: $currentVersion -> $latestVersion"
 sed -i "s/version = \".*\"/version = \"${latestVersion}\"/" "$ROOT/package.nix"
 
 GIT_SRC_URL="https://github.com/edde746/plezy/archive/refs/tags/${latestVersion}.tar.gz"
-GIT_SRC_SHA=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url --unpack "$GIT_SRC_URL")")
+GIT_SRC_SHA=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --unpack "$GIT_SRC_URL")")
 sed -i "/fetchFromGitHub/,/hash/{s|hash = \".*\"|hash = \"${GIT_SRC_SHA}\"|}" "$ROOT/package.nix"
 
 DMG_URL="https://github.com/edde746/plezy/releases/download/${latestVersion}/plezy-macos.dmg"
-DMG_SHA=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url "$DMG_URL")")
+DMG_SHA=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$DMG_URL")")
 sed -i "/plezy-macos.dmg/,/hash/{s|hash = \".*\"|hash = \"${DMG_SHA}\"|}" "$ROOT/package.nix"
 
 curl --fail --silent --location "https://raw.githubusercontent.com/edde746/plezy/${latestVersion}/pubspec.lock" \
diff --git a/pkgs/by-name/po/pokemmo/update.sh b/pkgs/by-name/po/pokemmo/update.sh
index 1185a3e5fd96..03a16efeafea 100755
--- a/pkgs/by-name/po/pokemmo/update.sh
+++ b/pkgs/by-name/po/pokemmo/update.sh
@@ -51,13 +51,11 @@ if [ "$zip_revision" != "$revision" ]; then
   exit 1
 fi
 
-zip_hash="$(nix --extra-experimental-features nix-command hash convert \
-  --hash-algo sha256 --to sri "$zip_hash")"
+zip_hash="$(nix-hash --to-sri --type sha256 "$zip_hash")"
 
 dmg_hash="$(nix-prefetch-url --quiet \
   "https://dl.pokemmo.com/PokeMMO-v${launcher_version}.dmg")"
-dmg_hash="$(nix --extra-experimental-features nix-command hash convert \
-  --hash-algo sha256 --to sri "$dmg_hash")"
+dmg_hash="$(nix-hash --to-sri --type sha256 "$dmg_hash")"
 
 sed -i \
   -e "s|  version = \"[0-9][0-9]*\";|  version = \"$revision\";|" \
diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/update.sh b/pkgs/by-name/pr/protoc-gen-grpc-java/update.sh
index f9fd21ff09b0..cd590c92c7d0 100755
--- a/pkgs/by-name/pr/protoc-gen-grpc-java/update.sh
+++ b/pkgs/by-name/pr/protoc-gen-grpc-java/update.sh
@@ -29,7 +29,7 @@ echo "  version = \"${version}\";" >>"${DATA_FILE}"
 echo '  hashes = {' >>"${DATA_FILE}"
 for arch in "${ARCHS[@]}"; do
   url="https://repo1.maven.org/maven2/io/grpc/protoc-gen-grpc-java/${version}/protoc-gen-grpc-java-${version}-${arch}.exe"
-  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url "${url}")")
+  hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "${url}")")
   echo "    ${arch} = \"${hash}\";" >>"${DATA_FILE}"
 done
 echo '  };' >>"${DATA_FILE}"
diff --git a/pkgs/by-name/qq/qq/update.sh b/pkgs/by-name/qq/qq/update.sh
index 7740c8304f85..19f6aa643899 100755
--- a/pkgs/by-name/qq/qq/update.sh
+++ b/pkgs/by-name/qq/qq/update.sh
@@ -23,7 +23,7 @@ darwin_url=$(jq -r .downloadUrl <<< "$darwin_payload")
 darwin_hash=$(nix-prefetch-url "$(sign_url "$darwin_url")")
 
 # use friendlier hashes
-darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$darwin_hash")
+darwin_hash=$(nix-hash --to-sri --type sha256 "$darwin_hash")
 
 # linux
 
@@ -37,8 +37,8 @@ linux_aarch64_hash=$(nix-prefetch-url "$(sign_url "$linux_aarch64_url")")
 linux_x86_64_hash=$(nix-prefetch-url "$(sign_url "$linux_x86_64_url")")
 
 # use friendlier hashes
-linux_aarch64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$linux_aarch64_hash")
-linux_x86_64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$linux_x86_64_hash")
+linux_aarch64_hash=$(nix-hash --to-sri --type sha256 "$linux_aarch64_hash")
+linux_x86_64_hash=$(nix-hash --to-sri --type sha256 "$linux_x86_64_hash")
 
 jq -n \
   --arg darwin_version "$darwin_version" \
diff --git a/pkgs/by-name/ra/raindrop/update.sh b/pkgs/by-name/ra/raindrop/update.sh
index 6f5e517a438c..2d3876e5a37d 100755
--- a/pkgs/by-name/ra/raindrop/update.sh
+++ b/pkgs/by-name/ra/raindrop/update.sh
@@ -17,7 +17,7 @@ prefetch() {
   this="$(nix-prefetch-url --unpack --print-path --type sha256 "$1" 2>/dev/null)"
   hash="$(head -1 <<< "$this")"
   path="$(tail -1 <<< "$this")"
-  nix hash convert --hash-algo sha256 "$hash"
+  nix-hash --to-sri --type sha256 "$hash"
   prefetch-npm-deps "${path}/package-lock.json" 2>/dev/null | tail -1
 }
 
diff --git a/pkgs/by-name/ra/ramalama/tests/update-mlx-model-files.sh b/pkgs/by-name/ra/ramalama/tests/update-mlx-model-files.sh
index f703adf63b13..09d910cdb5ec 100755
--- a/pkgs/by-name/ra/ramalama/tests/update-mlx-model-files.sh
+++ b/pkgs/by-name/ra/ramalama/tests/update-mlx-model-files.sh
@@ -29,7 +29,7 @@ trap 'rm -f "$files_json"' EXIT
 while IFS= read -r name; do
     url="$base_url/$name"
     hash32="$(nix-prefetch-url "$url")"
-    hash="$(nix hash convert --hash-algo sha256 --to sri "$hash32")"
+    hash="$(nix-hash --to-sri --type sha256 "$hash32")"
 
     jq --null-input \
       --arg name "$name" \
diff --git a/pkgs/by-name/re/reaper/updater.sh b/pkgs/by-name/re/reaper/updater.sh
index 50832c27d2fa..16ea3ed07b8c 100755
--- a/pkgs/by-name/re/reaper/updater.sh
+++ b/pkgs/by-name/re/reaper/updater.sh
@@ -8,14 +8,14 @@ reaper_ver=$(curl -Ls https://www.reaper.fm/download.php | grep -o 'Version [0-9
 function set_hash_for_linux() {
   local arch=$1
   pkg_hash=$(nix-prefetch-url https://www.reaper.fm/files/${reaper_ver%.*}.x/reaper${reaper_ver/./}_linux_$arch.tar.xz)
-  pkg_hash=$(nix --extra-experimental-features nix-command hash convert "sha256:$pkg_hash")
+  pkg_hash=$(nix-hash --to-sri --type sha256 "$pkg_hash")
   update-source-version reaper "${reaper_ver}" "$pkg_hash" --system=$arch-linux --ignore-same-version
 }
 
 function set_hash_for_darwin() {
   local arch=$1
   pkg_hash=$(nix-prefetch-url https://www.reaper.fm/files/${reaper_ver%.*}.x/reaper${reaper_ver/./}_universal.dmg)
-  pkg_hash=$(nix --extra-experimental-features nix-command hash convert "sha256:$pkg_hash")
+  pkg_hash=$(nix-hash --to-sri --type sha256 "$pkg_hash")
   update-source-version reaper "${reaper_ver}" "$pkg_hash" --system=$arch-darwin --ignore-same-version
 }
 
diff --git a/pkgs/by-name/sa/sapling/update.sh b/pkgs/by-name/sa/sapling/update.sh
index 9911bf49ce59..f07d5bdbc797 100755
--- a/pkgs/by-name/sa/sapling/update.sh
+++ b/pkgs/by-name/sa/sapling/update.sh
@@ -94,5 +94,5 @@ sed -i -e '/src = fetchFromGitHub {/,/}/{s|hash = "[^"]*";|hash = "'"$src_hash"'
 # Compute yarn offline cache hash without building
 yarn_lock="$source_dir/addons/yarn.lock"
 yarn_hash_raw="$(prefetch-yarn-deps "$yarn_lock")"
-yarn_hash_sri="$(nix hash convert --hash-algo sha256 --to sri "$yarn_hash_raw")"
+yarn_hash_sri="$(nix-hash --to-sri --type sha256 "$yarn_hash_raw")"
 sed -i -e '/yarnOfflineCache = fetchYarnDeps {/,/};/{s|sha256 = "[^"]*";|sha256 = "'"$yarn_hash_sri"'";|}' "$pkgfile"
diff --git a/pkgs/by-name/sa/saw-tools/update.sh b/pkgs/by-name/sa/saw-tools/update.sh
index 2d64cbbac007..a6053d5bad6d 100755
--- a/pkgs/by-name/sa/saw-tools/update.sh
+++ b/pkgs/by-name/sa/saw-tools/update.sh
@@ -13,8 +13,8 @@ x86_64_linux_url="https://github.com/GaloisInc/saw-script/releases/download/v${v
 aarch64_darwin_hash=$(nix-prefetch-url "$aarch64_darwin_url")
 x86_64_linux_hash=$(nix-prefetch-url "$x86_64_linux_url")
 
-aarch64_darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$aarch64_darwin_hash")
-x86_64_linux_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$x86_64_linux_hash")
+aarch64_darwin_hash=$(nix-hash --to-sri --type sha256 "$aarch64_darwin_hash")
+x86_64_linux_hash=$(nix-hash --to-sri --type sha256 "$x86_64_linux_hash")
 
 sed -i "s/version = \".*\"/version = \"${version}\"/" package.nix
 
diff --git a/pkgs/by-name/sc/screendrop/update.sh b/pkgs/by-name/sc/screendrop/update.sh
index bb0a54698796..d9b16a0736d7 100755
--- a/pkgs/by-name/sc/screendrop/update.sh
+++ b/pkgs/by-name/sc/screendrop/update.sh
@@ -37,7 +37,7 @@ fi
 
 url="https://github.com/${repo}/releases/download/${tag}/${filename}"
 sha256hash="$(nix-prefetch-url --type sha256 "$url")"
-hash="$(nix hash convert --to sri --hash-algo sha256 "$sha256hash")"
+hash="$(nix-hash --to-sri --type sha256 "$sha256hash")"
 
 sources_tmp="$(mktemp)"
 jq -n --arg v "$version" --arg t "$tag" '{version: $v, tag: $t, platforms: {}}' > "$sources_tmp"
diff --git a/pkgs/by-name/si/simple-binary-encoding/update.sh b/pkgs/by-name/si/simple-binary-encoding/update.sh
index af9a0050f021..db4f687dcaab 100755
--- a/pkgs/by-name/si/simple-binary-encoding/update.sh
+++ b/pkgs/by-name/si/simple-binary-encoding/update.sh
@@ -17,7 +17,7 @@ if [[ "$latestVersion" == "$currentVersion" ]]; then
     exit 0
 fi
 
-hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url --unpack "https://github.com/aeron-io/simple-binary-encoding/archive/refs/tags/${latestTag}.tar.gz")")
+hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --unpack "https://github.com/aeron-io/simple-binary-encoding/archive/refs/tags/${latestTag}.tar.gz")")
 update-source-version simple-binary-encoding "$latestVersion" "$hash"
 
 "$(nix-build -A simple-binary-encoding.mitmCache.updateScript)"
diff --git a/pkgs/by-name/sl/slack/update.sh b/pkgs/by-name/sl/slack/update.sh
index 1001f3e1c32a..48a9e5c98986 100755
--- a/pkgs/by-name/sl/slack/update.sh
+++ b/pkgs/by-name/sl/slack/update.sh
@@ -19,8 +19,8 @@ x86_64_linux_hash=$(nix-prefetch-url "$x86_64_linux_url")
 
 # use friendlier hashes
 
-aarch64_darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$aarch64_darwin_hash")
-x86_64_linux_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$x86_64_linux_hash")
+aarch64_darwin_hash=$(nix-hash --to-sri --type sha256 "$aarch64_darwin_hash")
+x86_64_linux_hash=$(nix-hash --to-sri --type sha256 "$x86_64_linux_hash")
 
 cat >sources.nix <<EOF
 # Generated by ./update.sh - do not update manually!
diff --git a/pkgs/by-name/sn/snipaste/update.sh b/pkgs/by-name/sn/snipaste/update.sh
index 7bc6dbadf47f..f06237beb844 100755
--- a/pkgs/by-name/sn/snipaste/update.sh
+++ b/pkgs/by-name/sn/snipaste/update.sh
@@ -22,8 +22,8 @@ mac_url="https://download.snipaste.com/archives/Snipaste-${mac_version}.dmg"
 linux_hash=$(nix-prefetch-url "$linux_url")
 mac_hash=$(nix-prefetch-url "$mac_url")
 
-linux_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$linux_hash")
-mac_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$mac_hash")
+linux_hash=$(nix-hash --to-sri --type sha256 "$linux_hash")
+mac_hash=$(nix-hash --to-sri --type sha256 "$mac_hash")
 
 cat >sources.nix <<EOF
 # Generated by ./update.sh - do not update manually!
diff --git a/pkgs/by-name/so/soundsource/update.sh b/pkgs/by-name/so/soundsource/update.sh
index 0be80d6720a5..2c88d17ad877 100755
--- a/pkgs/by-name/so/soundsource/update.sh
+++ b/pkgs/by-name/so/soundsource/update.sh
@@ -45,8 +45,7 @@ echo "$attr: snapshot = $snapshotUrl"
 prefetch=$(nix-prefetch-url --unpack --print-path "$snapshotUrl")
 rawHash=$(echo "$prefetch" | head -n1)
 storePath=$(echo "$prefetch" | tail -n1)
-hash=$(nix --extra-experimental-features nix-command hash convert \
-  --hash-algo sha256 --to sri "$rawHash")
+hash=$(nix-hash --to-sri --type sha256 "$rawHash")
 
 # Verify the archived build is really $latest
 zipVersion=$(grep -A1 CFBundleShortVersionString "$storePath/Contents/Info.plist" \
diff --git a/pkgs/by-name/sp/sprite/update.sh b/pkgs/by-name/sp/sprite/update.sh
index 402c4c71a2b3..b4564c07a9ad 100755
--- a/pkgs/by-name/sp/sprite/update.sh
+++ b/pkgs/by-name/sp/sprite/update.sh
@@ -15,7 +15,7 @@ getHash()
 
     url="https://sprites.dev/dl/client/$version/sprite-$platform"
     hash=$(nix-prefetch-url --type sha256 "$url") || return
-    nix hash convert --hash-algo sha256 --to sri "$hash"
+    nix-hash --to-sri --type sha256 "$hash"
 }
 
 currentVersion=$(nix-instantiate --eval -E "with import ./. {}; sprite.version" | tr -d '"')
diff --git a/pkgs/by-name/st/stockfish/update.bash b/pkgs/by-name/st/stockfish/update.bash
index 3d2aaabcd9a0..d53bf88e0637 100644
--- a/pkgs/by-name/st/stockfish/update.bash
+++ b/pkgs/by-name/st/stockfish/update.bash
@@ -1,7 +1,7 @@
 new_src="$(nix-build --attr "pkgs.$PNAME.src" --no-out-link)"
 new_nnue_file="$(grep --perl-regexp --only-matching 'EvalFileDefaultName "\Knn-(\w+).nnue' "$new_src/src/evaluate.h")"
 new_nnue_hash="$(
-    nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$(
+    nix-hash --to-sri --type sha256 "$(
         nix-prefetch-url --type sha256 "https://tests.stockfishchess.org/api/nn/$new_nnue_file"
     )"
 )"
diff --git a/pkgs/by-name/su/sudachidict/update.sh b/pkgs/by-name/su/sudachidict/update.sh
index df4d47ed7422..93703bf685fc 100755
--- a/pkgs/by-name/su/sudachidict/update.sh
+++ b/pkgs/by-name/su/sudachidict/update.sh
@@ -17,7 +17,7 @@ for TYPE in "${DICT_TYPES[@]}"; do
   URL="https://github.com/$ORG/$REPO/releases/download/v$VERSION/sudachi-dictionary-$VERSION-$TYPE.zip"
 
   PLAIN_HASH=$(nix-prefetch-url --type sha256 "$URL" --unpack)
-  HASH=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$PLAIN_HASH")
+  HASH=$(nix-hash --to-sri --type sha256 "$PLAIN_HASH")
 
   sed -i -E "/(${TYPE} = fetchzip \{|^ *url = .*${TYPE}\.zip\";\$)/,/^ *hash = / s|hash = \"[^\"]*\"|hash = \"$HASH\"|" package.nix
 done
diff --git a/pkgs/by-name/sw/swiftlint/update.sh b/pkgs/by-name/sw/swiftlint/update.sh
index 6cfec190556e..49dbbbed5e9b 100755
--- a/pkgs/by-name/sw/swiftlint/update.sh
+++ b/pkgs/by-name/sw/swiftlint/update.sh
@@ -30,7 +30,7 @@ for platform in "${!platforms[@]}"; do
     url="https://github.com/realm/SwiftLint/releases/download/${version}/${filename}"
     echo "Fetching hash for $platform ($filename)..."
     sha256hash="$(nix-prefetch-url --type sha256 "$url")"
-    hash="$(nix hash convert --to sri --hash-algo sha256 "$sha256hash")"
+    hash="$(nix-hash --to-sri --type sha256 "$sha256hash")"
     jq --arg platform "$platform" \
        --arg filename "$filename" \
        --arg hash "$hash" \
diff --git a/pkgs/by-name/ti/ticktick/update.sh b/pkgs/by-name/ti/ticktick/update.sh
index 1bc18c7a0bfa..3663b65228f0 100755
--- a/pkgs/by-name/ti/ticktick/update.sh
+++ b/pkgs/by-name/ti/ticktick/update.sh
@@ -9,8 +9,7 @@ download_url() {
 }
 
 source_hash() {
-  nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
-    "$(nix-prefetch-url "$1")"
+  nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$1")"
 }
 
 x64_url=$(download_url x64)
diff --git a/pkgs/by-name/ti/tidal/update.sh b/pkgs/by-name/ti/tidal/update.sh
index 09b2e993e445..b85cb661d320 100755
--- a/pkgs/by-name/ti/tidal/update.sh
+++ b/pkgs/by-name/ti/tidal/update.sh
@@ -46,8 +46,8 @@ update_macos() {
     archived_x86_64_url=$(curl -s -I -L -o /dev/null "$archive_url/$x86_64_url" -w '%{url_effective}')
     archived_aarch64_url=$(curl -s -I -L -o /dev/null "$archive_url/$aarch64_url" -w '%{url_effective}')
 
-    aarch64_hash=$(nix-prefetch-url "$archived_aarch64_url" --type sha256 | xargs nix hash convert --hash-algo sha256 --to sri)
-    x86_64_hash=$(nix-prefetch-url "$archived_x86_64_url" --type sha256 | xargs nix hash convert --hash-algo sha256 --to sri)
+    aarch64_hash=$(nix-prefetch-url "$archived_aarch64_url" --type sha256 | xargs nix-hash --to-sri --type sha256)
+    x86_64_hash=$(nix-prefetch-url "$archived_x86_64_url" --type sha256 | xargs nix-hash --to-sri --type sha256)
 
     sed --regexp-extended \
       -e 's/version\s*=\s*".*"\s*;/version = "'"${upstream_version}"'";/' \
diff --git a/pkgs/by-name/ti/tinycast/update.sh b/pkgs/by-name/ti/tinycast/update.sh
index 4f766b85a1db..698c0a9a26fb 100755
--- a/pkgs/by-name/ti/tinycast/update.sh
+++ b/pkgs/by-name/ti/tinycast/update.sh
@@ -33,7 +33,7 @@ if [[ -z "$asset_url" || "$asset_url" == "null" ]]; then
 fi
 
 sha256hash="$(nix-prefetch-url --type sha256 "$asset_url")"
-hash="$(nix hash convert --to sri --hash-algo sha256 "$sha256hash")"
+hash="$(nix-hash --to-sri --type sha256 "$sha256hash")"
 
 jq -n \
   --arg version "$version" \
diff --git a/pkgs/by-name/to/todoist-electron/update.sh b/pkgs/by-name/to/todoist-electron/update.sh
index fe5afc3034d9..00ecc9e6a9a3 100644
--- a/pkgs/by-name/to/todoist-electron/update.sh
+++ b/pkgs/by-name/to/todoist-electron/update.sh
@@ -11,7 +11,7 @@ for i in x86_64 arm64
 do
     current_url=$(echo $base_url | sed "s/x86_64/$i/")
     url+=($current_url)
-    hash+=("$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $(nix-prefetch-url $current_url))")
+    hash+=("$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $current_url))")
 done
 
 cat >sources.nix <<EOF
diff --git a/pkgs/by-name/tu/tuple/update.sh b/pkgs/by-name/tu/tuple/update.sh
index f96f46b6ffcb..c80582173ccc 100755
--- a/pkgs/by-name/tu/tuple/update.sh
+++ b/pkgs/by-name/tu/tuple/update.sh
@@ -47,9 +47,9 @@ x86_64_linux_hash=$(nix-prefetch-url "${X86_64_LINUX_URL}" --name "tuple-${X86_6
 
 # use friendlier hashes
 
-darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "${darwin_hash}")
-aarch64_linux_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "${aarch64_linux_hash}")
-x86_64_linux_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "${x86_64_linux_hash}")
+darwin_hash=$(nix-hash --to-sri --type sha256 "${darwin_hash}")
+aarch64_linux_hash=$(nix-hash --to-sri --type sha256 "${aarch64_linux_hash}")
+x86_64_linux_hash=$(nix-hash --to-sri --type sha256 "${x86_64_linux_hash}")
 
 cat >sources.nix <<EOF
 # Generated by ./update.sh - do not update manually!
diff --git a/pkgs/by-name/tu/tutanota-desktop/update.sh b/pkgs/by-name/tu/tutanota-desktop/update.sh
index 428d04d4335f..218e38911e8d 100755
--- a/pkgs/by-name/tu/tutanota-desktop/update.sh
+++ b/pkgs/by-name/tu/tutanota-desktop/update.sh
@@ -22,10 +22,8 @@ fi
 
 base="https://github.com/$repo/releases/download/$tagPrefix$version"
 
-linuxHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
-  "$(nix-prefetch-url "$base/tutanota-desktop-linux.AppImage")")
+linuxHash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$base/tutanota-desktop-linux.AppImage")")
 update-source-version tutanota-desktop "$version" "$linuxHash" --system=x86_64-linux --source-key=passthru.sources.linux --ignore-same-version
 
-darwinHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
-  "$(nix-prefetch-url "$base/tutanota-desktop-mac.dmg")")
+darwinHash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$base/tutanota-desktop-mac.dmg")")
 update-source-version tutanota-desktop "$version" "$darwinHash" --system=aarch64-darwin --ignore-same-version
diff --git a/pkgs/by-name/um/umple/update.sh b/pkgs/by-name/um/umple/update.sh
index b55b84c6eb29..4a786a6b05fb 100755
--- a/pkgs/by-name/um/umple/update.sh
+++ b/pkgs/by-name/um/umple/update.sh
@@ -39,8 +39,7 @@ if [[ -z "$umpleName" ]]; then
 fi
 
 umpleUrl="https://github.com/umple/umple/releases/download/$latestTag/$umpleName"
-umpleHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 \
-  "$(nix-prefetch-url "$umpleUrl")")
+umpleHash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$umpleUrl")")
 
 # Save version info.
 # Note that the Nix package version is directly inlined so that nixpkgs-update
diff --git a/pkgs/by-name/un/unison-ucm/update.sh b/pkgs/by-name/un/unison-ucm/update.sh
index 365866f1766c..2defb0c7ee2b 100755
--- a/pkgs/by-name/un/unison-ucm/update.sh
+++ b/pkgs/by-name/un/unison-ucm/update.sh
@@ -38,7 +38,7 @@ for platform in "${!platforms[@]}"; do
 
     echo "Prefetching $url for $platform..."
     hash=$(nix-prefetch-url "$url" --type sha256)
-    sri_hash=$(nix hash convert --hash-algo sha256 --to sri "$hash")
+    sri_hash=$(nix-hash --to-sri --type sha256 "$hash")
 
     # Replace the hash for the specific platform
     # We look for the platform key, then the next hash line
diff --git a/pkgs/by-name/wa/wasmer/update.sh b/pkgs/by-name/wa/wasmer/update.sh
index ef789b9bf286..a8e0aad598dd 100644
--- a/pkgs/by-name/wa/wasmer/update.sh
+++ b/pkgs/by-name/wa/wasmer/update.sh
@@ -65,7 +65,7 @@ for asset in "${assets[@]}"; do
     and update the v8Hashes keys and the assetName mapping in $pkg to match,
     then re-run this script."
   fi
-  hash=$(nix hash convert --hash-algo sha256 --to sri "$raw") \
+  hash=$(nix-hash --to-sri --type sha256 "$raw") \
     || die "failed to convert hash for $asset ($raw)"
   echo "  $asset -> $hash"
   sed -i "s|\"$asset\" = \"[^\"]*\"|\"$asset\" = \"$hash\"|" "$pkg"
diff --git a/pkgs/by-name/we/wechat-uos/update.sh b/pkgs/by-name/we/wechat-uos/update.sh
index 00a0abb9f5f2..2ca93ef8442c 100755
--- a/pkgs/by-name/we/wechat-uos/update.sh
+++ b/pkgs/by-name/we/wechat-uos/update.sh
@@ -39,7 +39,7 @@ do
         }
     }
     ')
-    hash+=("$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $sha256sum)")
+    hash+=("$(nix-hash --to-sri --type sha256 $sha256sum)")
     url+=("https://pro-store-packages.uniontech.com/appstore/pool/appstore/c/com.tencent.wechat/com.tencent.wechat_"$version"_"$i".deb")
 done
 
diff --git a/pkgs/by-name/wp/wpsoffice-cn/update.sh b/pkgs/by-name/wp/wpsoffice-cn/update.sh
index 01262d71561b..a024cea74055 100755
--- a/pkgs/by-name/wp/wpsoffice-cn/update.sh
+++ b/pkgs/by-name/wp/wpsoffice-cn/update.sh
@@ -25,8 +25,8 @@ linux_amd64_md5hash=($(printf '%s' "$SECURITY_KEY${linux_amd64_url#$prefix}$time
 linux_amd64_hash=$(nix-prefetch-url --name "wpsoffice-cn-$linux_version.deb" "$linux_amd64_url?t=$timestamp10&k=$linux_amd64_md5hash")
 darwin_arm64_hash=$(nix-prefetch-url --name "wpsoffice-cn-$darwin_version.dmg" "$darwin_arm64_url")
 
-linux_amd64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$linux_amd64_hash")
-darwin_arm64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$darwin_arm64_hash")
+linux_amd64_hash=$(nix-hash --to-sri --type sha256 "$linux_amd64_hash")
+darwin_arm64_hash=$(nix-hash --to-sri --type sha256 "$darwin_arm64_hash")
 
 cat > sources.nix << EOF
 # Generated by ./update.sh - do not update manually!
diff --git a/pkgs/by-name/xu/xunlei-uos/update.sh b/pkgs/by-name/xu/xunlei-uos/update.sh
index b0aa254c0c0c..5835c4b04298 100755
--- a/pkgs/by-name/xu/xunlei-uos/update.sh
+++ b/pkgs/by-name/xu/xunlei-uos/update.sh
@@ -44,7 +44,7 @@ do
     }
     ')
     url+=("https://archive2.kylinos.cn/DEB/KYLIN_DEB/pool/all/com.xunlei.download_"$version"_"$i".deb")
-    hash+=("$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url "${url[-1]}")")")
+    hash+=("$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "${url[-1]}")")")
 done
 
 cat >sources.nix <<EOF
diff --git a/pkgs/by-name/ya/yandex-music/update.sh b/pkgs/by-name/ya/yandex-music/update.sh
index 1a8d5e555528..11ce54b53954 100755
--- a/pkgs/by-name/ya/yandex-music/update.sh
+++ b/pkgs/by-name/ya/yandex-music/update.sh
@@ -11,7 +11,7 @@ version="$(
 update-source-version yandex-music "$version" --system=x86_64-linux
 
 darwin_url="https://desktop.app.music.yandex.net/stable/Yandex_Music_universal_${version}.dmg"
-darwin_hash="$(nix hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url --type sha256 "$darwin_url")")"
+darwin_hash="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$darwin_url")")"
 
 sed -i "/darwinSrc = fetchurl {/,/};/ s|hash = \".*\";|hash = \"${darwin_hash}\";|" \
   pkgs/by-name/ya/yandex-music/package.nix
diff --git a/pkgs/development/compilers/dart/update.sh b/pkgs/development/compilers/dart/update.sh
index 68404d78345f..ab88ea3e4771 100755
--- a/pkgs/development/compilers/dart/update.sh
+++ b/pkgs/development/compilers/dart/update.sh
@@ -16,6 +16,6 @@ update-source-version dart-bin $latestVersion --file=$MY_PATH/default.nix
 
 systems=$(nix eval --json -f . dart-bin.meta.platforms | jq --raw-output '.[]')
 for system in $systems; do
-  hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . dart-bin.src.url --system "$system")))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix eval --raw -f . dart-bin.src.url --system "$system")))
   update-source-version dart-bin $latestVersion $hash --file=$MY_PATH/default.nix --system=$system --ignore-same-version --ignore-same-hash
 done
diff --git a/pkgs/development/compilers/dotnet/binary/update.sh b/pkgs/development/compilers/dotnet/binary/update.sh
index b1320ac545e8..e64b989f813c 100755
--- a/pkgs/development/compilers/dotnet/binary/update.sh
+++ b/pkgs/development/compilers/dotnet/binary/update.sh
@@ -43,7 +43,7 @@ platform_sources () {
 
     [[ -z "$url" || -z "$hash" ]] && continue
 
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
+    hash=$(nix-hash --to-sri --type sha512 "$hash")
 
     echo "      $rid = {
         url = \"$url\";
@@ -73,7 +73,7 @@ generate_package_list() {
     if hash=$(curl -s --head "$url" -o /dev/null -w '%header{x-ms-meta-sha512}') && [[ -n "$hash" ]]; then
       # Undocumented fast path for nuget.org
       # https://github.com/NuGet/NuGetGallery/issues/9433#issuecomment-1472286080
-      hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
+      hash=$(nix-hash --to-sri --type sha512 "$hash")
     elif {
       catalog_url=$(curl -sL --compressed "${nuget_registration_base_url}${pkg,,}/${version,,}.json" | jq -r ".catalogEntry") && [[ -n "$catalog_url" ]] &&
         catalog=$(curl -sL "$catalog_url") && [[ -n "$catalog" ]] &&
@@ -85,7 +85,7 @@ generate_package_list() {
     elif hash=$(nix-prefetch-url "$url" --type sha512); then
       # Fallback to downloading and hashing locally
       echo "Failed to fetch hash from nuget for $url, falling back to downloading locally" >&2
-      hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
+      hash=$(nix-hash --to-sri --type sha512 "$hash")
     else
       echo "Failed to fetch hash for $url" >&2
       exit 1
diff --git a/pkgs/development/interpreters/python/cpython/docs/generate.sh b/pkgs/development/interpreters/python/cpython/docs/generate.sh
index 179714d06567..b44383c164d8 100755
--- a/pkgs/development/interpreters/python/cpython/docs/generate.sh
+++ b/pkgs/development/interpreters/python/cpython/docs/generate.sh
@@ -50,7 +50,7 @@ EOF
         echo "Generating ${outfile}"
         url=$(echo -n $URL |sed -e "s,VERSION,${version},g" -e "s,TYPE,${type},")
         sha=$(nix-prefetch-url ${url} ${hash})
-        sha=$(nix hash convert --from nix32 --to sri --hash-algo sha256 "$sha")
+        sha=$(nix-hash --to-sri --type sha256 "$sha")
 
 
         sed -e "s,VERSION,${version}," \
diff --git a/pkgs/development/ocaml-modules/elpi/update.sh b/pkgs/development/ocaml-modules/elpi/update.sh
index 3f6cf03b9292..9ca20edb712c 100755
--- a/pkgs/development/ocaml-modules/elpi/update.sh
+++ b/pkgs/development/ocaml-modules/elpi/update.sh
@@ -24,7 +24,7 @@ versionCommit=$(curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
     jq -r "map(select(.name == \"v$latestVersion\")) | .[0] | .commit.sha")
 
 ELPI_GIT_PREFETCH=$(nix-prefetch-url --unpack https://github.com/LPCIC/elpi/archive/${versionCommit}.tar.gz)
-ELPI_GIT_HASH=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 ${ELPI_GIT_PREFETCH})
+ELPI_GIT_HASH=$(nix-hash --to-sri --type sha256 ${ELPI_GIT_PREFETCH})
 
 # We register the new version
 sed "/fetched = coqPackages.metaFetch {/a\\    release.\"$latestVersion\".sha256 = \"$ELPI_GIT_HASH\";" -i default.nix
diff --git a/pkgs/development/python-modules/jaxlib/prefetch.sh b/pkgs/development/python-modules/jaxlib/prefetch.sh
index 5269e569fdfb..ffeae5615135 100755
--- a/pkgs/development/python-modules/jaxlib/prefetch.sh
+++ b/pkgs/development/python-modules/jaxlib/prefetch.sh
@@ -6,7 +6,7 @@ prefetch() {
   url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
   echo "$url"
   sha256=$(nix-prefetch-url "$url")
-  nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256"
+  nix-hash --to-sri --type sha256 "$sha256"
   echo
 }
 
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
index 4d0093435706..cb79353ac11a 100755
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/prefetch.sh
@@ -21,7 +21,7 @@ prefetch() {
   url=$(echo "$url" | sed "s/nvidia_cutlass_dsl_libs_base/nvidia_cutlass_dsl_libs_$3/g")
 
   sha256=$(nix-prefetch-url "$url")
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256")
+  hash=$(nix-hash --to-sri --type sha256 "$sha256")
 
   echo -e "  cp${1} = \"${hash}\";" >>$outfile
   echo
@@ -45,5 +45,5 @@ version=$(NIX_PATH=.. nix-instantiate --eval -E \
   "(import <nixpkgs> { }).python3Packages.${pname}.version" | jq -r)
 sha256=$(nix-prefetch-url \
   "https://files.pythonhosted.org/packages/py3/n/nvidia_cutlass_dsl_libs_core/nvidia_cutlass_dsl_libs_core-${version}-py3-none-any.whl")
-hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256")
+hash=$(nix-hash --to-sri --type sha256 "$sha256")
 echo "core = \"${hash}\";" >>$outfile
diff --git a/pkgs/development/python-modules/paddlepaddle/update.sh b/pkgs/development/python-modules/paddlepaddle/update.sh
index 8c53b67c11e7..a2ffe7819fa3 100755
--- a/pkgs/development/python-modules/paddlepaddle/update.sh
+++ b/pkgs/development/python-modules/paddlepaddle/update.sh
@@ -10,14 +10,14 @@ latestVersion=$(nix eval --raw --file . python313Packages.paddlepaddle.version)
 systems=$(nix eval --json -f . python313Packages.paddlepaddle.meta.platforms | jq --raw-output '.[]')
 for system in $systems; do
     for pythonPackages in "python313Packages" "python312Packages"; do
-        hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw --file . $pythonPackages.paddlepaddle.src.url --system "$system")))
+        hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix eval --raw --file . $pythonPackages.paddlepaddle.src.url --system "$system")))
         update-source-version $pythonPackages.paddlepaddle $latestVersion $hash --file=pkgs/development/python-modules/paddlepaddle/sources.nix --system=$system --ignore-same-version --ignore-same-hash
     done
 done
 
 for cuda in "12_9" "13_0"; do
     for pythonPackages in "python313Packages" "python312Packages"; do
-        hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw --file . pkgsCuda.cudaPackages_${cuda}.pkgs.$pythonPackages.paddlepaddle.src.url --system x86_64-linux)))
+        hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix eval --raw --file . pkgsCuda.cudaPackages_${cuda}.pkgs.$pythonPackages.paddlepaddle.src.url --system x86_64-linux)))
         update-source-version pkgsCuda.cudaPackages_${cuda}.pkgs.$pythonPackages.paddlepaddle $latestVersion $hash --file=pkgs/development/python-modules/paddlepaddle/sources.nix --system=x86_64-linux --ignore-same-version --ignore-same-hash
     done
 done
diff --git a/pkgs/development/python-modules/ray/prefetch.sh b/pkgs/development/python-modules/ray/prefetch.sh
index ed164464f856..db051e88ac50 100755
--- a/pkgs/development/python-modules/ray/prefetch.sh
+++ b/pkgs/development/python-modules/ray/prefetch.sh
@@ -13,7 +13,7 @@ prefetch() {
   url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
 
   sha256=$(nix-prefetch-url "$url")
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256")
+  hash=$(nix-hash --to-sri --type sha256 "$sha256")
 
   echo -e "  cp${1} = \"${hash}\";" >>$outfile
   echo
diff --git a/pkgs/development/python-modules/torch/bin/prefetch.sh b/pkgs/development/python-modules/torch/bin/prefetch.sh
index 8d58292d493c..24b5a54eece7 100755
--- a/pkgs/development/python-modules/torch/bin/prefetch.sh
+++ b/pkgs/development/python-modules/torch/bin/prefetch.sh
@@ -34,7 +34,7 @@ for url_and_key in "${url_and_key_list[@]}"; do
   name=$(echo "$url_and_key" | cut -d' ' -f3)
 
   echo "prefetching ${url}..."
-  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 $(nix-prefetch-url "$url" --name "$name"))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url "$url" --name "$name"))
 
   echo "    $key = {" >>$hashfile
   echo "      name = \"$name\";" >>$hashfile
diff --git a/pkgs/development/python-modules/torchaudio/prefetch.sh b/pkgs/development/python-modules/torchaudio/prefetch.sh
index ee76faf5545e..e81b3e50b4a5 100755
--- a/pkgs/development/python-modules/torchaudio/prefetch.sh
+++ b/pkgs/development/python-modules/torchaudio/prefetch.sh
@@ -25,7 +25,7 @@ for url_and_key in "${url_and_key_list[@]}"; do
   name=$(echo "$url_and_key" | cut -d' ' -f3)
 
   echo "prefetching ${url}..."
-  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 $(nix-prefetch-url "$url" --name "$name"))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url "$url" --name "$name"))
 
   echo "    $key = {" >>$hashfile
   echo "      name = \"$name\";" >>$hashfile
diff --git a/pkgs/development/python-modules/torchvision/prefetch.sh b/pkgs/development/python-modules/torchvision/prefetch.sh
index 095f25b01940..d35ddb858ae1 100755
--- a/pkgs/development/python-modules/torchvision/prefetch.sh
+++ b/pkgs/development/python-modules/torchvision/prefetch.sh
@@ -24,7 +24,7 @@ for url_and_key in "${url_and_key_list[@]}"; do
   name=$(echo "$url_and_key" | cut -d' ' -f3)
 
   echo "prefetching ${url}..."
-  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 $(nix-prefetch-url "$url" --name "$name"))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url "$url" --name "$name"))
 
   echo "    $key = {" >>$hashfile
   echo "      name = \"$name\";" >>$hashfile
diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/update.sh b/pkgs/development/python-modules/tree-sitter-language-pack/update.sh
index 9949108e7c92..ca3e37af440c 100755
--- a/pkgs/development/python-modules/tree-sitter-language-pack/update.sh
+++ b/pkgs/development/python-modules/tree-sitter-language-pack/update.sh
@@ -30,7 +30,7 @@ prefetch_sri() {
   local url="$1"
   local hash
   hash="$(nix-prefetch-url --type sha256 "$url")"
-  nix hash convert --hash-algo sha256 --to sri "$hash"
+  nix-hash --to-sri --type sha256 "$hash"
 }
 
 version="${1:-$(latest_version)}"
diff --git a/pkgs/development/python-modules/triton/prefetch.sh b/pkgs/development/python-modules/triton/prefetch.sh
index 8a5f4d429541..ba9f2d8471f2 100755
--- a/pkgs/development/python-modules/triton/prefetch.sh
+++ b/pkgs/development/python-modules/triton/prefetch.sh
@@ -27,7 +27,7 @@ for url_and_key in "${url_and_key_list[@]}"; do
   name=$(echo "$url_and_key" | cut -d' ' -f3)
 
   echo "prefetching ${url}..."
-  hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 $(nix-prefetch-url "$url" --name "$name"))
+  hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url "$url" --name "$name"))
 
   echo "    $key = {" >>$hashfile
   echo "      name = \"$name\";" >>$hashfile
diff --git a/pkgs/development/python-modules/types-aiobotocore/update.sh b/pkgs/development/python-modules/types-aiobotocore/update.sh
index 263a741754a7..f194f6871955 100755
--- a/pkgs/development/python-modules/types-aiobotocore/update.sh
+++ b/pkgs/development/python-modules/types-aiobotocore/update.sh
@@ -364,7 +364,7 @@ for package in "${packages[@]}"; do
 
   url="https://pypi.io/packages/source/t/${package}/${package//-/_}-${version}.tar.gz"
   hash=$(nix-prefetch-url --type sha256 $url)
-  sri_hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $hash)"
+  sri_hash="$(nix-hash --to-sri --type sha256 $hash)"
   package_short="${package#types-aiobotocore-}"
 
   awk -i inplace -v pkg="$package" -v pkg_short="$package_short" -v ver="$version" -v hash="$sri_hash" '
diff --git a/pkgs/servers/apache-kafka/update.sh b/pkgs/servers/apache-kafka/update.sh
index 37fd33e5ae6d..8f60bae20d04 100755
--- a/pkgs/servers/apache-kafka/update.sh
+++ b/pkgs/servers/apache-kafka/update.sh
@@ -57,7 +57,7 @@ if [[ -z "$new_hash" ]]; then
   echoerr "Error: failed to fetch hash for $tarball_url"
   exit 1
 fi
-new_hash=$(nix hash convert --hash-algo sha256 --to sri "$new_hash")
+new_hash=$(nix-hash --to-sri --type sha256 "$new_hash")
 
 echoerr "New hash: $new_hash"
 sed -i -E "s|(hash = \").*(\";)|\1$new_hash\2|" "$fname"
diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
index 914372e6a170..816c51e72332 100755
--- a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
+++ b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
@@ -26,7 +26,7 @@ build_package() {
     # Some packages only have an MD5 hash. Download them to compute SHA-256.
     hash="$(nix-prefetch-url --type sha256 --name "$plugin_name" "$url")" || return
   fi
-  hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hash")" || return
+  hash="$(nix-hash --to-sri --type sha256 "$hash")" || return
   url="$(jq --compact-output --null-input --arg url "$url" '$url')" || return
   printf '\n[packages.%s]\nhash = "%s"\nurl = %s\n' "$package" "$hash" "$url"
 }
