From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] systemd: remove local-fs patch and revert of it
Date: Tue, 21 Apr 2020 09:24:03 +0000
Message-ID: <85664.patch.22bb3a6771cf@nixpkgs.nixlore.dev>
In-Reply-To: <85664@nixpkgs.nixlore.dev>
References: <85664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85664/commits/22bb3a6771cffbc9c8b2044cb01fe9f654c82bb5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...rop-the-dependency-on-local-fs.targe.patch | 32 -------------------
 ...arget-Drop-the-dependency-on-local-f.patch | 27 ----------------
 pkgs/os-specific/linux/systemd/default.nix    |  2 --
 3 files changed, 61 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0024-Revert-sysinit.target-Drop-the-dependency-on-local-f.patch

diff --git a/pkgs/os-specific/linux/systemd/0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch b/pkgs/os-specific/linux/systemd/0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch
deleted file mode 100644
index 6dfd150d325f..000000000000
--- a/pkgs/os-specific/linux/systemd/0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 4e0c6f33ebf49a78abec28d2f4044afb5b8719af Mon Sep 17 00:00:00 2001
-From: Eelco Dolstra <eelco.dolstra@logicblox.com>
-Date: Tue, 8 Jan 2013 15:56:03 +0100
-Subject: [PATCH 02/27] sysinit.target: Drop the dependency on local-fs.target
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
-2.24.1
-
diff --git a/pkgs/os-specific/linux/systemd/0024-Revert-sysinit.target-Drop-the-dependency-on-local-f.patch b/pkgs/os-specific/linux/systemd/0024-Revert-sysinit.target-Drop-the-dependency-on-local-f.patch
deleted file mode 100644
index e24c362ffbde..000000000000
--- a/pkgs/os-specific/linux/systemd/0024-Revert-sysinit.target-Drop-the-dependency-on-local-f.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From d8566028d5e71612d011ff06bb9f4d03d1391e8e Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
-Date: Sun, 22 Sep 2019 21:06:54 +0100
-Subject: [PATCH 24/27] Revert "sysinit.target: Drop the dependency on
- local-fs.target and swap.target"
-
-This reverts commit 5b0b3d004beb45687347ad01fa3b99635d1bdd92.
-
-We removed that patch in our 242 branch, but somehow it landed in 243 back again.
----
- units/sysinit.target | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/units/sysinit.target b/units/sysinit.target
-index 5fe9ad0ec9..b6c16a1412 100644
---- a/units/sysinit.target
-+++ b/units/sysinit.target
-@@ -11,4 +11,5 @@
- Description=System Initialization
- Documentation=man:systemd.special(7)
- Conflicts=emergency.service emergency.target
--After=emergency.service emergency.target
-+Wants=local-fs.target swap.target
-+After=local-fs.target swap.target emergency.service emergency.target
--- 
-2.24.1
-
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 13752f3bbe29..7f43fa37b54c 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -44,7 +44,6 @@ in stdenv.mkDerivation {
 
   patches = [
     ./0001-Start-device-units-for-uninitialised-encrypted-devic.patch
-    ./0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch
     ./0003-Don-t-try-to-unmount-nix-or-nix-store.patch
     ./0004-Fix-NixOS-containers.patch
     ./0005-kmod-static-nodes.service-Don-t-require-lib-modules.patch
@@ -66,7 +65,6 @@ in stdenv.mkDerivation {
     ./0021-add-rootprefix-to-lookup-dir-paths.patch
     ./0022-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch
     ./0023-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
-    ./0024-Revert-sysinit.target-Drop-the-dependency-on-local-f.patch
     ./0027-Start-getty-on-lxc.patch
   ];
 
