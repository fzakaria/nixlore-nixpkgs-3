From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Potential fix for gtk-update-icon-cache hack
Date: Sat, 07 Mar 2015 23:26:53 +0000
Message-ID: <6703.patch.19584956bf52@nixpkgs.nixlore.dev>
In-Reply-To: <6703@nixpkgs.nixlore.dev>
References: <6703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6703/commits/19584956bf524eb10d7d3d4faf0c06732f6f2d7e
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index f3e86bfd2019..7a8aab487108 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -129,10 +129,17 @@ in
               XDG_DATA_DIRS=$out/share $out/bin/update-mime-database -V $out/share/mime > /dev/null
           fi
 
-          if [ -x $out/bin/gtk-update-icon-cache -a -f $out/share/icons/hicolor/index.theme ]; then
-              $out/bin/gtk-update-icon-cache $out/share/icons/hicolor
+          if [ -x $out/bin/gtk-update-icon-cache ]; then
+            OLD_DIR=$(pwd)
+            cd $out/share/icons
+            for icon_dir in * ; do
+              if [ -d "$icon_dir" -a -f $icon_dir/index.theme ]; then
+                $out/bin/gtk-update-icon-cache $icon_dir
+              fi
+            done
+            cd $OLD_DIR
           fi
-
+          
           if [ -x $out/bin/glib-compile-schemas -a -w $out/share/glib-2.0/schemas ]; then
               $out/bin/glib-compile-schemas $out/share/glib-2.0/schemas
           fi
