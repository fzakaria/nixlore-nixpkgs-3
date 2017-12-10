From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] make-wrapper: Make `flagsBefore` an array
Date: Sun, 10 Dec 2017 23:35:51 +0000
Message-ID: <32552.patch.acb690606c22@nixpkgs.nixlore.dev>
In-Reply-To: <32552@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552/commits/acb690606c2285bfe04b38143db1f680374924e8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index b874109ba465..f7ef173d35c7 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -31,7 +31,7 @@ makeWrapper() {
     local original="$1"
     local wrapper="$2"
     shift 2
-    local flagsBefore
+    local -a flagsBefore=()
 
     assertExecutable "$original"
 
@@ -104,7 +104,7 @@ makeWrapper() {
         --add-flags)
             local flags="$2"
             shift 2
-            flagsBefore="$flagsBefore $flags"
+            flagsBefore+=($flags)
             ;;
         --argv0)
             local argv0="$2"
@@ -121,7 +121,7 @@ makeWrapper() {
     # Silence warning about unexpanded extraFlagsArray:
     # shellcheck disable=SC2016
     echo exec ${argv0:+-a \"$argv0\"} \""$original"\" \
-         "$flagsBefore" '"${extraFlagsArray[@]}"' '"$@"' >> "$wrapper"
+        "${flagsBefore[@]}" '"${extraFlagsArray[@]}"' '"$@"' >> "$wrapper"
 
     chmod +x "$wrapper"
 }
