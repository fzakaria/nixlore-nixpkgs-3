From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] makeWrapper: do not rely on unset variables being empty
Date: Sun, 10 Dec 2017 23:35:56 +0000
Message-ID: <32552.patch.1108a4e3904b@nixpkgs.nixlore.dev>
In-Reply-To: <32552@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552/commits/1108a4e3904b042b4455cca1a65f37cb64bf51fd
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 3177f3303ea8..59f37fb7fcf2 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -74,9 +74,9 @@ makeWrapper() {
             shift 4
             if test -n "$value"; then
                 if test "$flag" = "--suffix"; then
-                    echo "export $varName=\$$varName\${$varName:+${separator@Q}}${value@Q}" >> "$wrapper"
+                    echo "export $varName+=\${$varName:+${separator@Q}}${value@Q}" >> "$wrapper"
                 else
-                    echo "export $varName=${value@Q}\${$varName:+${separator@Q}}\$$varName" >> "$wrapper"
+                    echo "export $varName=${value@Q}\${$varName:+${separator@Q}\$$varName}" >> "$wrapper"
                 fi
             fi
             ;;
@@ -86,7 +86,7 @@ makeWrapper() {
             local values="$4"
             shift 4
             for value in $values; do
-                echo "export $varName=\$$varName\${$varName:+${separator@Q}}${value@Q}" >> "$wrapper"
+                echo "export $varName+=\${$varName:+${separator@Q}}${value@Q}" >> "$wrapper"
             done
             ;;
         --suffix-contents | --prefix-contents)
@@ -98,9 +98,9 @@ makeWrapper() {
             for fileName in $fileNames; do
                 contents="$(< "$fileName")"
                 if test "$flag" = "--suffix-contents"; then
-                    echo "export $varName=\$$varName\${$varName:+${separator@Q}}${contents@Q}" >> "$wrapper"
+                    echo "export $varName+=\${$varName:+${separator@Q}}${contents@Q}" >> "$wrapper"
                 else
-                    echo "export $varName=${contents@Q}\${$varName:+${separator@Q}}\$$varName" >> "$wrapper"
+                    echo "export $varName=${contents@Q}\${$varName:+${separator@Q}\$$varName}" >> "$wrapper"
                 fi
             done
             ;;
