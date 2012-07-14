From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Use switch_root instead of chroot in VM init stage1.
Date: Sat, 14 Jul 2012 06:13:27 +0000
Message-ID: <46.patch.f2a080ba1cf3@nixpkgs.nixlore.dev>
In-Reply-To: <46@nixpkgs.nixlore.dev>
References: <46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46/commits/f2a080ba1cf38510659515ea9e663688c07d6070
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 79d8a8bd7ccf..31530a940a45 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -43,6 +43,7 @@ rec {
 
       # Copy some utillinux stuff.
       cp ${utillinux}/bin/mount ${utillinux}/bin/umount $out/bin
+      cp ${utillinux}/sbin/switch_root $out/bin
       cp -pd ${utillinux}/lib/libblkid*.so.* $out/lib
       cp -pd ${utillinux}/lib/libuuid*.so.* $out/lib
 
@@ -81,6 +82,14 @@ rec {
     '';
 
   
+  teardown = writeScript "vm-teardown" ''
+    #! ${initrdUtils}/bin/bash
+    echo $1 > ./tmp/xchg/in-vm-exit
+    mount -o remount,ro dummy .
+    echo DONE
+    halt -d -p -f
+  '';
+
   stage1Init = writeScript "vm-run-stage1" ''
     #! ${initrdUtils}/bin/bash -e
     echo START
@@ -134,7 +143,7 @@ rec {
     fi
 
     mkdir -p /fs/dev
-    mount -o bind /dev /fs/dev
+    mount --move /dev /fs/dev
 
     echo "mounting Nix store..."
     mkdir -p /fs/nix/store
@@ -159,14 +168,8 @@ rec {
     echo "Now running: $command"
     test -n "$command"
 
-    set +e
-    chroot /fs $command $out
-    echo $? > /fs/tmp/xchg/in-vm-exit
-
-    mount -o remount,ro dummy /fs
-
-    echo DONE
-    halt -d -p -f
+    exec switch_root /fs ${initrdUtils}/bin/bash -c "cd / ; $command $out ; ${teardown} \$?"
+    ${teardown} $?
   '';
 
   
