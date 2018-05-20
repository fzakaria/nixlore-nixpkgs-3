From: "pe@pijul.org" <pierre-etienne.meunier@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixing yubikey dynamic link error at boot
Date: Sun, 20 May 2018 08:06:08 +0000
Message-ID: <40805.patch.f8366bf16edd@nixpkgs.nixlore.dev>
In-Reply-To: <40805@nixpkgs.nixlore.dev>
References: <40805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40805/commits/f8366bf16edd4a29fd34d059581675af409f1f00
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix |  3 +++
 nixos/modules/system/boot/stage-1.nix  | 28 +++++++++++++++++---------
 2 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 7ebfdb134d7d..4d390e482f51 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -495,6 +495,9 @@ in
         EOF
         chmod +x $out/bin/openssl-wrap
       ''}
+      find $out/bin $out/lib -type f | while read BIN; do
+        copy_libs $BIN
+      done
     '';
 
     boot.initrd.extraUtilsCommandsTest = ''
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 55bb6d3449c5..31f7c7e6c3e0 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -95,6 +95,18 @@ let
         cp -pdv $1 $out/bin
       }
 
+      copy_libs () {
+          # Copy all of the needed libraries
+          echo "Copying libs for executable $1"
+          for LIB in $(${findLibs}/bin/find-libs $1); do
+            TGT="$out/lib/$(basename $LIB)"
+            if [ ! -f "$TGT" ]; then
+              SRC="$(readlink -e $LIB)"
+              cp -pdv "$SRC" "$TGT"
+            fi
+          done
+      }
+
       # Copy BusyBox.
       for BIN in ${pkgs.busybox}/{s,}bin/*; do
         copy_bin_and_libs $BIN
@@ -142,18 +154,14 @@ let
       ${config.boot.initrd.extraUtilsCommands}
 
       # Copy ld manually since it isn't detected correctly
-      cp -pv ${pkgs.glibc.out}/lib/ld*.so.? $out/lib
+      for LIB in $(ls ${pkgs.glibc.out}/lib/ld*.so.?); do
+        if [[ ! -f $out/lib/$(basename $LIB) ]]; then
+          cp -pv $LIB $out/lib;
+        fi
+      done
 
-      # Copy all of the needed libraries
       find $out/bin $out/lib -type f | while read BIN; do
-        echo "Copying libs for executable $BIN"
-        for LIB in $(${findLibs}/bin/find-libs $BIN); do
-          TGT="$out/lib/$(basename $LIB)"
-          if [ ! -f "$TGT" ]; then
-            SRC="$(readlink -e $LIB)"
-            cp -pdv "$SRC" "$TGT"
-          fi
-        done
+        copy_libs $BIN
       done
 
       # Strip binaries further than normal.
