From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Create all /dev nodes in VMs, not just a handful.
Date: Sat, 14 Jul 2012 06:13:28 +0000
Message-ID: <46.patch.ceff6ca94fbb@nixpkgs.nixlore.dev>
In-Reply-To: <46@nixpkgs.nixlore.dev>
References: <46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46/commits/ceff6ca94fbb34ff86472bc725e781e4b098662f
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 31530a940a45..10ea4a0e0b1e 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -49,6 +49,7 @@ rec {
 
       # Copy some coreutils.
       cp ${coreutils}/bin/basename $out/bin
+      cp ${coreutils}/bin/dirname $out/bin
       cp ${coreutils}/bin/mkdir $out/bin
       cp ${coreutils}/bin/mknod $out/bin
       cp ${coreutils}/bin/cat $out/bin
@@ -74,11 +75,13 @@ rec {
     
   createDeviceNodes = dev:
     ''
-      mknod ${dev}/null c 1 3
-      mknod ${dev}/zero c 1 5
-      mknod ${dev}/tty  c 5 0
-      . /sys/class/block/${hd}/uevent
-      mknod ${dev}/${hd} b $MAJOR $MINOR
+      for type in b c; do
+        for f in /sys/dev/$type*/*; do
+          (. $f/uevent
+           mkdir -p `dirname "${dev}/$DEVNAME"`
+           mknod ${dev}/$DEVNAME $type $MAJOR $MINOR)
+        done
+      done
     '';
 
   
