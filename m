From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: replace experimental 'nix hash file' with 'nix-hash'
Date: Sun, 13 Dec 2026 18:48:46 +0000
Message-ID: <601967.patch.031518290bf8@nixpkgs.nixlore.dev>
In-Reply-To: <601967@nixpkgs.nixlore.dev>
References: <601967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601967/commits/031518290bf88539cc54633e301a7377479c3d3d
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Some command lines don't even specify the
  --extra-experimental-features option, so they fail out of the box.
* Some references to 'nix hash file' remain, in non-bash files.

Patch made with:

$ ast-grep scan --update-all --rule <(cat <<'EOF'
id: nix-hash-file-1
language: bash
rule:
  any:
    - pattern: nix hash file --type $ALGO --base16 $FILE
    - pattern: nix $EXP_FEAT $VAL hash file --type $ALGO --base16 $FILE
constraints:
  ALGO:
    regex: '(sha256|sha512|md5)'
fix: nix-hash --flat --base16 --type $ALGO $FILE
---
id: nix-hash-file-2
language: bash
rule:
  any:
    - pattern: nix hash file --type $ALGO --sri $FILE
    - pattern: nix hash file --type $ALGO $FILE
    - pattern: nix $EXP_FEAT $VAL hash file --type $ALGO --sri $FILE
    - pattern: nix $EXP_FEAT $VAL hash file --type $ALGO $FILE
constraints:
  ALGO:
    regex: '(sha256|sha512|md5)'
fix: nix-hash --flat --sri --type $ALGO $FILE
---
id: nix-hash-file-3
language: bash
rule:
  any:
    - pattern: nix hash file $FILE
    - pattern: nix $EXP_FEAT $VAL hash file $FILE
fix: nix-hash --flat --sri --type sha256 $FILE
EOF
)
---
 pkgs/by-name/cl/clightning/util/update-common.sh              | 2 +-
 pkgs/by-name/gi/github-copilot-cli/update.sh                  | 2 +-
 pkgs/by-name/ib/ibmcloud-cli/update.sh                        | 2 +-
 pkgs/by-name/or/orion-browser/update.sh                       | 2 +-
 pkgs/by-name/so/soloist/update.sh                             | 2 +-
 .../cuda-modules/_cuda/manifests/tensorrt/helper.bash         | 4 ++--
 6 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/util/update-common.sh b/pkgs/by-name/cl/clightning/util/update-common.sh
index da6ba1573642..07ae814cffab 100755
--- a/pkgs/by-name/cl/clightning/util/update-common.sh
+++ b/pkgs/by-name/cl/clightning/util/update-common.sh
@@ -100,7 +100,7 @@ echo "Verifying archive checksum against signed manifest..."
   sha256sum --ignore-missing -c "$sumName"
 )
 
-newHash=$(nix --extra-experimental-features nix-command hash file "$tmpdir/$archiveName")
+newHash=$(nix-hash --flat --sri --type sha256 "$tmpdir/$archiveName")
 
 echo
 echo "Updating $pkgName: $oldVersion -> $newVersion"
diff --git a/pkgs/by-name/gi/github-copilot-cli/update.sh b/pkgs/by-name/gi/github-copilot-cli/update.sh
index c42acdc2a627..6e37a6fcc262 100755
--- a/pkgs/by-name/gi/github-copilot-cli/update.sh
+++ b/pkgs/by-name/gi/github-copilot-cli/update.sh
@@ -17,7 +17,7 @@ declare -a systems=(x86_64-linux aarch64-linux aarch64-darwin)
 for system in "${systems[@]}"; do
   tmp=$(mktemp -d)
   curl -fsSL -o "$tmp"/github-copilot-cli "$(nix-instantiate --eval -E "with import ./. {}; github-copilot-cli.src.url" --system "$system" | tr -d '"')"
-  hash=$(nix --extra-experimental-features nix-command hash file "$tmp"/github-copilot-cli)
+  hash=$(nix-hash --flat --sri --type sha256 "$tmp"/github-copilot-cli)
   update-source-version github-copilot-cli "$latestVersion" "$hash" --system="$system" --ignore-same-version
   rm -rf "$tmp"
 done
diff --git a/pkgs/by-name/ib/ibmcloud-cli/update.sh b/pkgs/by-name/ib/ibmcloud-cli/update.sh
index 2d340e8d12ee..d4fea3b79b71 100755
--- a/pkgs/by-name/ib/ibmcloud-cli/update.sh
+++ b/pkgs/by-name/ib/ibmcloud-cli/update.sh
@@ -22,7 +22,7 @@ for system in \
     aarch64-darwin; do
     tmp=$(mktemp -d)
     curl -fsSL -o $tmp/ibmcloud-cli $(nix-instantiate --eval -E "with import ./. {}; ibmcloud-cli.src.url" --system "$system" | tr -d '"')
-    hash=$(nix --extra-experimental-features nix-command hash file $tmp/ibmcloud-cli)
+    hash=$(nix-hash --flat --sri --type sha256 $tmp/ibmcloud-cli)
     update-source-version ibmcloud-cli $latestVersion $hash --system=$system --ignore-same-version
     rm -rf $tmp
 done
diff --git a/pkgs/by-name/or/orion-browser/update.sh b/pkgs/by-name/or/orion-browser/update.sh
index d362428fd5c5..c01d7e874e6d 100755
--- a/pkgs/by-name/or/orion-browser/update.sh
+++ b/pkgs/by-name/or/orion-browser/update.sh
@@ -23,6 +23,6 @@ fi
 
 zip="$tmpdir/Orion.zip"
 curl -fsSL -o "$zip" "https://cdn.kagi.com/updates/$macos_version/$version.zip"
-hash="$(nix hash file --type sha256 --sri "$zip")"
+hash="$(nix-hash --flat --sri --type sha256 "$zip")"
 
 update-source-version orion-browser "$version" "$hash"
diff --git a/pkgs/by-name/so/soloist/update.sh b/pkgs/by-name/so/soloist/update.sh
index ae23a776d548..8275ba60c35b 100755
--- a/pkgs/by-name/so/soloist/update.sh
+++ b/pkgs/by-name/so/soloist/update.sh
@@ -40,7 +40,7 @@ fetchArchive() {
   echo "Downloading $archive..." >&2
   curl --fail --silent --show-error --location \
     --output "$tarball" "$url"
-  hashes[$system]="$(nix hash file --type sha256 --sri "$tarball")"
+  hashes[$system]="$(nix-hash --flat --sri --type sha256 "$tarball")"
 
   mkdir -p "$dir"
   tar -xzf "$tarball" -C "$dir"
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.bash b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.bash
index 2d2db2303bd1..9c00caf7e47f 100755
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.bash
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.bash
@@ -137,8 +137,8 @@ main() {
   local -r relativePath="$(mkRedistUrlRelativePath "$cudaMajorMinorVersion" "$tensorrtMajorMinorPatchBuildVersion" "$redistSystem")"
   local -r storePath="$(getNixStorePath "$relativePath")"
   echo "main: storePath: $storePath" >&2
-  local -r md5Hash="$(nix hash file --type md5 --base16 "$storePath")"
-  local -r sha256Hash="$(nix hash file --type sha256 --base16 "$storePath")"
+  local -r md5Hash="$(nix-hash --flat --base16 --type md5 "$storePath")"
+  local -r sha256Hash="$(nix-hash --flat --base16 --type sha256 "$storePath")"
   local -r size="$(du -b "$storePath" | cut -f1)"
 
   printOutput "$cudaMajorMinorVersion" "$redistSystem" "$md5Hash" "$relativePath" "$sha256Hash" "$size"
