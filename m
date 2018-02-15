From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix error handling and return code
Date: Thu, 15 Feb 2018 19:50:13 +0000
Message-ID: <35017.patch.f4b907ffdca7@nixpkgs.nixlore.dev>
In-Reply-To: <35017@nixpkgs.nixlore.dev>
References: <35017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35017/commits/f4b907ffdca79cbf0f00dc86e35fa8de9b5cb8a6
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/nix-prefetch-git | 22 +++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 2441da156d1a..d8e9d8addd89 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -208,11 +208,12 @@ clone(){
     init_remote "$url"
 
     # Download data from the repository.
-    checkout_ref "$hash" "$ref" ||
-    checkout_hash "$hash" "$ref" || (
-        echo 1>&2 "Unable to checkout $hash$ref from $url."
-        exit 1
-    )
+    exit_status=$(checkout_ref "$hash" "$ref" || checkout_hash "$hash" "$ref")
+
+    if [ $exit_status ]; then
+      echo 1>&2 "Unable to checkout $hash$ref from $url."
+      exit 1
+    fi
 
     # Checkout linked sources.
     if test -n "$fetchSubmodules"; then
@@ -314,11 +315,12 @@ clone_user_rev() {
         errfile="$(mktemp "${TMPDIR:-/tmp}/git-checkout-err-XXXXXXXX")"
         # shellcheck disable=SC2064
         trap "rm -rf \"$errfile\"" EXIT
-        _clone_user_rev "$@" 2> "$errfile" || (
-            status="$?"
-            cat "$errfile" >&2
-            exit "$status"
-        )
+        _clone_user_rev "$@" 2> "$errfile"
+        status=$?
+        if [ $status -ne 0 ]; then
+          cat "$errfile" >&2
+          exit $status
+        fi
     fi
 }
 
