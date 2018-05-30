From: "Thomas Kerber" <t.kerber@ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Revert "nixos/etc: remove unreachable globbing logic."
Date: Wed, 30 May 2018 19:07:02 +0000
Message-ID: <41276.patch.902a89490523@nixpkgs.nixlore.dev>
In-Reply-To: <41276@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276/commits/902a8949052378373834842da98c9bcbabd738d2
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 910bab8add9851ac93ae37421cc1be70b737f27a.
---
 nixos/modules/system/etc/make-etc.sh | 36 ++++++++++++++++++----------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
index a79ab1ac0ed6..8930e082dcf5 100644
--- a/nixos/modules/system/etc/make-etc.sh
+++ b/nixos/modules/system/etc/make-etc.sh
@@ -14,21 +14,33 @@ for ((i = 0; i < ${#targets_[@]}; i++)); do
     source="${sources_[$i]}"
     target="${targets_[$i]}"
 
-    mkdir -p "$out/etc/$(dirname "$target")"
-    if ! [ -e "$out/etc/$target" ]; then
-        ln -s "$source" "$out/etc/$target"
+    if [[ "$source" =~ '*' ]]; then
+
+        # If the source name contains '*', perform globbing.
+        mkdir -p $out/etc/$target
+        for fn in $source; do
+            ln -s "$fn" $out/etc/$target/
+        done
+
     else
-        echo "duplicate entry $target -> $source"
-        if test "$(readlink "$out/etc/$target")" != "$source"; then
-            echo "mismatched duplicate entry $(readlink "$out/etc/$target") <-> $source"
-            exit 1
+
+        mkdir -p "$out/etc/$(dirname "$target")"
+        if ! [ -e "$out/etc/$target" ]; then
+            ln -s "$source" "$out/etc/$target"
+        else
+            echo "duplicate entry $target -> $source"
+            if test "$(readlink "$out/etc/$target")" != "$source"; then
+                echo "mismatched duplicate entry $(readlink "$out/etc/$target") <-> $source"
+                exit 1
+            fi
+        fi
+
+        if test "${modes_[$i]}" != symlink; then
+            echo "${modes_[$i]}"  > "$out/etc/$target".mode
+            echo "${users_[$i]}"  > "$out/etc/$target".uid
+            echo "${groups_[$i]}" > "$out/etc/$target".gid
         fi
-    fi
 
-    if test "${modes_[$i]}" != symlink; then
-        echo "${modes_[$i]}"  > "$out/etc/$target".mode
-        echo "${users_[$i]}"  > "$out/etc/$target".uid
-        echo "${groups_[$i]}" > "$out/etc/$target".gid
     fi
 done
 
