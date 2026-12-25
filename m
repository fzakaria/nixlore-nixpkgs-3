From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmTools: build the initrd with makeInitrdNG
Date: Fri, 25 Dec 2026 19:17:36 +0000
Message-ID: <607347.patch.252b151d94d7@nixpkgs.nixlore.dev>
In-Reply-To: <607347@nixpkgs.nixlore.dev>
References: <607347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607347/commits/252b151d94d763262413e3dc6d83be6c84270b3c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 64 ++++++-------------------------
 1 file changed, 11 insertions(+), 53 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 3b7810cc9cc0..150ca51c6ce0 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -13,7 +13,7 @@
   glibc,
   kmod,
   linux,
-  makeInitrd,
+  makeInitrdNG,
   makeModulesClosure,
   mtdutils,
   rpm,
@@ -23,7 +23,6 @@
   writeScript,
   writeText,
   xz,
-  zstd,
 
   # ----------------------------
   # The following  arguments form the "interface" of `pkgs.vmTools`.
@@ -72,56 +71,12 @@ let
 
   hd = "vda"; # either "sda" or "vda"
 
-  initrdUtils =
-    runCommand "initrd-utils"
-      {
-        nativeBuildInputs = [ buildPackages.nukeReferences ];
-        allowedReferences = [
-          "out"
-          modulesClosure
-        ]; # prevent accidents like glibc being included in the initrd
-      }
-      ''
-        mkdir -p $out/bin
-        mkdir -p $out/lib
-
-        # Copy what we need from Glibc.
-        cp -p \
-          ${stdenv.cc.libc}/lib/ld-*.so.? \
-          ${stdenv.cc.libc}/lib/libc.so.* \
-          ${stdenv.cc.libc}/lib/libm.so.* \
-          ${stdenv.cc.libc}/lib/libresolv.so.* \
-          ${stdenv.cc.libc}/lib/libpthread.so.* \
-          ${zstd.out}/lib/libzstd.so.* \
-          ${xz.out}/lib/liblzma.so.* \
-          $out/lib
-
-        # Copy BusyBox.
-        cp -pd ${busybox}/bin/* $out/bin
-        cp -pd ${kmod}/bin/* $out/bin
-
-        # Run patchelf to make the programs refer to the copied libraries.
-        for i in $out/bin/* $out/lib/*; do if ! test -L $i; then nuke-refs $i; fi; done
-
-        for i in $out/bin/*; do
-            if [ -f "$i" -a ! -L "$i" ]; then
-                echo "patching $i..."
-                patchelf --set-interpreter $out/lib/ld-*.so.? --set-rpath $out/lib $i || true
-            fi
-        done
-
-        find $out/lib -type f \! -name 'ld*.so.?' | while read i; do
-          echo "patching $i..."
-          patchelf --set-rpath $out/lib $i
-        done
-      ''; # */
-
   stage1Init = writeScript "vm-run-stage1" ''
-    #! ${initrdUtils}/bin/ash -e
+    #! ${busybox}/bin/ash -e
 
-    export PATH=${initrdUtils}/bin
+    export PATH=${kmod}/bin:${busybox}/bin
 
-    mkdir /etc
+    mkdir -p /dev /etc /proc /sys
     echo -n > /etc/fstab
 
     mount -t proc none /proc
@@ -202,13 +157,17 @@ let
     exec switch_root /fs $command
   '';
 
-  initrd = makeInitrd {
+  initrd = makeInitrdNG {
     contents = [
       {
-        object = stage1Init;
-        symlink = "/init";
+        source = stage1Init;
+        target = "/init";
       }
+      { source = "${busybox}/bin"; }
+      { source = "${kmod}/bin"; }
+      { source = modulesClosure; }
     ];
+    symlinks = { };
   };
 
   stage2Init = writeScript "vm-run-stage2" ''
@@ -1687,7 +1646,6 @@ in
     fillDiskWithRPMs
     hd
     initrd
-    initrdUtils
     makeImageFromDebDist
     makeImageFromRPMDist
     makeImageTestScript
