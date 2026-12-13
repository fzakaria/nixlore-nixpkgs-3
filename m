From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] treewide: replace experimental 'nix hash to-sri' with 'nix-hash'
Date: Sun, 13 Dec 2026 18:48:44 +0000
Message-ID: <601967.patch.c69abc4876eb@nixpkgs.nixlore.dev>
In-Reply-To: <601967@nixpkgs.nixlore.dev>
References: <601967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601967/commits/c69abc4876eb9301a2150972945fc9d70c120aca
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Some command lines don't even specify the
  --extra-experimental-features option, so they fail out of the box.
* The `nix hash to-sri` form has been deprecated already:
  $ nix --extra-experimental-features nix-command hash to-sri
  warning: The old format conversion subcommands of `nix hash` were deprecated in favor of `nix hash convert`.
* Some references to 'nix hash to-sri' remain, e.g. in Nix and Python
  files, as I struggled with automated patching of bash commands in
  non-bash files.

Patch made with:

$ ast-grep scan --update-all --rule <(cat <<'EOF'
id: nix-hash-to-sri-1
language: bash
rule:
  any:
    - pattern: nix hash to-sri --type $ALGO $HASH
    - pattern: nix $EXP_FEAT $VAL hash to-sri --type $ALGO $HASH
constraints:
  ALGO:
    regex: '(sha256|sha512|md5)'
fix: nix-hash --to-sri --type $ALGO $HASH
---
id: nix-hash-to-sri-2
language: bash
rule:
  any:
    - pattern: nix hash to-sri $HASH_ARG
    - pattern: nix $EXP_FEAT $VAL hash to-sri $HASH_ARG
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
EOF
)
---
 pkgs/applications/editors/android-studio/update.sh     |  2 +-
 pkgs/applications/emulators/wine/update-lib.sh         |  2 +-
 .../networking/cluster/rke2/update-script.sh           |  2 +-
 pkgs/by-name/an/anydesk/update.sh                      | 10 ++++------
 pkgs/by-name/bo/boundary/update.sh                     |  2 +-
 pkgs/by-name/co/coder/update.sh                        |  2 +-
 pkgs/by-name/cu/cudatext/update.sh                     |  4 ++--
 pkgs/by-name/er/erlang-language-platform/update.sh     |  2 +-
 pkgs/by-name/et/etcd_3_5/update.sh                     |  2 +-
 pkgs/by-name/et/etcd_3_6/update.sh                     |  2 +-
 pkgs/by-name/fi/fishnet/update.bash                    |  2 +-
 pkgs/by-name/in/infisical/update.sh                    |  2 +-
 pkgs/by-name/om/ombi/update.sh                         |  2 +-
 pkgs/by-name/pl/platformsh/update.sh                   |  6 +++---
 pkgs/by-name/re/readarr/update.sh                      |  2 +-
 pkgs/by-name/ry/ryubing/updater.sh                     |  2 +-
 pkgs/by-name/sw/swt/update.sh                          |  2 +-
 pkgs/by-name/sy/synology-drive-client/update.sh        |  2 +-
 pkgs/by-name/ta/tailwindcss_3/update.sh                |  2 +-
 pkgs/by-name/ta/tandoor-recipes/update.sh              |  2 +-
 pkgs/by-name/tr/tracecompass/update.sh                 |  2 +-
 pkgs/by-name/tr/tradingview/update.sh                  |  2 +-
 pkgs/by-name/ty/typesense/update.sh                    |  2 +-
 pkgs/by-name/va/vault-bin/update-bin.sh                |  2 +-
 pkgs/by-name/vi/vicinae/update.sh                      |  4 ++--
 pkgs/by-name/vi/vivaldi/update-vivaldi.sh              |  2 +-
 pkgs/by-name/xv/xvfb-run/update.sh                     |  2 +-
 .../python-modules/aliyun-python-sdk/update.sh         |  2 +-
 pkgs/development/python-modules/frida-python/update.sh |  2 +-
 .../python-modules/huaweicloudsdk/update.sh            |  2 +-
 pkgs/development/python-modules/mypy-boto3/update.sh   |  2 +-
 31 files changed, 38 insertions(+), 40 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
index 6e76d68e16f7..e1f2ae58fe87 100755
--- a/pkgs/applications/editors/android-studio/update.sh
+++ b/pkgs/applications/editors/android-studio/update.sh
@@ -63,7 +63,7 @@ updateChannel() {
         fi
 
         local latestSri
-        latestSri="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$latestHash")"
+        latestSri="$(nix-hash --to-sri --type sha256 "$latestHash")"
         local localUrl
         localUrl="$(nix --extra-experimental-features nix-command eval --system "$system" --json --file . androidStudioPackages."${channel}".unwrapped.src.drvAttrs.urls | jq -r '.[0]')"
         local localHash
diff --git a/pkgs/applications/emulators/wine/update-lib.sh b/pkgs/applications/emulators/wine/update-lib.sh
index addcb6d8c91e..bfd7839bcbc1 100644
--- a/pkgs/applications/emulators/wine/update-lib.sh
+++ b/pkgs/applications/emulators/wine/update-lib.sh
@@ -28,7 +28,7 @@ get_latest_lib_version() {
 }
 
 to_sri() {
-    nix --extra-experimental-features nix-command hash to-sri --type sha256 "$1"
+    nix-hash --to-sri --type sha256 "$1"
 }
 
 autobump() {
diff --git a/pkgs/applications/networking/cluster/rke2/update-script.sh b/pkgs/applications/networking/cluster/rke2/update-script.sh
index 60df9b4f428c..ade66945f2ba 100755
--- a/pkgs/applications/networking/cluster/rke2/update-script.sh
+++ b/pkgs/applications/networking/cluster/rke2/update-script.sh
@@ -21,7 +21,7 @@ RKE2_VERSION=${LATEST_TAG_NAME/v/}
 RKE2_COMMIT=$(curl -sS --fail "https://api.github.com/repos/rancher/rke2/git/refs/tags/${LATEST_TAG_NAME}" | yq '.object.sha')
 
 PREFETCH_META=$(nix-prefetch-url --unpack --print-path "https://github.com/rancher/rke2/archive/refs/tags/${LATEST_TAG_NAME}.tar.gz")
-STORE_HASH="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 ${PREFETCH_META%%$'\n'*})"
+STORE_HASH="$(nix-hash --to-sri --type sha256 ${PREFETCH_META%%$'\n'*})"
 STORE_PATH="${PREFETCH_META##*$'\n'}"
 
 cd ${STORE_PATH}
diff --git a/pkgs/by-name/an/anydesk/update.sh b/pkgs/by-name/an/anydesk/update.sh
index 166540cf7b8b..3d09a73c3949 100755
--- a/pkgs/by-name/an/anydesk/update.sh
+++ b/pkgs/by-name/an/anydesk/update.sh
@@ -20,13 +20,11 @@ fi
 
 echo "Updating anydesk: $old_version -> $new_version"
 
-hash_amd64=$(nix hash to-sri --type sha256 \
-  "$(nix-prefetch-url --type sha256 \
-    "https://download.anydesk.com/linux/anydesk-${new_version}-amd64.tar.gz")")
+hash_amd64=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 \
+  "https://download.anydesk.com/linux/anydesk-${new_version}-amd64.tar.gz")")
 
-hash_arm64=$(nix hash to-sri --type sha256 \
-  "$(nix-prefetch-url --type sha256 \
-    "https://download.anydesk.com/rpi/anydesk-${new_version}-arm64.tar.gz")")
+hash_arm64=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 \
+  "https://download.anydesk.com/rpi/anydesk-${new_version}-arm64.tar.gz")")
 
 cat > "$directory/pin.json" << EOF
 {
diff --git a/pkgs/by-name/bo/boundary/update.sh b/pkgs/by-name/bo/boundary/update.sh
index a163881d604c..3b6fb0dd8563 100644
--- a/pkgs/by-name/bo/boundary/update.sh
+++ b/pkgs/by-name/bo/boundary/update.sh
@@ -15,7 +15,7 @@ function calc_hash () {
     local arch=$2
     url="https://releases.hashicorp.com/boundary/${version}/boundary_${version}_${arch}.zip"
     zip_hash=$(nix-prefetch-url --unpack $url)
-    nix --extra-experimental-features nix-command hash to-sri --type sha256 "$zip_hash"
+    nix-hash --to-sri --type sha256 "$zip_hash"
 }
 
 replace_sha() {
diff --git a/pkgs/by-name/co/coder/update.sh b/pkgs/by-name/co/coder/update.sh
index 65a4dd6fcc84..93ed6c35cb58 100755
--- a/pkgs/by-name/co/coder/update.sh
+++ b/pkgs/by-name/co/coder/update.sh
@@ -31,7 +31,7 @@ update_version_and_hashes() {
 
         # Fetch the new hash using nix-prefetch-url
         local NEW_HASH=$(nix-prefetch-url --type sha256 $URL)
-        local SRI_HASH=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $NEW_HASH)
+        local SRI_HASH=$(nix-hash --to-sri --type sha256 $NEW_HASH)
 
         # Update the Nix file with the new hash, using '#' as delimiter and preserving indentation
         sed -i "/${channel} = {/,/};/{
diff --git a/pkgs/by-name/cu/cudatext/update.sh b/pkgs/by-name/cu/cudatext/update.sh
index eb5eb43c46fa..fca90b904b39 100755
--- a/pkgs/by-name/cu/cudatext/update.sh
+++ b/pkgs/by-name/cu/cudatext/update.sh
@@ -17,7 +17,7 @@ echo "New version: $version"
 
 url="https://github.com/Alexey-T/CudaText/archive/refs/tags/${version}.tar.gz"
 hash=$(nix-prefetch-url --quiet --unpack --type sha256 $url)
-sriHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)
+sriHash=$(nix-hash --to-sri --type sha256 $hash)
 
 sed -i "s#version = \".*\"#version = \"$version\"#" package.nix
 sed -i "s#hash = \".*\"#hash = \"$sriHash\"#" package.nix
@@ -27,7 +27,7 @@ while IFS=$'\t' read repo owner rev; do
   if [ "$latest" != "$rev" ]; then
     url="https://github.com/${owner}/${repo}/archive/refs/tags/${latest}.tar.gz"
     hash=$(nix-prefetch-url --quiet --unpack --type sha256 $url)
-    sriHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)
+    sriHash=$(nix-hash --to-sri --type sha256 $hash)
     jq ".\"${repo}\".rev = \"${latest}\" | .\"${repo}\".hash = \"${sriHash}\"" deps.json | sponge deps.json
   fi
 done <<< $(jq -r 'to_entries[]|[.key,.value.owner,.value.rev]|@tsv' deps.json)
diff --git a/pkgs/by-name/er/erlang-language-platform/update.sh b/pkgs/by-name/er/erlang-language-platform/update.sh
index 15176933476e..cef9d75f9b71 100755
--- a/pkgs/by-name/er/erlang-language-platform/update.sh
+++ b/pkgs/by-name/er/erlang-language-platform/update.sh
@@ -23,7 +23,7 @@ for release in $releases; do
   IFS=: read -r name url <<< "$release"
   hash_name=$(echo "$name" | sed 's/.tar.gz$//')
   hash_prefetched=$(nix-prefetch-url --type sha256 "$url")
-  hash_sri=$(nix hash to-sri --type sha256 "$hash_prefetched")
+  hash_sri=$(nix-hash --to-sri --type sha256 "$hash_prefetched")
   echo "$hash_name" "$hash_sri"
 done |
   jq -sR 'rtrimstr("\n") | split("\n") | map(split(" ") | {(.[0]): .[1]}) | add' > "$HASHES_FILE"
diff --git a/pkgs/by-name/et/etcd_3_5/update.sh b/pkgs/by-name/et/etcd_3_5/update.sh
index 7cc2632205fb..d58e80d092ee 100755
--- a/pkgs/by-name/et/etcd_3_5/update.sh
+++ b/pkgs/by-name/et/etcd_3_5/update.sh
@@ -27,7 +27,7 @@ OLD_VERSION="$(nix-instantiate --eval -E "with import $NIXPKGS_PATH {}; \
 if [ ! "$OLD_VERSION" = "$LATEST_VERSION" ]; then
     echo "Attempting to update etcd from $OLD_VERSION to $LATEST_VERSION"
     ETCD_SRC_HASH=$(nix-prefetch-url --quiet --unpack https://github.com/etcd-io/etcd/archive/refs/tags/${LATEST_TAG}.tar.gz)
-    ETCD_SRC_HASH=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $ETCD_SRC_HASH)
+    ETCD_SRC_HASH=$(nix-hash --to-sri --type sha256 $ETCD_SRC_HASH)
 
     setKV () {
         sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" "$ETCD_PATH/package.nix"
diff --git a/pkgs/by-name/et/etcd_3_6/update.sh b/pkgs/by-name/et/etcd_3_6/update.sh
index 8bcc05d986ca..f2d55874659d 100755
--- a/pkgs/by-name/et/etcd_3_6/update.sh
+++ b/pkgs/by-name/et/etcd_3_6/update.sh
@@ -27,7 +27,7 @@ OLD_VERSION="$(nix-instantiate --eval -E "with import $NIXPKGS_PATH {}; \
 if [ ! "$OLD_VERSION" = "$LATEST_VERSION" ]; then
     echo "Attempting to update etcd from $OLD_VERSION to $LATEST_VERSION"
     ETCD_SRC_HASH=$(nix-prefetch-url --quiet --unpack https://github.com/etcd-io/etcd/archive/refs/tags/${LATEST_TAG}.tar.gz)
-    ETCD_SRC_HASH=$(nix hash to-sri --type sha256 $ETCD_SRC_HASH)
+    ETCD_SRC_HASH=$(nix-hash --to-sri --type sha256 $ETCD_SRC_HASH)
 
     setKV () {
         sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" "$ETCD_PATH/package.nix"
diff --git a/pkgs/by-name/fi/fishnet/update.bash b/pkgs/by-name/fi/fishnet/update.bash
index b8890a0d4887..7eeb8330d513 100644
--- a/pkgs/by-name/fi/fishnet/update.bash
+++ b/pkgs/by-name/fi/fishnet/update.bash
@@ -14,7 +14,7 @@ new_nnue_file="$(
         grep --perl-regexp --only-matching 'EvalFileDefaultName "\Knn-(\w+).nnue'
 )"
 new_nnue_hash="$(
-    nix --extra-experimental-features nix-command hash to-sri --type sha256 "$(
+    nix-hash --to-sri --type sha256 "$(
         nix-prefetch-url --type sha256 "https://tests.stockfishchess.org/api/nn/${new_nnue_file}"
     )"
 )"
diff --git a/pkgs/by-name/in/infisical/update.sh b/pkgs/by-name/in/infisical/update.sh
index 5fa9e92a6be3..bf052bb308e1 100755
--- a/pkgs/by-name/in/infisical/update.sh
+++ b/pkgs/by-name/in/infisical/update.sh
@@ -23,7 +23,7 @@ printf "{ \"_comment\": \"@generated by pkgs/by-name/in/infisical/update.sh\"\n"
 for arch in "${ARCHS[@]}"; do
     IFS=: read -r arch_name arch_target <<< "$arch"
     sha256hash="$(nix-prefetch-url --type sha256 "https://github.com/Infisical/cli/releases/download/v${VERSION}/cli_${VERSION}_${arch_target}.tar.gz")"
-    srihash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$sha256hash")"
+    srihash="$(nix-hash --to-sri --type sha256 "$sha256hash")"
     echo ", \"$arch_name\": \"$srihash\"" >> "$HFILE"
 done
 echo "}" >> "$HFILE"
diff --git a/pkgs/by-name/om/ombi/update.sh b/pkgs/by-name/om/ombi/update.sh
index 0a32e9b423cc..50f2e89de312 100755
--- a/pkgs/by-name/om/ombi/update.sh
+++ b/pkgs/by-name/om/ombi/update.sh
@@ -15,7 +15,7 @@ updateHash()
 
     url="https://github.com/Ombi-app/Ombi/releases/download/v$version/$os-$arch.tar.gz"
     hash=$(nix-prefetch-url --type sha256 $url)
-    sriHash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)"
+    sriHash="$(nix-hash --to-sri --type sha256 $hash)"
 
     sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "$dirname/default.nix"
 }
diff --git a/pkgs/by-name/pl/platformsh/update.sh b/pkgs/by-name/pl/platformsh/update.sh
index 6da4fddd5ffe..a805036ae01d 100755
--- a/pkgs/by-name/pl/platformsh/update.sh
+++ b/pkgs/by-name/pl/platformsh/update.sh
@@ -10,9 +10,9 @@ version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
 linux_arm64_url=https://github.com/platformsh/cli/releases/download/$version/platform_${version}_linux_arm64.tar.gz
 linux_amd64_url=https://github.com/platformsh/cli/releases/download/$version/platform_${version}_linux_amd64.tar.gz
 darwin_all_url=https://github.com/platformsh/cli/releases/download/$version/platform_${version}_darwin_all.tar.gz
-linux_arm64_hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $(nix-prefetch-url --type sha256 "$linux_arm64_url"))
-linux_amd64_hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $(nix-prefetch-url --type sha256 "$linux_amd64_url"))
-darwin_all_hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $(nix-prefetch-url --type sha256 "$darwin_all_url"))
+linux_arm64_hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url --type sha256 "$linux_arm64_url"))
+linux_amd64_hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url --type sha256 "$linux_amd64_url"))
+darwin_all_hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url --type sha256 "$darwin_all_url"))
 jq -n \
     --arg version "$version" \
     --arg darwin_all_hash "$darwin_all_hash" \
diff --git a/pkgs/by-name/re/readarr/update.sh b/pkgs/by-name/re/readarr/update.sh
index 74d696d90f3f..2aee4d93c3c5 100755
--- a/pkgs/by-name/re/readarr/update.sh
+++ b/pkgs/by-name/re/readarr/update.sh
@@ -15,7 +15,7 @@ updateHash()
 
     url="https://github.com/Readarr/Readarr/releases/download/v$version/Readarr.develop.$version.$os-core-$arch.tar.gz"
     hash=$(nix-prefetch-url --type sha256 $url)
-    sriHash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)"
+    sriHash="$(nix-hash --to-sri --type sha256 $hash)"
 
     sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "$dirname/package.nix"
 }
diff --git a/pkgs/by-name/ry/ryubing/updater.sh b/pkgs/by-name/ry/ryubing/updater.sh
index c97c27784635..9c9c2e129583 100755
--- a/pkgs/by-name/ry/ryubing/updater.sh
+++ b/pkgs/by-name/ry/ryubing/updater.sh
@@ -28,7 +28,7 @@ cd ../../../..
 
 if [[ "${1-default}" != "--deps-only" ]]; then
     SHA="$(nix-prefetch-git https://git.ryujinx.app/projects/Ryubing --rev "$NEW_VERSION" --quiet | jq -r '.sha256')"
-    SRI=$(nix --experimental-features nix-command hash to-sri "sha256:$SHA")
+    SRI=$(nix-hash --to-sri --type sha256 "$SHA")
     update-source-version ryubing "$NEW_VERSION" "$SRI"
 fi
 
diff --git a/pkgs/by-name/sw/swt/update.sh b/pkgs/by-name/sw/swt/update.sh
index 8460814ef458..1438cee99601 100755
--- a/pkgs/by-name/sw/swt/update.sh
+++ b/pkgs/by-name/sw/swt/update.sh
@@ -47,7 +47,7 @@ for item in "${PLATFORMS[@]}"; do
     rm -rf "$TMP_DIR"
   else
     HASH=$(nix-prefetch-url --type sha256 --unpack "$URL" 2>/dev/null)
-    HASH=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$HASH")
+    HASH=$(nix-hash --to-sri --type sha256 "$HASH")
   fi
 
   sed -i "s|$NIX_PLAT.hash = \".*\";|$NIX_PLAT.hash = \"$HASH\";|" "$PACKAGE_NIX"
diff --git a/pkgs/by-name/sy/synology-drive-client/update.sh b/pkgs/by-name/sy/synology-drive-client/update.sh
index c626650fed33..b02b8dfbc100 100755
--- a/pkgs/by-name/sy/synology-drive-client/update.sh
+++ b/pkgs/by-name/sy/synology-drive-client/update.sh
@@ -18,7 +18,7 @@ update_hash() {
         url="https://global.synologydownload.com/download/Utility/SynologyDriveClient/$version/Mac/Installer/synology-drive-client-$build.dmg"
     fi
 
-    hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $(nix-prefetch-url --type sha256 "$url"))
+    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url --type sha256 "$url"))
     update-source-version synology-drive-client "$version" "$hash" --system="$system" --ignore-same-version
 }
 
diff --git a/pkgs/by-name/ta/tailwindcss_3/update.sh b/pkgs/by-name/ta/tailwindcss_3/update.sh
index 7ce464ea7f2d..2c1057b633cc 100755
--- a/pkgs/by-name/ta/tailwindcss_3/update.sh
+++ b/pkgs/by-name/ta/tailwindcss_3/update.sh
@@ -19,7 +19,7 @@ function updatePlatform() {
     echo "Updating tailwindcss_3 for $NIXPLAT"
 
     URL="https://github.com/tailwindlabs/tailwindcss/releases/download/v${LATEST_VERSION}/tailwindcss-${TAILWINDPLAT}"
-    HASH=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")")
+    HASH=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")")
 
     sed -i "s,$NIXPLAT = \"sha256.*\",$NIXPLAT = \"${HASH}\"," "$ROOT/package.nix"
 }
diff --git a/pkgs/by-name/ta/tandoor-recipes/update.sh b/pkgs/by-name/ta/tandoor-recipes/update.sh
index ce0652f7b6e5..f2291e87131a 100755
--- a/pkgs/by-name/ta/tandoor-recipes/update.sh
+++ b/pkgs/by-name/ta/tandoor-recipes/update.sh
@@ -34,7 +34,7 @@ yarn_hash=$(prefetch-yarn-deps yarn.lock)
 popd
 
 # Use friendlier hashes
-yarn_hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$yarn_hash")
+yarn_hash=$(nix-hash --to-sri --type sha256 "$yarn_hash")
 
 common="./pkgs/by-name/ta/tandoor-recipes/common.nix"
 sed -i -E -e "s#version = \".*\"#version = \"$version\"#" $common
diff --git a/pkgs/by-name/tr/tracecompass/update.sh b/pkgs/by-name/tr/tracecompass/update.sh
index 73b243136c10..36cb4d3a954d 100755
--- a/pkgs/by-name/tr/tracecompass/update.sh
+++ b/pkgs/by-name/tr/tracecompass/update.sh
@@ -50,7 +50,7 @@ url="${RELEASES_ROOT}/${version}/rcp/${archive}"
 echo "Latest Trace Compass: version=${version}, build=${build}"
 
 base32_hash=$(nix-prefetch-url --type sha256 "$url")
-hash=$(nix hash to-sri --type sha256 "$base32_hash")
+hash=$(nix-hash --to-sri --type sha256 "$base32_hash")
 
 update-source-version tracecompass "$version" "$hash" \
   --file=pkgs/by-name/tr/tracecompass/package.nix \
diff --git a/pkgs/by-name/tr/tradingview/update.sh b/pkgs/by-name/tr/tradingview/update.sh
index f309caa372ba..b0b55ff269eb 100755
--- a/pkgs/by-name/tr/tradingview/update.sh
+++ b/pkgs/by-name/tr/tradingview/update.sh
@@ -15,7 +15,7 @@ snap_info=($(
 # "revision" is the actual version identifier; "version" is for human consumption.
 revision="${snap_info[0]}"
 sha512="${snap_info[1]}"
-sri=$(nix --extra-experimental-features nix-command hash to-sri --type "sha512" $sha512)
+sri=$(nix-hash --to-sri --type "sha512" $sha512)
 upstream_version="${snap_info[2]}"
 last_updated="${snap_info[3]}"
 
diff --git a/pkgs/by-name/ty/typesense/update.sh b/pkgs/by-name/ty/typesense/update.sh
index a9700b9315eb..2b43dbf391e0 100755
--- a/pkgs/by-name/ty/typesense/update.sh
+++ b/pkgs/by-name/ty/typesense/update.sh
@@ -31,7 +31,7 @@ for platform in "${!platforms[@]}"; do
     arch="${platforms[$platform]}"
     url="https://dl.typesense.org/releases/${version}/typesense-server-${version}-${arch}.tar.gz"
     sha256hash="$(nix-prefetch-url --type sha256 "$url")"
-    hash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$sha256hash")"
+    hash="$(nix-hash --to-sri --type sha256 "$sha256hash")"
     echo "$(jq --arg arch "$arch" \
       --arg platform "$platform" \
       --arg hash "$hash" \
diff --git a/pkgs/by-name/va/vault-bin/update-bin.sh b/pkgs/by-name/va/vault-bin/update-bin.sh
index 90055597b9cf..84af95ae62a7 100755
--- a/pkgs/by-name/va/vault-bin/update-bin.sh
+++ b/pkgs/by-name/va/vault-bin/update-bin.sh
@@ -15,7 +15,7 @@ function calc_hash () {
     local arch=$2
     url="https://releases.hashicorp.com/vault/${version}/vault_${version}_${arch}.zip"
     zip_hash=$(nix-prefetch-url --unpack $url)
-    nix --extra-experimental-features nix-command hash to-sri --type sha256 "$zip_hash"
+    nix-hash --to-sri --type sha256 "$zip_hash"
 }
 
 replace_sha() {
diff --git a/pkgs/by-name/vi/vicinae/update.sh b/pkgs/by-name/vi/vicinae/update.sh
index 434ec70bed19..76197271d8ad 100755
--- a/pkgs/by-name/vi/vicinae/update.sh
+++ b/pkgs/by-name/vi/vicinae/update.sh
@@ -45,7 +45,7 @@ mathTextRev=${mathTextRev%.tar.gz}
 oldMathTextRev=$(nix-instantiate --eval --strict -A vicinae.mathText.src.rev | tr -d '"')
 if [[ "$oldMathTextRev" != "$mathTextRev" ]]; then
   mathTextHash=$(nix-prefetch-url --unpack "$mathTextUrl")
-  mathTextHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$mathTextHash")
+  mathTextHash=$(nix-hash --to-sri --type sha256 "$mathTextHash")
   update-source-version vicinae "$version" "$mathTextHash" \
     --source-key=mathText.src --rev="$mathTextRev" --ignore-same-version --ignore-same-hash
 fi
@@ -55,7 +55,7 @@ mediaRemoteRev=${mediaRemoteRev%.tar.gz}
 oldMediaRemoteRev=$(nix-instantiate --eval --strict -A vicinae.mediaRemoteAdapter.src.rev | tr -d '"')
 if [[ "$oldMediaRemoteRev" != "$mediaRemoteRev" ]]; then
   mediaRemoteHash=$(nix-prefetch-url --unpack "$mediaRemoteUrl")
-  mediaRemoteHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$mediaRemoteHash")
+  mediaRemoteHash=$(nix-hash --to-sri --type sha256 "$mediaRemoteHash")
   update-source-version vicinae "$version" "$mediaRemoteHash" \
     --source-key=mediaRemoteAdapter.src --rev="$mediaRemoteRev" --ignore-same-version --ignore-same-hash
 fi
diff --git a/pkgs/by-name/vi/vivaldi/update-vivaldi.sh b/pkgs/by-name/vi/vivaldi/update-vivaldi.sh
index 043569a1445b..c967cd3b8147 100755
--- a/pkgs/by-name/vi/vivaldi/update-vivaldi.sh
+++ b/pkgs/by-name/vi/vivaldi/update-vivaldi.sh
@@ -7,7 +7,7 @@ version=$(curl -sS https://vivaldi.com/download/ | sed -rne 's/.*vivaldi-stable_
 
 update_hash() {
     url="https://downloads.vivaldi.com/stable/vivaldi-stable_$version-1_$2.deb"
-    hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $(nix-prefetch-url --type sha256 "$url"))
+    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url --type sha256 "$url"))
     update-source-version vivaldi "$version" "$hash" --system=$1 --ignore-same-version
 }
 
diff --git a/pkgs/by-name/xv/xvfb-run/update.sh b/pkgs/by-name/xv/xvfb-run/update.sh
index 11b6449495e7..6c60208affea 100755
--- a/pkgs/by-name/xv/xvfb-run/update.sh
+++ b/pkgs/by-name/xv/xvfb-run/update.sh
@@ -7,7 +7,7 @@ set -e
 info=$(nix-prefetch-git --quiet --url "https://github.com/archlinux/svntogit-packages" --rev "refs/heads/packages/xorg-server")
 
 rev=$(jq -r '.rev' <<< "$info")
-sha256=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$(jq -r '.sha256' <<< "$info")")
+sha256=$(nix-hash --to-sri --type sha256 "$(jq -r '.sha256' <<< "$info")")
 dir=$(jq -r '.path' <<< "$info")
 
 newXvfbsha=$(sha256sum "$dir/trunk/xvfb-run")
diff --git a/pkgs/development/python-modules/aliyun-python-sdk/update.sh b/pkgs/development/python-modules/aliyun-python-sdk/update.sh
index 524df9ef8847..20859b1aff83 100755
--- a/pkgs/development/python-modules/aliyun-python-sdk/update.sh
+++ b/pkgs/development/python-modules/aliyun-python-sdk/update.sh
@@ -267,7 +267,7 @@ for package in "${packages[@]}"; do
       url=$(curl -s "https://pypi.org/pypi/${package}/${version}/json" | jq -r '.urls[0].url')
     fi
     hash=$(nix-prefetch-url --type sha256 $url)
-    sri_hash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)"
+    sri_hash="$(nix-hash --to-sri --type sha256 $hash)"
 
     awk -i inplace -v pkg="\"$package_short_name\"" -v new_version="$version" -v new_sha256="$sri_hash" '
       # Match the line containing the package name
diff --git a/pkgs/development/python-modules/frida-python/update.sh b/pkgs/development/python-modules/frida-python/update.sh
index 88132590f18c..1b3af8a6b433 100755
--- a/pkgs/development/python-modules/frida-python/update.sh
+++ b/pkgs/development/python-modules/frida-python/update.sh
@@ -18,7 +18,7 @@ do
   url=$(curl -s "https://pypi.org/pypi/frida/${latest}/json" | \
     jq -r ".urls[] | select(.filename | test(\"${platform}\")) | .url")
   hash=$(nix-prefetch-url --type sha256 "$url" 2>/dev/null | tail -1)
-  sri=$(nix hash to-sri --type sha256 "$hash")
+  sri=$(nix-hash --to-sri --type sha256 "$hash")
 
   old_sri=$(grep -A1 "${system} = {" "$dir/default.nix" | grep -o 'sha256-[^"]*')
   sed -i "s|${old_sri}|${sri}|" "$dir/default.nix"
diff --git a/pkgs/development/python-modules/huaweicloudsdk/update.sh b/pkgs/development/python-modules/huaweicloudsdk/update.sh
index a0620fbbd534..94a474133a19 100755
--- a/pkgs/development/python-modules/huaweicloudsdk/update.sh
+++ b/pkgs/development/python-modules/huaweicloudsdk/update.sh
@@ -22,7 +22,7 @@ fi
 
 archive_url="https://github.com/${owner}/${repo}/archive/refs/tags/v${version}.tar.gz"
 prefetched_hash=$(nix-prefetch-url --type sha256 "$archive_url")
-sri_hash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$prefetched_hash")"
+sri_hash="$(nix-hash --to-sri --type sha256 "$prefetched_hash")"
 
 tmp_dir=$(mktemp -d)
 cleanup() {
diff --git a/pkgs/development/python-modules/mypy-boto3/update.sh b/pkgs/development/python-modules/mypy-boto3/update.sh
index 78a5d6ba59d6..2290b24e9ef3 100755
--- a/pkgs/development/python-modules/mypy-boto3/update.sh
+++ b/pkgs/development/python-modules/mypy-boto3/update.sh
@@ -368,7 +368,7 @@ for package in "${packages[@]}"; do
   if [ "${version}" != "${old_version}" ]; then
     url="https://pypi.io/packages/source/m/${package//-/_}/${package//-/_}-${version}.tar.gz"
     hash=$(nix-prefetch-url --type sha256 $url)
-    sri_hash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)"
+    sri_hash="$(nix-hash --to-sri --type sha256 $hash)"
 
     awk -i inplace -v pkg="\"$package_short_name\"" -v new_version="$version" -v new_sha256="$sri_hash" '
       # Match the line containing the package name
