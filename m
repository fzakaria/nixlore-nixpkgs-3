From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] beekeeper-studio: use GitHub release hashes in update script
Date: Sun, 27 Dec 2026 22:14:42 +0000
Message-ID: <608241.patch.2c9feb279348@nixpkgs.nixlore.dev>
In-Reply-To: <608241@nixpkgs.nixlore.dev>
References: <608241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608241/commits/2c9feb279348e0fb430a07f1480b374f27f2a676
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/be/beekeeper-studio/update.sh | 27 +++++++++++-----------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/update.sh b/pkgs/by-name/be/beekeeper-studio/update.sh
index da9d357c33d2..4c237bbda053 100755
--- a/pkgs/by-name/be/beekeeper-studio/update.sh
+++ b/pkgs/by-name/be/beekeeper-studio/update.sh
@@ -1,20 +1,21 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq nix bash coreutils nix-update common-updater-scripts
+#!nix-shell -i bash -p common-updater-scripts curl jq nix
 
-set -eou pipefail
+set -euo pipefail
 
-latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/beekeeper-studio/beekeeper-studio/releases/latest | jq --raw-output .tag_name | sed 's/^v//')
-currentVersion=$(nix eval --raw -f . beekeeper-studio.version)
+release=$(curl -fsSL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/beekeeper-studio/beekeeper-studio/releases/latest)
+version=$(jq -er '.tag_name | ltrimstr("v")' <<< "$release")
+oldVersion=$(nix eval --raw -f . beekeeper-studio.version)
+[[ "$version" == "$oldVersion" ]] && exit 0
 
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "package is up-to-date: $currentVersion"
-    exit 0
-fi
-
-nix-update beekeeper-studio --version "$latestVersion" || true
+systems=$(nix eval --json -f . beekeeper-studio.meta.platforms | jq -r '.[]')
+declare -A hashes
+for system in $systems; do
+    url=$(nix eval --raw -f . beekeeper-studio.src.url --system "$system")
+    digest=$(jq -er --arg url "${url//"$oldVersion"/"$version"}" '.assets[] | select(.browser_download_url == $url).digest' <<< "$release")
+    hashes[$system]=$(nix-hash --to-sri --type sha256 "$digest")
+done
 
-systems=$(nix eval --json -f . beekeeper-studio.meta.platforms | jq --raw-output '.[]')
 for system in $systems; do
-    hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix eval --raw -f . beekeeper-studio.src.url --system "$system")))
-    update-source-version beekeeper-studio $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
+    update-source-version beekeeper-studio "$version" "${hashes[$system]}" --system="$system" --ignore-same-version
 done
