From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] makeWrapper: quote remaining separators
Date: Sun, 10 Dec 2017 23:35:55 +0000
Message-ID: <32552.patch.9ade5a3070d7@nixpkgs.nixlore.dev>
In-Reply-To: <32552@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552/commits/9ade5a3070d763d13776dae358b1634162aec502
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index c009531d7fc1..3177f3303ea8 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -86,7 +86,7 @@ makeWrapper() {
             local values="$4"
             shift 4
             for value in $values; do
-                echo "export $varName=\$$varName\${$varName:+$separator}${value@Q}" >> "$wrapper"
+                echo "export $varName=\$$varName\${$varName:+${separator@Q}}${value@Q}" >> "$wrapper"
             done
             ;;
         --suffix-contents | --prefix-contents)
@@ -98,9 +98,9 @@ makeWrapper() {
             for fileName in $fileNames; do
                 contents="$(< "$fileName")"
                 if test "$flag" = "--suffix-contents"; then
-                    echo "export $varName=\$$varName\${$varName:+$separator}${contents@Q}" >> "$wrapper"
+                    echo "export $varName=\$$varName\${$varName:+${separator@Q}}${contents@Q}" >> "$wrapper"
                 else
-                    echo "export $varName=${contents@Q}\${$varName:+$separator}\$$varName" >> "$wrapper"
+                    echo "export $varName=${contents@Q}\${$varName:+${separator@Q}}\$$varName" >> "$wrapper"
                 fi
             done
             ;;
