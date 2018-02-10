From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/55] vms module: fix syntax, put infinite timeout
Date: Sat, 10 Feb 2018 22:15:37 +0000
Message-ID: <34823.patch.20ec57ec12ab@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/20ec57ec12ab3c9a0983632da1938814591b2c96
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 29 ++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index df32a9b06bea..b643d25ed3ed 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -266,12 +266,24 @@ let
         fi
       done
       function recurse_in_path() {
-        if [ -f "/nix/store/$1"]; then
+        if [ -L "/nix/store/$1" ]; then
+          if [ ! -f "$store/$1" ]; then
+            dir="$(dirname "$1")"
+            f="$(basename "$1")"
+            cat > "$store/$dir/.virtfs_metadata/$f" <<EOF
+virtfs.uid=0
+virtfs.gid=0
+virtfs.mode=41471
+EOF
+            readlink "/nix/store/$1" > "$store/$dir/.virtfs_metadata/.nixos-module-vms.$f.data"
+            mv "$store/$dir/.virtfs_metadata/.nixos-module-vms.$f.data" "$store/$dir/$f"
+          fi
+        elif [ -f "/nix/store/$1" ]; then
           if [ ! -f "$store/$1" ]; then
             dir="$(dirname "$1")"
             f="$(basename "$1")"
             cp "/nix/store/$1" "$store/$dir/.virtfs_metadata/.nixos-module-vms.$f.data"
-            if ls -lahd "/nix/store/$1" | cut -f 1 -d ' ' | grep 'x'; then
+            if ls -lahd "/nix/store/$1" | cut -f 1 -d ' ' | grep 'x' > /dev/null 2>&1; then
               cat > "$store/$dir/.virtfs_metadata/$f" <<EOF
 virtfs.uid=0
 virtfs.gid=0
@@ -286,17 +298,8 @@ EOF
             fi
             mv "$store/$dir/.virtfs_metadata/.nixos-module-vms.$f.data" "$store/$dir/$f"
           fi
-        elif [ -L "/nix/store/$1" ]; then
-          if [ ! -f "$store/$1" ]; then
-            dir="$(dirname "$1")"
-            f="$(basename "$1")"
-            cat > "$store/$dir/.virtfs_metadata/$f" <<EOF
-virtfs.uid=0
-virtfs.gid=0
-virtfs.mode=41471
-EOF
-            readlink "/nix/store/$1" > "$store/$1"
         elif [ -d "/nix/store/$1" ]; then
+          mkdir "$store/$1" "$store/$1/.virtfs_metadata"
           for path in $(ls "/nix/store/$1"); do
             recurse_in_path "$1/$path"
           done
@@ -304,6 +307,7 @@ EOF
           echo "Unknown file type: /nix/store/$1" >&2
         fi
       }
+      mkdir "$store/.virtfs_metadata"
       for path in $(cat "$targetStore" | sed 's_/nix/store/__'); do
         recurse_in_path "$path"
       done
@@ -431,6 +435,7 @@ in
           User = "vm-${name}";
           Group = "vm-${name}";
           PermissionsStartOnly = "true";
+          TimeoutStartSec = "infinity";
         };
       };
       consoleUnit = name: {
