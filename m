From: "Thomas Kerber" <t.kerber@ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/etc: sanitize /etc setup script
Date: Wed, 30 May 2018 19:06:59 +0000
Message-ID: <41276.patch.22b26d5b49f2@nixpkgs.nixlore.dev>
In-Reply-To: <41276@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276/commits/22b26d5b49f28fb3579a528f68ec98e3aba3a13d
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/etc.nix     | 10 ++++-----
 nixos/modules/system/etc/make-etc.sh | 32 ++++++++++++++--------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 7d43ba07ca57..ba330a5b06c4 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -17,11 +17,11 @@ let
     allowSubstitutes = false;
 
     /* !!! Use toXML. */
-    sources = map (x: x.source) etc';
-    targets = map (x: x.target) etc';
-    modes = map (x: x.mode) etc';
-    users  = map (x: x.user) etc';
-    groups  = map (x: x.group) etc';
+    sources = map (x: escapeShellArg x.source) etc';
+    targets = map (x: escapeShellArg x.target) etc';
+    modes = map (x: escapeShellArg x.mode) etc';
+    users  = map (x: escapeShellArg x.user) etc';
+    groups  = map (x: escapeShellArg x.group) etc';
   };
 
 in
diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
index 1ca4c3046f0e..f1c68685364d 100644
--- a/nixos/modules/system/etc/make-etc.sh
+++ b/nixos/modules/system/etc/make-etc.sh
@@ -3,11 +3,11 @@ source $stdenv/setup
 mkdir -p $out/etc
 
 set -f
-sources_=($sources)
-targets_=($targets)
-modes_=($modes)
-users_=($users)
-groups_=($groups)
+eval "sources_=($sources)"
+eval "targets_=($targets)"
+eval "modes_=($modes)"
+eval "users_=($users)"
+eval "groups_=($groups)"
 set +f
 
 for ((i = 0; i < ${#targets_[@]}; i++)); do
@@ -23,24 +23,24 @@ for ((i = 0; i < ${#targets_[@]}; i++)); do
         done
 
     else
-        
-        mkdir -p $out/etc/$(dirname $target)
-        if ! [ -e $out/etc/$target ]; then
-            ln -s $source $out/etc/$target
+
+        mkdir -p "$out/etc/$(dirname "$target")"
+        if ! [ -e "$out/etc/$target" ]; then
+            ln -s "$source" "$out/etc/$target"
         else
             echo "duplicate entry $target -> $source"
-            if test "$(readlink $out/etc/$target)" != "$source"; then
-                echo "mismatched duplicate entry $(readlink $out/etc/$target) <-> $source"
+            if test "$(readlink "$out/etc/$target")" != "$source"; then
+                echo "mismatched duplicate entry $(readlink "$out/etc/$target") <-> $source"
                 exit 1
             fi
         fi
-        
+
         if test "${modes_[$i]}" != symlink; then
-            echo "${modes_[$i]}"  > $out/etc/$target.mode
-            echo "${users_[$i]}"  > $out/etc/$target.uid
-            echo "${groups_[$i]}" > $out/etc/$target.gid
+            echo "${modes_[$i]}"  > "$out/etc/$target".mode
+            echo "${users_[$i]}"  > "$out/etc/$target".uid
+            echo "${groups_[$i]}" > "$out/etc/$target".gid
         fi
-        
+
     fi
 done
 
