From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xserver: check case of multiple keyboard layouts
Date: Fri, 30 Jun 2017 07:05:48 +0000
Message-ID: <26984.patch.00d328be1327@nixpkgs.nixlore.dev>
In-Reply-To: <26984@nixpkgs.nixlore.dev>
References: <26984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26984/commits/00d328be1327d98bf4ece3d75f4534e53aec585d
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #26961
---
 nixos/modules/services/x11/xserver.nix | 29 +++++++++++++++++---------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 01bab8fccadb..c6d891529b63 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -651,22 +651,31 @@ in
     system.extraDependencies = singleton (pkgs.runCommand "xkb-layouts-exist" {
       inherit (cfg) layout xkbDir;
     } ''
-      if sed -n -e ':i /^! \(layout\|variant\) *$/ {
-          :l; n; /^!/bi; s/^ *\([^ ]\+\).*/\1/p; tl
-         }' "$xkbDir/rules/base.lst" | grep -qxF "$layout"
-      then
-        touch "$out"
+      IFS=, read -a layouts <<<'${cfg.layout}'
+
+      missing=()
+      for layout in "''${layouts[@]}" ; do
+        if ! sed -n -e ':i /^! \(layout\|variant\) *$/ {
+            :l; n; /^!/bi; s/^ *\([^ ]\+\).*/\1/p; tl
+           }' "$xkbDir/rules/base.lst" | grep -qxF -e "$layout"
+        then
+          missing+=("$layout")
+        fi
+      done
+
+      if [[ ''${#missing[@]} = 0 ]] ; then
+        touch $out
         exit 0
       fi
-
       cat >&2 <<-EOF
 
-      The selected keyboard layout definition does not exist:
+      The selected keyboard layout definitions do not exist:
 
-        $layout
+        ''${missing[@]}
 
-      Set \`services.xserver.layout' to the name of an existing keyboard
-      layout (check $xkbDir/rules/base.lst for options).
+      Set \`services.xserver.layout' to include only names of
+      existing keyboard layouts (check $xkbDir/rules/base.lst
+      for options).
 
       EOF
       exit 1
