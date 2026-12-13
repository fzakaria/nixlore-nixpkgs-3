From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] treewide: replace experimental 'nix hash path' with 'nix-hash'
Date: Sun, 13 Dec 2026 18:48:45 +0000
Message-ID: <601967.patch.025b1f3d7406@nixpkgs.nixlore.dev>
In-Reply-To: <601967@nixpkgs.nixlore.dev>
References: <601967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601967/commits/025b1f3d7406eeb3fd9ab466d29225eeb573d1eb
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Some command lines don't even specify the
  --extra-experimental-features option, so they fail out of the box.
* Some references to 'nix hash path' remain, in non-bash files.

Patch made with:

$ ast-grep scan --update-all --rule <(cat <<'EOF'
id: nix-hash-path-1
language: bash
rule:
  any:
    - pattern: nix hash path --base32 --type $ALGO $PATH
    - pattern: nix $EXP_FEAT $VAL hash path --base32 --type $ALGO $PATH
constraints:
  ALGO:
    regex: '(sha256|sha512|md5)'
fix: nix-hash --base32 --type $ALGO $PATH
---
id: nix-hash-path-2
language: bash
rule:
  any:
    - pattern: nix hash path --sri $PATH
    - pattern: nix hash path $PATH
    - pattern: nix $EXP_FEAT $VAL hash path --sri $PATH
    - pattern: nix $EXP_FEAT $VAL hash path $PATH
fix: nix-hash --sri --type sha256 $PATH
EOF
)
---
 .../vscode/extensions/_maintainers/update-bin-srcs-lib.sh       | 2 +-
 .../vscode/extensions/ms-vscode.cpptools/update_helper.sh       | 2 +-
 pkgs/by-name/du/duplicati/update.sh                             | 2 +-
 pkgs/by-name/el/electrs/update.sh                               | 2 +-
 pkgs/by-name/le/legends-of-equestria/update.sh                  | 2 +-
 pkgs/by-name/nb/nbxplorer/util/update-common.sh                 | 2 +-
 pkgs/by-name/os/osu-lazer-bin/update.sh                         | 2 +-
 pkgs/by-name/pd/pdfium/update.sh                                | 2 +-
 pkgs/by-name/sw/swt/update.sh                                   | 2 +-
 pkgs/by-name/td/tdarr/update-hashes.sh                          | 2 +-
 pkgs/by-name/te/teos/update.sh                                  | 2 +-
 pkgs/by-name/ti/tigerbeetle/update.sh                           | 2 +-
 pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh | 2 +-
 13 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/_maintainers/update-bin-srcs-lib.sh b/pkgs/applications/editors/vscode/extensions/_maintainers/update-bin-srcs-lib.sh
index 15bfb8682955..003c16c9b784 100755
--- a/pkgs/applications/editors/vscode/extensions/_maintainers/update-bin-srcs-lib.sh
+++ b/pkgs/applications/editors/vscode/extensions/_maintainers/update-bin-srcs-lib.sh
@@ -60,7 +60,7 @@ prefetchExtensionUnpacked() {
   declare unpackedStorePath
   unpackedStorePath="$(nix add-to-store -n "$unpackedStoreName" "$tmpDir")"
   declare unpackedSha256
-  unpackedSha256="$(nix --extra-experimental-features nix-command hash path --base32 --type sha256 "$unpackedStorePath")"
+  unpackedSha256="$(nix-hash --base32 --type sha256 "$unpackedStorePath")"
   1>&2 echo "unpackedStorePath='$unpackedStorePath'"
   1>&2 echo "unpackedSha256='$unpackedSha256'"
 
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh
index 76bb4bfde053..f8199caf2776 100755
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh
@@ -58,7 +58,7 @@ make_trapped_tmpdir
 unzip -q -d "$tmpDir" "$cpptoolsZipStorePath"
 
 cpptoolsStorePath="$(nix add-to-store -n "$extStoreName" "$tmpDir")"
-cpptoolsSha256="$(nix --extra-experimental-features nix-command hash path --base32 --type sha512 "$cpptoolsStorePath")"
+cpptoolsSha256="$(nix-hash --base32 --type sha512 "$cpptoolsStorePath")"
 echo "cpptoolsStorePath='$cpptoolsStorePath'"
 echo "cpptoolsSha256='$cpptoolsSha256'"
 
diff --git a/pkgs/by-name/du/duplicati/update.sh b/pkgs/by-name/du/duplicati/update.sh
index 38101a66a008..4905f97cd0a3 100755
--- a/pkgs/by-name/du/duplicati/update.sh
+++ b/pkgs/by-name/du/duplicati/update.sh
@@ -44,7 +44,7 @@ curl -fsSL "https://github.com/$OWNER/$NGCLIENT_REPO/archive/$NGCLIENT_REV.tar.g
   tar -xz -C "$NGCLIENT_SRC" --strip-components=1
 
 npm-lockfile-fix -r "$NGCLIENT_SRC/package-lock.json"
-NGCLIENT_HASH=$(nix hash path --sri "$NGCLIENT_SRC")
+NGCLIENT_HASH=$(nix-hash --sri --type sha256 "$NGCLIENT_SRC")
 NGCLIENT_NPM_DEPS_HASH=$(prefetch-npm-deps "$NGCLIENT_SRC/package-lock.json")
 
 printf 'Duplicati %s (%s, %s)\nngclient %s (%s)\n' \
diff --git a/pkgs/by-name/el/electrs/update.sh b/pkgs/by-name/el/electrs/update.sh
index e6c15437ac54..c4da806f3f47 100755
--- a/pkgs/by-name/el/electrs/update.sh
+++ b/pkgs/by-name/el/electrs/update.sh
@@ -38,7 +38,7 @@ echo "Verifying tag"
 git -C "$repo" verify-tag "v${version}"
 
 rm -rf "$repo/.git"
-hash=$(nix --extra-experimental-features nix-command hash path "$repo")
+hash=$(nix-hash --sri --type sha256 "$repo")
 
 (cd "$nixpkgs" && update-source-version electrs "$version" "$hash" && update-source-version electrs --ignore-same-version --source-key=cargoDeps.vendorStaging)
 echo
diff --git a/pkgs/by-name/le/legends-of-equestria/update.sh b/pkgs/by-name/le/legends-of-equestria/update.sh
index 27c05febe8fe..c4dfe323dee6 100755
--- a/pkgs/by-name/le/legends-of-equestria/update.sh
+++ b/pkgs/by-name/le/legends-of-equestria/update.sh
@@ -22,7 +22,7 @@ findHash() {
     echo "unzipping to $(pwd)/out..." >&2
     unzip -q -d out download/*.zip
 
-    nix --extra-experimental-features nix-command hash path --sri out
+    nix-hash --sri --type sha256 out
 
     cd "$oldpwd"
 }
diff --git a/pkgs/by-name/nb/nbxplorer/util/update-common.sh b/pkgs/by-name/nb/nbxplorer/util/update-common.sh
index 4928c61a32e8..7684aa7fda08 100755
--- a/pkgs/by-name/nb/nbxplorer/util/update-common.sh
+++ b/pkgs/by-name/nb/nbxplorer/util/update-common.sh
@@ -63,7 +63,7 @@ echo
 echo "Verifying commit"
 git -C $repo verify-commit HEAD
 rm -rf $repo/.git
-newHash=$(nix --extra-experimental-features nix-command hash path $repo)
+newHash=$(nix-hash --sri --type sha256 $repo)
 rm -rf $tmpdir
 echo
 
diff --git a/pkgs/by-name/os/osu-lazer-bin/update.sh b/pkgs/by-name/os/osu-lazer-bin/update.sh
index 7a1edd076fc5..358c976e721f 100755
--- a/pkgs/by-name/os/osu-lazer-bin/update.sh
+++ b/pkgs/by-name/os/osu-lazer-bin/update.sh
@@ -24,7 +24,7 @@ do
         store_path=$(jq -r '.storePath' <<<"$prefetch_output")
         tmpdir=$(mktemp -d)
         unzip -q "$store_path" -d "$tmpdir"
-        hash=$(nix --extra-experimental-features nix-command hash path "$tmpdir")
+        hash=$(nix-hash --sri --type sha256 "$tmpdir")
         rm -r "$tmpdir"
     else
         hash=$(jq -r '.hash' <<<"$prefetch_output")
diff --git a/pkgs/by-name/pd/pdfium/update.sh b/pkgs/by-name/pd/pdfium/update.sh
index 0feff08e99b6..f4e06b8fa589 100755
--- a/pkgs/by-name/pd/pdfium/update.sh
+++ b/pkgs/by-name/pd/pdfium/update.sh
@@ -49,7 +49,7 @@ prefetch_subdir_archive_hash() (
   # stripRoot = false when passed directly to `nix store prefetch-file
   # --unpack`, so hash the extracted tree instead.
   tar -xzf "$archive" -C "$tmp"
-  nix --extra-experimental-features nix-command hash path "$tmp"
+  nix-hash --sri --type sha256 "$tmp"
 )
 
 extract_deps_rev() {
diff --git a/pkgs/by-name/sw/swt/update.sh b/pkgs/by-name/sw/swt/update.sh
index 1438cee99601..6b8aa53ba910 100755
--- a/pkgs/by-name/sw/swt/update.sh
+++ b/pkgs/by-name/sw/swt/update.sh
@@ -43,7 +43,7 @@ for item in "${PLATFORMS[@]}"; do
     unzip -q "$TMP_DIR/outer.zip" src.zip -d "$TMP_DIR"
     mkdir "$TMP_DIR/out"
     unzip -q "$TMP_DIR/src.zip" -d "$TMP_DIR/out"
-    HASH=$(nix --extra-experimental-features nix-command hash path "$TMP_DIR/out")
+    HASH=$(nix-hash --sri --type sha256 "$TMP_DIR/out")
     rm -rf "$TMP_DIR"
   else
     HASH=$(nix-prefetch-url --type sha256 --unpack "$URL" 2>/dev/null)
diff --git a/pkgs/by-name/td/tdarr/update-hashes.sh b/pkgs/by-name/td/tdarr/update-hashes.sh
index 4623585b2ed6..2c104c4bf093 100755
--- a/pkgs/by-name/td/tdarr/update-hashes.sh
+++ b/pkgs/by-name/td/tdarr/update-hashes.sh
@@ -41,7 +41,7 @@ fetch_and_convert() {
 
     curl -sSL -o "$tmpdir/archive.zip" "$url" || { echo "Error: failed to download $url" >&2; return 1; }
     unzip -q "$tmpdir/archive.zip" -d "$tmpdir/unpacked" || { echo "Error: failed to unzip $url" >&2; return 1; }
-    nix hash path "$tmpdir/unpacked"
+    nix-hash --sri --type sha256 "$tmpdir/unpacked"
 }
 
 # Fetch all hashes for both server and node
diff --git a/pkgs/by-name/te/teos/update.sh b/pkgs/by-name/te/teos/update.sh
index 5dae537abd0c..23f77de0df07 100755
--- a/pkgs/by-name/te/teos/update.sh
+++ b/pkgs/by-name/te/teos/update.sh
@@ -23,7 +23,7 @@ git clone --depth 1 --branch "v${version}" -c advice.detachedHead=false 'https:/
 git -C "$repo" checkout "tags/v${version}"
 
 rm -rf "${repo}/.git"
-hashcheck=$(nix --extra-experimental-features nix-command hash path "$repo")
+hashcheck=$(nix-hash --sri --type sha256 "$repo")
 
 (cd "$nixpkgs" && update-source-version teos "$version" "$hashcheck" && update-source-version teos --ignore-same-version --source-key=cargoDeps)
 echo
diff --git a/pkgs/by-name/ti/tigerbeetle/update.sh b/pkgs/by-name/ti/tigerbeetle/update.sh
index 903d875df681..affcadf0f66c 100755
--- a/pkgs/by-name/ti/tigerbeetle/update.sh
+++ b/pkgs/by-name/ti/tigerbeetle/update.sh
@@ -20,7 +20,7 @@ function retrieve_hash {
     curl -s --location $1 --output "$download_dir/tigerbeetle.zip"
     unzip -q "$download_dir/tigerbeetle.zip" -d "$download_dir"
     rm "$download_dir/tigerbeetle.zip"
-    retrieved_hash=$(nix --extra-experimental-features nix-command hash path "$download_dir")
+    retrieved_hash=$(nix-hash --sri --type sha256 "$download_dir")
     rm -rf "$download_dir"
 }
 
diff --git a/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh b/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh
index 29f2bfc1edff..c0209ff76ebe 100755
--- a/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh
+++ b/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh
@@ -127,7 +127,7 @@ for package in "${packages[@]}"; do
     curl -OL "https://github.com/apple-oss-distributions/$package/archive/$packageTag.tar.gz" &> /dev/null
     tar axf "$packageTag.tar.gz"
 
-    packageHash=$(nix --extra-experimental-features nix-command hash path "$package-$packageTag")
+    packageHash=$(nix-hash --sri --type sha256 "$package-$packageTag")
 
     pkgsjson="{\"$package\": {\"version\": \"$packageVersion\", \"hash\": \"$packageHash\"}}"
 
