From: "Eleonora" <leonsch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] bloodhound-ce: fix update script
Date: Sat, 26 Dec 2026 20:31:47 +0000
Message-ID: <607759.patch.7717df302734@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/7717df302734de1233b231f8a34a007e47420a79
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloodhound-ce/update.sh | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bl/bloodhound-ce/update.sh b/pkgs/by-name/bl/bloodhound-ce/update.sh
index d868771d51a7..89d714be8a98 100755
--- a/pkgs/by-name/bl/bloodhound-ce/update.sh
+++ b/pkgs/by-name/bl/bloodhound-ce/update.sh
@@ -1,20 +1,24 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts yarn-berry_4.yarn-berry-fetcher
-set -euo pipefail
+#!nix-shell -i bash -p curl common-updater-scripts nix nix-update yarn-berry_4.yarn-berry-fetcher
+set -xeuo pipefail
+
+latestGitTag() {
+  list-git-tags --url="$1" | grep -v rc | sort --version-sort | tail -1 | sed 's|^v||'
+}
 
 # get latest version
 url="https://github.com/SpecterOps/BloodHound"
-bloodhoundVersion="$(list-git-tags --url="$url" | grep -v rc | sort --version-sort | tail -1)"
+bloodhoundVersion="$(latestGitTag "$url")"
 
-if [ "v$UPDATE_NIX_OLD_VERSION" = "$bloodhoundVersion" ]; then
+if [ "$UPDATE_NIX_OLD_VERSION" = "$bloodhoundVersion" ]; then
   echo "package is up to date!"
   exit
 fi
 
-# get azurehound and sharphound versions from upstream dockerfile
-dockerfile="$(curl -fsSL "$url/raw/refs/tags/$bloodhoundVersion/dockerfiles/bloodhound.Dockerfile")"
-azurehoundVersion="$(grep -oP 'ARG AZUREHOUND_VERSION=v\K.*' <<< "$dockerfile")"
-sharphoundVersion="$(grep -oP 'ARG SHARPHOUND_VERSION=v\K.*' <<< "$dockerfile")"
+# get azurehound and sharphound versions from upstream dockerfile or latest tags
+dockerfile="$(curl -fsSL "$url/raw/refs/tags/v$bloodhoundVersion/dockerfiles/bloodhound.Dockerfile")"
+azurehoundVersion="$(grep -oP 'ARG AZUREHOUND_VERSION=v\K.*' <<< "$dockerfile" || latestGitTag "https://github.com/SpecterOps/AzureHound")"
+sharphoundVersion="$(grep -oP 'ARG SHARPHOUND_VERSION=v\K.*' <<< "$dockerfile" || latestGitTag "https://github.com/SpecterOps/SharpHound")"
 
 # update azurehound and sharphound versions
 nixFile="$(nix-instantiate --eval -A "$UPDATE_NIX_ATTR_PATH.meta.position" | sed -E 's|"(.*):.*|\1|')"
