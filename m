From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] make-wrapper: Escape the expansion of a few more variables
Date: Sun, 10 Dec 2017 23:35:52 +0000
Message-ID: <32552.patch.d80d83341b6a@nixpkgs.nixlore.dev>
In-Reply-To: <32552@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552/commits/d80d83341b6a543b1953069a9d49e58d182e3697
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index f7ef173d35c7..93d5779e3c99 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -111,7 +111,7 @@ makeWrapper() {
             shift 2
             ;;
         *)
-            die "makeWrapper doesn't understand the arg $1"
+            die "makeWrapper doesn't understand the arg ${1@Q}"
             ;;
     esac
     done
@@ -120,7 +120,7 @@ makeWrapper() {
     # that may be set by --run actions.
     # Silence warning about unexpanded extraFlagsArray:
     # shellcheck disable=SC2016
-    echo exec ${argv0:+-a \"$argv0\"} \""$original"\" \
+    echo exec ${argv0:+-a "${argv0@Q}"} "${original@Q}" \
         "${flagsBefore[@]}" '"${extraFlagsArray[@]}"' '"$@"' >> "$wrapper"
 
     chmod +x "$wrapper"
