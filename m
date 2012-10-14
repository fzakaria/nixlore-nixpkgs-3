From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] - updates from the license discussion in https://github.com/NixOS/nixpkgs/pull/145
Date: Sun, 14 Oct 2012 04:28:08 +0000
Message-ID: <151.patch.85af27fb4286@nixpkgs.nixlore.dev>
In-Reply-To: <151@nixpkgs.nixlore.dev>
References: <151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151/commits/85af27fb42860e7dc3a8623c2f01ca63d470d257
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/spl/default.nix | 14 ++------------
 pkgs/os-specific/linux/zfs/default.nix | 13 -------------
 2 files changed, 2 insertions(+), 25 deletions(-)

diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index 16fe040e7be0..cc07709559c2 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -33,18 +33,8 @@ stdenv.mkDerivation {
     description = "Kernel module driver for solaris porting layer (needed by in-kernel zfs)";
 
     longDescription = ''
-      This kernel module is a porting layer for ZFS to work inside the linux kernel. 
-
-      LICENSE NOTE: the Linux kernel is licensed under the GNU General Public
-      License which is incompatible with ZFS which is licensed under the Sun CDDL.
-      While both the GPL and CDDL are open source licenses their terms are such that
-      it is impossible to simultaneously satisfy both licenses. This means that a
-      single derived work of the Linux kernel and ZFS cannot be legally distributed.
-
-      The ZFS code can be modified to build as a CDDL licensed kernel module
-      which is not distributed as part of the Linux kernel. This makes a Native ZFS
-      on Linux implementation possible if you are willing to download and build it
-      yourself.
+      This kernel module is a porting layer for ZFS to work inside the linux
+      kernel. 
     '';
 
     homepage = http://zfsonlinux.org/;
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 151ec7809cd4..6b5364e59a48 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -29,23 +29,10 @@ stdenv.mkDerivation {
   meta = {
     description = "ZFS Filesystem Linux Kernel module";
     longDescription = ''
-
       ZFS is a filesystem that combines a logical volume manager with a
       Copy-On-Write filesystem with data integrity detection and repair,
       snapshotting, cloning, block devices, deduplication, and more. 
-
-      LICENSE NOTE: the Linux kernel is licensed under the GNU General Public
-      License which is incompatible with ZFS which is licensed under the Sun CDDL.
-      While both the GPL and CDDL are open source licenses their terms are such that
-      it is impossible to simultaneously satisfy both licenses. This means that a
-      single derived work of the Linux kernel and ZFS cannot be legally distributed.
-
-      The ZFS code can be modified to build as a CDDL licensed kernel module
-      which is not distributed as part of the Linux kernel. This makes a Native ZFS
-      on Linux implementation possible if you are willing to download and build it
-      yourself.
       '';
-          
     homepage = http://zfsonlinux.org/;
     license = stdenv.lib.licenses.cddl;
     maintainers = with stdenv.lib.maintainers; [ jcumming ];
