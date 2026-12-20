From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teamspeak6-client: update update script to use Internet Archive
Date: Sun, 20 Dec 2026 01:08:21 +0000
Message-ID: <604882.patch.00192920cf9e@nixpkgs.nixlore.dev>
In-Reply-To: <604882@nixpkgs.nixlore.dev>
References: <604882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604882/commits/00192920cf9e6e2c10bfffe975a1f57789bb28ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script uses an existing tarball snapshot from the IA if one is
available. Otherwise, it uploads the current tarball itself.

(cherry picked from commit 14cf7356a778be1a8aa3896616a3ae903e501195)
---
 pkgs/by-name/te/teamspeak6-client/update.sh | 67 +++++++++++++++++++--
 1 file changed, 61 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/update.sh b/pkgs/by-name/te/teamspeak6-client/update.sh
index 28cc59325917..8a38283bbb68 100755
--- a/pkgs/by-name/te/teamspeak6-client/update.sh
+++ b/pkgs/by-name/te/teamspeak6-client/update.sh
@@ -1,13 +1,17 @@
 #!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p bash curl cacert ripgrep nix nix-update git
+#!nix-shell --pure -i bash -p bash curl cacert common-updater-scripts gnugrep nix nix-update jq
 set -euo pipefail
 
+download_url=$(
+    curl --fail --silent --show-error "https://teamspeak.com/en/downloads/#ts6client" |
+        grep -o 'https://files.teamspeak-services.com/pre_releases/client/.*/teamspeak-client.tar.xz' |
+        head -n1
+)
+
 latest_version=$(
-    curl https://teamspeak.com/en/downloads/#ts6client | \
-    rg -o 'https://files.teamspeak-services.com/pre_releases/client/.*/teamspeak-client.tar.xz' | \
-    head -n1 | \
-    sed -n 's|.*/client/\(.*\)/teamspeak-client.tar.xz|\1|p'
+    sed -n 's|.*/client/\(.*\)/teamspeak-client.tar.xz|\1|p' <<< "$download_url"
 )
+
 current_version=$(nix eval --raw .#teamspeak6-client.version)
 
 echo "latest  version: $latest_version"
@@ -18,4 +22,55 @@ if [[ "$latest_version" == "$current_version" ]]; then
     exit 0
 fi
 
-nix-update teamspeak6-client --version "$latest_version"
+get_latest_snapshot_url() {
+    local resp
+    resp=$(curl -L --fail --silent --show-error \
+        "https://archive.org/wayback/available?url=$1")
+
+    if ! jq -e '.archived_snapshots | has("closest")' <<< "$resp" > /dev/null ||
+       ! jq -e '.archived_snapshots.closest.available' <<< "$resp" > /dev/null; then
+        return 1
+    fi
+
+    snapshot_url=$(
+        jq -r '.archived_snapshots.closest.url' <<< "$resp" | sed 's|^http:|https:|'
+    )
+}
+
+upload_archive() {
+    echo "trying to upload $1 to the Internet Archive"
+
+    snapshot_url="$(curl -L --fail --silent --show-error --retry 5 \
+        --retry-delay 30 --retry-all-errors --retry-max-time 600 \
+        --max-time 600 -o /dev/null --write-out '%{url_effective}' \
+        "https://web.archive.org/save/$1")"
+
+    if [[ ! "$snapshot_url" =~ ^https://web.archive.org/web/.*$ ]]; then
+        echo "failed to upload $1 to the Internet Archive"
+        exit 1
+    fi
+
+    echo "successfully uploaded $1 to the Internet Archive"
+
+    local tries=20
+    for i in $(seq $tries); do
+        echo "waiting for the snapshot to become available for download ($i/$tries)"
+        if curl --head --fail --max-redirs 0 --silent -o /dev/null "$snapshot_url"; then
+            return 0
+        fi
+        sleep 30
+    done
+
+    echo "failed to fetch uploaded tarball back from the Internet Archive"
+    exit 1
+}
+
+if ! get_latest_snapshot_url "$download_url"; then
+    upload_archive "$download_url"
+fi
+
+hash=$(nix store prefetch-file --json --hash-type sha256 "$snapshot_url" | jq -r .hash)
+
+update-source-version teamspeak6-client "$latest_version" "$hash" "$snapshot_url"
+
+echo "updated to $latest_version"
