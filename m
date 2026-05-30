From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] elasticsearch8: add update script
Date: Sat, 30 May 2026 12:43:32 +0000
Message-ID: <525946.patch.25ae6e1c57ef@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946/commits/25ae6e1c57ef773d7037bf58fc0af3975cfa24ac
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script updates the package and the plugins in `plugins.nix` to the latest 8.x release. It reads the hashes from the `.sha512` files that Elastic publishes.

Signed-off-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/el/elasticsearch8/package.nix |  2 +
 pkgs/by-name/el/elasticsearch8/update.sh   | 50 ++++++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100755 pkgs/by-name/el/elasticsearch8/update.sh

diff --git a/pkgs/by-name/el/elasticsearch8/package.nix b/pkgs/by-name/el/elasticsearch8/package.nix
index 15e29c764fd0..0177217bc7be 100644
--- a/pkgs/by-name/el/elasticsearch8/package.nix
+++ b/pkgs/by-name/el/elasticsearch8/package.nix
@@ -77,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Open Source, Distributed, RESTful Search Engine";
     sourceProvenance = with lib.sourceTypes; [
diff --git a/pkgs/by-name/el/elasticsearch8/update.sh b/pkgs/by-name/el/elasticsearch8/update.sh
new file mode 100755
index 000000000000..79345ccaea98
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch8/update.sh
@@ -0,0 +1,50 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils curl gnused jq xxd
+
+# Update `elasticsearch8` and the Elasticsearch plugins to the latest 8.x release.
+# The hashes come from the `.sha512` files that Elastic publishes.
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+nixpkgs=$(git rev-parse --show-toplevel)
+pkgFile=package.nix
+pluginsFile=$nixpkgs/pkgs/servers/search/elasticsearch/plugins.nix
+
+oldVersion=$(sed -n 's/^  version = "\(.*\)";$/\1/p' "$pkgFile")
+newVersion=$(curl -sfL ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
+  "https://api.github.com/repos/elastic/elasticsearch/releases?per_page=100" |
+  jq -r '.[] | select(.prerelease | not) | .tag_name | ltrimstr("v") | select(startswith("8."))' |
+  sort -V | tail -n1)
+
+if [[ "$oldVersion" == "$newVersion" ]]; then
+  echo "elasticsearch8 is up to date: $oldVersion"
+  exit 0
+fi
+
+sri() {
+  curl -sfL "$1.sha512" | cut -d' ' -f1 | xxd -r -p | base64 -w0 | sed 's/^/sha512-/'
+}
+
+replaceHash() {
+  local file=$1 oldUrl=$2 newUrl=$3 old new
+  old=$(sri "$oldUrl")
+  new=$(sri "$newUrl")
+  sed -i "s|$old|$new|" "$file"
+}
+
+base=https://artifacts.elastic.co/downloads/elasticsearch
+for platform in linux-x86_64 linux-aarch64 darwin-aarch64; do
+  replaceHash "$pkgFile" \
+    "$base/elasticsearch-$oldVersion-$platform.tar.gz" \
+    "$base/elasticsearch-$newVersion-$platform.tar.gz"
+done
+
+pluginBase=https://artifacts.elastic.co/downloads/elasticsearch-plugins
+for plugin in analysis-icu analysis-kuromoji analysis-phonetic analysis-smartcn discovery-ec2; do
+  replaceHash "$pluginsFile" \
+    "$pluginBase/$plugin/$plugin-$oldVersion.zip" \
+    "$pluginBase/$plugin/$plugin-$newVersion.zip"
+done
+
+sed -i "s|\"$oldVersion\"|\"$newVersion\"|" "$pkgFile" "$pluginsFile"
