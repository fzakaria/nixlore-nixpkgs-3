From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ngrok-2: rename update to update.sh
Date: Tue, 19 Mar 2019 19:35:17 +0000
Message-ID: <57914.patch.acedabeff79f@nixpkgs.nixlore.dev>
In-Reply-To: <57914@nixpkgs.nixlore.dev>
References: <57914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57914/commits/acedabeff79f25183ee6e63e0cdf5c4d648641d1
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ngrok-2/update    | 40 -------------------------
 pkgs/tools/networking/ngrok-2/update.sh | 40 +++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 40 deletions(-)
 delete mode 100755 pkgs/tools/networking/ngrok-2/update
 create mode 100755 pkgs/tools/networking/ngrok-2/update.sh

diff --git a/pkgs/tools/networking/ngrok-2/update b/pkgs/tools/networking/ngrok-2/update
deleted file mode 100755
index 62b0c7e545e9..000000000000
--- a/pkgs/tools/networking/ngrok-2/update
+++ /dev/null
@@ -1,40 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -p httpie
-#!nix-shell -p jq
-#!nix-shell -i bash
-
-set -eu -o pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-get_download_info() {
-    echo '{ "sys": "'"$1-$2"'", "response": '
-    http --body \
-         https://update.equinox.io/check \
-         'Accept:application/json; q=1; version=1; charset=utf-8' \
-         'Content-Type:application/json; charset=utf-8' \
-         app_id=app_goVRodbMVm \
-         channel=stable \
-         os=$1 \
-         goarm= \
-         arch=$2
-
-#         target_version=2.2.8 \
-
-    echo "}"
-}
-
-(
-    echo "["
-    get_download_info linux 386
-    echo ","
-    get_download_info linux amd64
-    echo ","
-    get_download_info linux arm
-    echo ","
-    get_download_info linux arm64
-    # echo ","
-    # get_download_info darwin 386
-    echo ","
-    get_download_info darwin amd64
-    echo "]"
-) | jq 'map ({ (.sys): { "sys": .sys, "url": .response.download_url, "sha256": .response.checksum, "version": .response.release.version } }) | add' >versions.json
diff --git a/pkgs/tools/networking/ngrok-2/update.sh b/pkgs/tools/networking/ngrok-2/update.sh
new file mode 100755
index 000000000000..62b0c7e545e9
--- /dev/null
+++ b/pkgs/tools/networking/ngrok-2/update.sh
@@ -0,0 +1,40 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p httpie
+#!nix-shell -p jq
+#!nix-shell -i bash
+
+set -eu -o pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+get_download_info() {
+    echo '{ "sys": "'"$1-$2"'", "response": '
+    http --body \
+         https://update.equinox.io/check \
+         'Accept:application/json; q=1; version=1; charset=utf-8' \
+         'Content-Type:application/json; charset=utf-8' \
+         app_id=app_goVRodbMVm \
+         channel=stable \
+         os=$1 \
+         goarm= \
+         arch=$2
+
+#         target_version=2.2.8 \
+
+    echo "}"
+}
+
+(
+    echo "["
+    get_download_info linux 386
+    echo ","
+    get_download_info linux amd64
+    echo ","
+    get_download_info linux arm
+    echo ","
+    get_download_info linux arm64
+    # echo ","
+    # get_download_info darwin 386
+    echo ","
+    get_download_info darwin amd64
+    echo "]"
+) | jq 'map ({ (.sys): { "sys": .sys, "url": .response.download_url, "sha256": .response.checksum, "version": .response.release.version } }) | add' >versions.json
