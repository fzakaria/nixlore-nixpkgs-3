From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compress-man-pages: skip compressed manpages
Date: Wed, 22 Feb 2017 20:41:03 +0000
Message-ID: <23087.patch.6d495d97d4d8@nixpkgs.nixlore.dev>
In-Reply-To: <23087@nixpkgs.nixlore.dev>
References: <23087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23087/commits/6d495d97d4d84a273439bb7e4ee7cb7d6d5ede5a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of bash 4.4 the semantics GLOBIGNORE changed.
This resulted in already compressed manpages to be compressed twice.
---
 .../setup-hooks/compress-man-pages.sh           | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
index f1d9cf3a3696..cf678decb9d3 100644
--- a/pkgs/build-support/setup-hooks/compress-man-pages.sh
+++ b/pkgs/build-support/setup-hooks/compress-man-pages.sh
@@ -3,13 +3,12 @@ fixupOutputHooks+=('if [ -z "$dontGzipMan" ]; then compressManPages "$prefix"; f
 compressManPages() {
     local dir="$1"
 
-    if [ ! -d "$dir/share/man" ]; then return; fi
+    if [[ ! -d "$dir/share/man" ]]; then return; fi
     echo "gzipping man pages in $dir"
 
-    GLOBIGNORE=.:..:*.gz:*.bz2
-
+    # compress all uncompressed manpages
     for f in "$dir"/share/man/*/* "$dir"/share/man/*/*/*; do
-        if [ -f "$f" -a ! -L "$f" ]; then
+        if [[ ! "$f" =~ .(bz2|gz)$ ]]  && [[ -f "$f" ]] && [[ ! -L "$f" ]]; then
             if gzip -c -n "$f" > "$f".gz; then
                 rm "$f"
             else
@@ -18,11 +17,13 @@ compressManPages() {
         fi
     done
 
+    # point symlinks to compressed manpages
     for f in "$dir"/share/man/*/* "$dir"/share/man/*/*/*; do
-        if [ -L "$f" -a -f `readlink -f "$f"`.gz ]; then
-            ln -sf `readlink "$f"`.gz "$f".gz && rm "$f"
+        if [[ ! "$f" =~ .(bz2|gz)$ ]] && [[ -L "$f" ]]; then
+            local target="$(readlink -f "$f")"
+            if [[ -f "$target".gz ]]; then
+                ln -sf "$target".gz "$f".gz && rm "$f"
+            fi
         fi
     done
-
-    unset GLOBIGNORE
 }
