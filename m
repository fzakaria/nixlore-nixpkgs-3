From: "Thomas Kerber" <t.kerber@ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/etc: remove unreachable globbing logic.
Date: Wed, 30 May 2018 19:07:01 +0000
Message-ID: <41276.patch.910bab8add98@nixpkgs.nixlore.dev>
In-Reply-To: <41276@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276/commits/910bab8add9851ac93ae37421cc1be70b737f27a
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/make-etc.sh | 36 ++++++++++------------------
 1 file changed, 12 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
index 8930e082dcf5..a79ab1ac0ed6 100644
--- a/nixos/modules/system/etc/make-etc.sh
+++ b/nixos/modules/system/etc/make-etc.sh
@@ -14,33 +14,21 @@ for ((i = 0; i < ${#targets_[@]}; i++)); do
     source="${sources_[$i]}"
     target="${targets_[$i]}"
 
-    if [[ "$source" =~ '*' ]]; then
-
-        # If the source name contains '*', perform globbing.
-        mkdir -p $out/etc/$target
-        for fn in $source; do
-            ln -s "$fn" $out/etc/$target/
-        done
-
+    mkdir -p "$out/etc/$(dirname "$target")"
+    if ! [ -e "$out/etc/$target" ]; then
+        ln -s "$source" "$out/etc/$target"
     else
-
-        mkdir -p "$out/etc/$(dirname "$target")"
-        if ! [ -e "$out/etc/$target" ]; then
-            ln -s "$source" "$out/etc/$target"
-        else
-            echo "duplicate entry $target -> $source"
-            if test "$(readlink "$out/etc/$target")" != "$source"; then
-                echo "mismatched duplicate entry $(readlink "$out/etc/$target") <-> $source"
-                exit 1
-            fi
-        fi
-
-        if test "${modes_[$i]}" != symlink; then
-            echo "${modes_[$i]}"  > "$out/etc/$target".mode
-            echo "${users_[$i]}"  > "$out/etc/$target".uid
-            echo "${groups_[$i]}" > "$out/etc/$target".gid
+        echo "duplicate entry $target -> $source"
+        if test "$(readlink "$out/etc/$target")" != "$source"; then
+            echo "mismatched duplicate entry $(readlink "$out/etc/$target") <-> $source"
+            exit 1
         fi
+    fi
 
+    if test "${modes_[$i]}" != symlink; then
+        echo "${modes_[$i]}"  > "$out/etc/$target".mode
+        echo "${users_[$i]}"  > "$out/etc/$target".uid
+        echo "${groups_[$i]}" > "$out/etc/$target".gid
     fi
 done
 
