From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] make-wrapper: Use as much `set -u` as possible
Date: Sun, 10 Dec 2017 23:35:53 +0000
Message-ID: <32552.patch.dd81bfb7de39@nixpkgs.nixlore.dev>
In-Reply-To: <32552@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552/commits/dd81bfb7de3999f0fc7f4255fc8181b4961f4bca
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 93d5779e3c99..567df2767240 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -37,7 +37,8 @@ makeWrapper() {
 
     mkdir -p "$(dirname "$wrapper")"
 
-    echo "#! $SHELL -e" > "$wrapper"
+    echo "#! $SHELL -eu" > "$wrapper"
+    echo "declare -a extraFlagsArray=()" >> "$wrapper"
 
     while (( $# )); do
     case "$1" in
@@ -61,7 +62,9 @@ makeWrapper() {
         --run)
             local command="$2"
             shift 2
+            echo "set +u" >> "$wrapper"
             echo "$command" >> "$wrapper"
+            echo "set -u" >> "$wrapper"
             ;;
         --suffix | --prefix)
             local flag="$1"
@@ -120,8 +123,10 @@ makeWrapper() {
     # that may be set by --run actions.
     # Silence warning about unexpanded extraFlagsArray:
     # shellcheck disable=SC2016
+    echo "set +u" >> "$wrapper"
     echo exec ${argv0:+-a "${argv0@Q}"} "${original@Q}" \
         "${flagsBefore[@]}" '"${extraFlagsArray[@]}"' '"$@"' >> "$wrapper"
+    echo "set -u" >> "$wrapper"
 
     chmod +x "$wrapper"
 }
