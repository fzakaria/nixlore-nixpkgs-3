From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemd: drop 0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch
Date: Sun, 22 Sep 2019 15:20:11 +0000
Message-ID: <69253.patch.85dd4eadda5e@nixpkgs.nixlore.dev>
In-Reply-To: <69253@nixpkgs.nixlore.dev>
References: <69253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69253/commits/85dd4eadda5ea5e7aef5998bdeac95ee14ddc5c6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We removed that patch in our 242 branch, but somehow it landed in 243
back again.
---
 ...rop-the-dependency-on-local-fs.targe.patch | 32 -------------------
 pkgs/os-specific/linux/systemd/default.nix    |  1 -
 2 files changed, 33 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch

diff --git a/pkgs/os-specific/linux/systemd/0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch b/pkgs/os-specific/linux/systemd/0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch
deleted file mode 100644
index 82d6102e6a3e..000000000000
--- a/pkgs/os-specific/linux/systemd/0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 5b0b3d004beb45687347ad01fa3b99635d1bdd92 Mon Sep 17 00:00:00 2001
-From: Eelco Dolstra <eelco.dolstra@logicblox.com>
-Date: Tue, 8 Jan 2013 15:56:03 +0100
-Subject: [PATCH 02/24] sysinit.target: Drop the dependency on local-fs.target
- and swap.target
-
-Having all services with DefaultDependencies=yes depend on
-local-fs.target is annoying, because some of those services might be
-necessary to mount local filesystems.  For instance, Charon's
-send-keys feature requires sshd to be running in order to receive LUKS
-encryption keys, which in turn requires dhcpcd, and so on.  So we drop
-this dependency (and swap.target as well for consistency).  If
-services require a specific mount, they should use RequiresMountsFor
-in any case.
----
- units/sysinit.target | 3 +--
- 1 file changed, 1 insertion(+), 2 deletions(-)
-
-diff --git a/units/sysinit.target b/units/sysinit.target
-index b6c16a1412..5fe9ad0ec9 100644
---- a/units/sysinit.target
-+++ b/units/sysinit.target
-@@ -11,5 +11,4 @@
- Description=System Initialization
- Documentation=man:systemd.special(7)
- Conflicts=emergency.service emergency.target
--Wants=local-fs.target swap.target
--After=local-fs.target swap.target emergency.service emergency.target
-+After=emergency.service emergency.target
--- 
-2.23.0
-
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index bb8a5b0a3b5c..0b2853a51776 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -31,7 +31,6 @@ in stdenv.mkDerivation {
 
   patches = [
     ./0001-Start-device-units-for-uninitialised-encrypted-devic.patch
-    ./0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch
     ./0003-Don-t-try-to-unmount-nix-or-nix-store.patch
     ./0004-Start-getty-on-lxc.patch
     ./0005-Fix-NixOS-containers.patch
