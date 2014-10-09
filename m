From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/47] Move share/{man,info,doc} to the corresponding output
Date: Thu, 09 Oct 2014 13:58:13 +0000
Message-ID: <4438.patch.a8fc68a5c024@nixpkgs.nixlore.dev>
In-Reply-To: <4438@nixpkgs.nixlore.dev>
References: <4438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4438/commits/a8fc68a5c02488a2228a1dc4984a3fa6351002eb
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/move-docs.sh | 50 ++++++++++++++++-----
 1 file changed, 38 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/move-docs.sh b/pkgs/build-support/setup-hooks/move-docs.sh
index b3b931935508..c819ee12a9c9 100644
--- a/pkgs/build-support/setup-hooks/move-docs.sh
+++ b/pkgs/build-support/setup-hooks/move-docs.sh
@@ -1,24 +1,50 @@
-# This setup hook automatically moves $out/{man,doc,info} to
-# $out/share.
+# This setup hook moves $out/{man,doc,info} to $out/share; moves
+# $out/share/man to $man/share/man; and moves $out/share/doc to
+# $man/share/doc.
 
 preFixupHooks+=(_moveDocs)
 
-_moveDocs() {
+_moveToShare() {
     forceShare=${forceShare:=man doc info}
-    if [ -z "$forceShare" ]; then return; fi
+    if [ -z "$forceShare" -o -z "$out" ]; then return; fi
 
     for d in $forceShare; do
-        if [ -d "$prefix/$d" ]; then
-            if [ -d "$prefix/share/$d" ]; then
+        if [ -d "$out/$d" ]; then
+            if [ -d "$out/share/$d" ]; then
                 echo "both $d/ and share/$d/ exist!"
             else
-                echo "moving $prefix/$d to $prefix/share/$d"
-                mkdir -p $prefix/share
-                if [ -w $prefix/share ]; then
-                    mv $prefix/$d $prefix/share
-                    ln -s share/$d $prefix
-                fi
+                echo "moving $out/$d to $out/share/$d"
+                mkdir -p $out/share
+                mv $out/$d $out/share/
             fi
         fi
     done
 }
+
+_moveToOutput() {
+    local d="$1"
+    local dst="$2"
+    if [ -z "$dst" -a ! -e $dst/$d ]; then return; fi
+    local output
+    for output in $outputs; do
+        if [ "${!output}" = "$dst" ]; then continue; fi
+        if [ -d "${!output}/$d" ]; then
+            echo "moving ${!output}/$d to $dst/$d"
+            mkdir -p $dst/share
+            mv ${!output}/$d $dst/$d
+            break
+        fi
+    done
+}
+
+_moveDocs() {
+    _moveToShare
+    _moveToOutput share/man "$man"
+    _moveToOutput share/info "$info"
+    _moveToOutput share/doc "$doc"
+
+    # Remove empty share directory.
+    if [ -d "$out/share" ]; then
+        rmdir $out/share 2> /dev/null || true
+    fi
+}
