From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wootility: modernize updateScript
Date: Thu, 26 Nov 2026 23:43:57 +0000
Message-ID: <593907.patch.1399ecc0260a@nixpkgs.nixlore.dev>
In-Reply-To: <593907@nixpkgs.nixlore.dev>
References: <593907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593907/commits/1399ecc0260a0f6e5fd3a8780332e86a293c69b9
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* similar to `hamrs-pro` updateScript
* use stable, machine readable file over parsing webpage to obtain
  latest version [1,2,3]

Related to:
  [1] https://github.com/NixOS/nixpkgs/pull/593907/changes/3fab2efe057fd0fa86d8f0282c57f51ca1d2b260#r4805932302
  [2] https://github.com/NixOS/nixpkgs/pull/593907#discussion_r4824268634
  [3] https://github.com/NixOS/nixpkgs/pull/593907#discussion_r4838225735
---
 pkgs/by-name/wo/wootility/update.sh | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wo/wootility/update.sh b/pkgs/by-name/wo/wootility/update.sh
index 5606deedee89..250f3431e3d5 100755
--- a/pkgs/by-name/wo/wootility/update.sh
+++ b/pkgs/by-name/wo/wootility/update.sh
@@ -1,15 +1,21 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash --pure -p curl cacert
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl bash nix-update common-updater-scripts nix yq
 
 set -euo pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
+linux=$(curl -sL 'https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/latest-linux.yml')
+darwin=$(curl -sL 'http://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-mac/latest-mac.yml')
 
-# The electron-updater manifest is the only feed; its base64 sha512 is already SRI.
-feed=$(curl -sL 'https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/latest-linux.yml')
-newver=$(echo "$feed" | grep -Po '^version: \K.*')
-newhash=$(echo "$feed" | grep -Po '^sha512: \K.*')
+current=$(nix-instantiate --eval -E "with import ./. {}; wootility.version or (lib.getVersion wootility.version)" | tr -d '"')
+latest=$(yq --raw-output .version <(echo "$linux"))
 
-sed -i package.nix \
-    -e "/^  version =/ s|\".*\"|\"$newver\"|" \
-    -e "/sha512-/ s|\".*\"|\"sha512-$newhash\"|"
+if [[ "$current" == "$latest" ]]; then
+    echo "package is up-to-date: $current"
+    exit 0
+fi
+
+darwin_hash=$(yq --raw-output 'first(.files[] | select(.url | test("arm64\\.dmg$"))) | .sha512' <(echo "$darwin"))
+linux_hash=$(yq --raw-output 'first(.files[] | select(.url | test("\\.AppImage$"))) | .sha512' <(echo "$linux"))
+
+update-source-version wootility "$latest" "sha512-${darwin_hash}" --system=aarch64-darwin --ignore-same-version
+update-source-version wootility "$latest" "sha512-${linux_hash}" --system=x86_64-linux --ignore-same-version
