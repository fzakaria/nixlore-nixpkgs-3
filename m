From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openbsd: improve package metadata
Date: Mon, 21 Dec 2026 03:46:21 +0000
Message-ID: <605330.patch.b545295f8ec2@nixpkgs.nixlore.dev>
In-Reply-To: <605330@nixpkgs.nixlore.dev>
References: <605330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605330/commits/b545295f8ec2c1ec9ad5b03850df3dafb05095ad
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing descriptions and main programs, fix the umount typo
and narrow platform support where appropriate.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix    |  6 +++++-
 pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix     |  6 +++++-
 pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix       |  6 +++++-
 pkgs/os-specific/bsd/openbsd/pkgs/cat.nix            |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix  |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix            |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix |  2 +-
 .../bsd/openbsd/pkgs/compatHook/package.nix          |  6 +++++-
 pkgs/os-specific/bsd/openbsd/pkgs/cp.nix             |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/csu.nix            |  6 ++++--
 pkgs/os-specific/bsd/openbsd/pkgs/date.nix           |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/dd.nix             |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix       |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/df.nix             |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix   |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix     |  5 +++++
 .../bsd/openbsd/pkgs/disklabel/package.nix           |  8 +++++---
 pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix          |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix     |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/echo.nix           |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/ed.nix             |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/expr.nix           |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix          |  8 +++++---
 pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix   |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix       |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix     |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix |  2 +-
 pkgs/os-specific/bsd/openbsd/pkgs/getent.nix         | 10 +++++++++-
 pkgs/os-specific/bsd/openbsd/pkgs/getty.nix          |  5 ++++-
 pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix       |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/id.nix             |  9 ++++++---
 pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix       |  5 +++++
 .../os-specific/bsd/openbsd/pkgs/include/package.nix |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix   |  1 -
 pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix          |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/kill.nix           |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix         |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix       |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/libc.nix           |  5 ++++-
 .../bsd/openbsd/pkgs/libcMinimal/package.nix         |  4 +++-
 pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix      |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix       |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix    |  9 ++++-----
 pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix         |  8 +++++---
 pkgs/os-specific/bsd/openbsd/pkgs/libm.nix           |  6 ++++--
 pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix      |  5 +++--
 pkgs/os-specific/bsd/openbsd/pkgs/librthread.nix     |  5 +++--
 pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix        |  5 +++--
 pkgs/os-specific/bsd/openbsd/pkgs/ln.nix             |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/login.nix          |  5 ++++-
 pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix   |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix         |  6 +++++-
 pkgs/os-specific/bsd/openbsd/pkgs/ls.nix             |  5 +++++
 .../bsd/openbsd/pkgs/make-rules/package.nix          |  5 ++++-
 .../os-specific/bsd/openbsd/pkgs/makedev/package.nix |  5 ++++-
 pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix |  6 +++++-
 pkgs/os-specific/bsd/openbsd/pkgs/md5.nix            |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix          |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix          | 12 ++++++------
 pkgs/os-specific/bsd/openbsd/pkgs/mount/package.nix  | 10 ++++++----
 .../bsd/openbsd/pkgs/mount_ffs/package.nix           |  9 ++++++---
 .../bsd/openbsd/pkgs/mount_msdos/package.nix         | 12 ++++++------
 .../bsd/openbsd/pkgs/mount_tmpfs/package.nix         |  9 ++++++---
 pkgs/os-specific/bsd/openbsd/pkgs/mt.nix             |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix  |  9 ++++++---
 pkgs/os-specific/bsd/openbsd/pkgs/mv.nix             |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix  | 12 ++++++------
 pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix    | 12 ++++++------
 pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix      |  5 +++++
 .../bsd/openbsd/pkgs/openbsdSetupHook/package.nix    |  5 ++++-
 pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix |  1 -
 pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix  |  5 ++++-
 pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix          |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/ps.nix             |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix            |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix       |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix     |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix         |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/rm.nix             |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix          |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/route.nix          |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix   |  9 ++++-----
 pkgs/os-specific/bsd/openbsd/pkgs/sed.nix            |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix       |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix       |  4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix         |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix          |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix  |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix   |  2 +-
 pkgs/os-specific/bsd/openbsd/pkgs/stty.nix           |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/su.nix             |  5 ++++-
 pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix        |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/sync.nix           |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix    |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix | 10 ++++++----
 pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix        |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/test.nix           |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/top.nix            | 10 +++++++++-
 .../bsd/openbsd/pkgs/ttyflags/package.nix            |  9 ++++++---
 pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix | 12 ++++++------
 pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix         |  5 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/wall.nix           |  5 +++++
 102 files changed, 482 insertions(+), 104 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix b/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix
index 357e7afef270..3074b042ca18 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix
@@ -27,5 +27,9 @@ mkDerivation {
     "LDADD="
   ];
 
-  meta.platforms = lib.platforms.linux;
+  meta = {
+    description = "Generate kernel build directories for OpenBSD";
+    mainProgram = "config";
+    platforms = lib.platforms.linux;
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix b/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
index 23edd03d3cdf..3045dd9efe95 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
@@ -8,5 +8,9 @@ mkDerivation {
 
   buildInputs = [ compat ];
 
-  meta.platforms = lib.platforms.linux;
+  meta = {
+    description = "Generate source code tags for the OpenBSD build";
+    mainProgram = "ctags";
+    platforms = lib.platforms.linux;
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix
index 9fc457d1645a..c8bafc7f29da 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix
@@ -1,5 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.bin/cap_mkdb";
-  meta.mainProgram = "cap_mkdb";
+
+  meta = {
+    description = "Create capability databases";
+    mainProgram = "cap_mkdb";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix
index da33a76ebcbd..dcea46c9e95a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/cat";
+
+  meta = {
+    description = "Concatenate and print files";
+    mainProgram = "cat";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix
index 79a75ecc1d94..2ac18051e0ae 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix
@@ -3,4 +3,9 @@ mkDerivation {
   path = "bin/chmod";
 
   patches = [ ./no-sbin.patch ];
+
+  meta = {
+    description = "Change file modes, ownership and flags";
+    mainProgram = "chmod";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix
index 7664d9e2e6c9..9dc2668e8199 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.bin/cmp";
+
+  meta = {
+    description = "Compare two files";
+    mainProgram = "cmp";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix
index 0705a3624a2d..d5644cf1e7a3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix
@@ -5,7 +5,7 @@ runCommand "openbsd-compat"
     include = ./include;
 
     meta = {
-      description = "Header-only library for running OpenBSD software on Linux";
+      description = "Compatibility headers for building OpenBSD software on Linux";
       platforms = lib.platforms.linux;
       maintainers = with lib.maintainers; [ artemist ];
     };
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix
index 3b6237a0e2e2..e141f03c2f1f 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compatHook/package.nix
@@ -11,5 +11,9 @@ makeSetupHook {
     inherit compat;
     inherit (stdenv.cc) suffixSalt;
   };
-  meta.license = lib.licenses.mit;
+  meta = {
+    description = "Setup hook for OpenBSD compatibility headers on Linux";
+    license = lib.licenses.mit;
+    inherit (compat.meta) platforms;
+  };
 } ./setup-hook.sh
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix
index 97bea47f2159..44e048349ff8 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/cp";
+
+  meta = {
+    description = "Copy files and directories";
+    mainProgram = "cp";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix b/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix
index 34c1183ba8bb..c93e1134e2cd 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   mkDerivation,
   fetchpatch,
   bsdSetupHook,
@@ -28,6 +27,9 @@ mkDerivation {
     install
   ];
   buildInputs = [ include ];
-  meta.platforms = lib.platforms.openbsd;
   extraPaths = [ "libexec/ld.so" ];
+
+  meta = {
+    description = "C runtime startup objects for OpenBSD";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/date.nix b/pkgs/os-specific/bsd/openbsd/pkgs/date.nix
index a72871eaa2c5..bdeeed84cdfe 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/date.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/date.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/date";
+
+  meta = {
+    description = "Display or set the system clock";
+    mainProgram = "date";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix
index 48c26288a7f0..5036923b2c36 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/dd";
+
+  meta = {
+    description = "Convert and copy a file";
+    mainProgram = "dd";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix
index ac400e511106..1086b362a2e1 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.sbin/dev_mkdb";
+
+  meta = {
+    description = "Create the device database";
+    mainProgram = "dev_mkdb";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/df.nix b/pkgs/os-specific/bsd/openbsd/pkgs/df.nix
index 5563e13408b1..4d2c4a27b7b0 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/df.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/df.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/df";
+
+  meta = {
+    description = "Display free disk space";
+    mainProgram = "df";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
index dff762ab7580..a2c047f63016 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
@@ -4,4 +4,8 @@ mkDerivation {
 
   extraPaths = [ "sbin/dhcpleased" ];
 
+  meta = {
+    description = "Control the OpenBSD DHCP client";
+    mainProgram = "dhcpleasectl";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
index 52fba8cabc08..c47a0c3074a1 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
@@ -8,4 +8,9 @@ mkDerivation {
 
   buildInputs = [ libevent ];
   extraNativeBuildInputs = [ byacc ];
+
+  meta = {
+    description = "DHCP client for OpenBSD";
+    mainProgram = "dhcpleased";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix
index 56d8c67af8fd..217220a3b7a3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   mkDerivation,
   mandoc,
 }:
@@ -8,6 +7,9 @@ mkDerivation {
   extraNativeBuildInputs = [
     mandoc
   ];
-  meta.platforms = lib.platforms.openbsd;
-  meta.mainProgram = "disklabel";
+
+  meta = {
+    description = "Read and write disk labels";
+    mainProgram = "disklabel";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix
index 9151044c72a0..267df248665d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "sbin/dmesg";
+
+  meta = {
+    description = "Display the kernel message buffer";
+    mainProgram = "dmesg";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix b/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix
index e486133050e5..54264edff4b2 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/domainname";
+
+  meta = {
+    description = "Display or set the YP domain name";
+    mainProgram = "domainname";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix b/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix
index 438a7b552db3..1dc03679872b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/echo";
+
+  meta = {
+    description = "Write arguments to standard output";
+    mainProgram = "echo";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix
index d897b5f8f122..ac538d60075d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/ed";
+
+  meta = {
+    description = "Line-oriented text editor";
+    mainProgram = "ed";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix b/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix
index e79efb0da57e..ec66a4ad1c1e 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/expr";
+
+  meta = {
+    description = "Evaluate expressions";
+    mainProgram = "expr";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix
index caea3191d387..27058aa5b39f 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix
@@ -1,11 +1,13 @@
 {
-  lib,
   mkDerivation,
   mandoc,
 }:
 mkDerivation {
   path = "sbin/fdisk";
   extraNativeBuildInputs = [ mandoc ];
-  meta.mainProgram = "fdisk";
-  meta.platforms = lib.platforms.openbsd;
+
+  meta = {
+    description = "Edit disk partition tables";
+    mainProgram = "fdisk";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix
index c7a9e307f932..4cdf3309e7ed 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix
@@ -3,4 +3,9 @@ mkDerivation {
   path = "sbin/fsck";
 
   patches = [ ./fsck-path.patch ];
+
+  meta = {
+    description = "Check and repair file systems";
+    mainProgram = "fsck";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix
index 85ff031ad488..b2ae2ff2959e 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix
@@ -5,4 +5,9 @@ mkDerivation {
     "sbin/fsck"
     "sys/ufs/ffs"
   ];
+
+  meta = {
+    description = "Check and repair Fast File Systems";
+    mainProgram = "fsck_ffs";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix
index 103728248610..072609a6e76f 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix
@@ -2,4 +2,9 @@
 mkDerivation {
   path = "sbin/fsck_msdos";
   extraPaths = [ "sbin/fsck" ];
+
+  meta = {
+    description = "Check and repair FAT file systems";
+    mainProgram = "fsck_msdos";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix
index 3d1d63fbb1d0..c6242d634585 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix
@@ -1,10 +1,10 @@
 { lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/getcap";
+
   meta = {
     description = "OpenBSD capability database lookup utility";
     license = lib.licenses.isc;
     mainProgram = "getcap";
-    platforms = lib.platforms.openbsd;
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix
index 4d812f506b4d..afafdda8b6fc 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix
@@ -1 +1,9 @@
-{ mkDerivation }: mkDerivation { path = "usr.bin/getent"; }
+{ mkDerivation }:
+mkDerivation {
+  path = "usr.bin/getent";
+
+  meta = {
+    description = "Look up entries in administrative databases";
+    mainProgram = "getent";
+  };
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
index d01aad009558..36ebb8416f37 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
@@ -17,5 +17,8 @@ mkDerivation {
     cp $BSDSRCDIR/etc/gettytab $out/etc/gettytab
   '';
 
-  meta.mainProgram = "getty";
+  meta = {
+    description = "Set up a terminal and prompt for a login name";
+    mainProgram = "getty";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix b/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix
index d6433e4fc600..51d98acae7df 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/hostname";
+
+  meta = {
+    description = "Display or set the host name";
+    mainProgram = "hostname";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/id.nix b/pkgs/os-specific/bsd/openbsd/pkgs/id.nix
index 97addccf8329..a4bcecd0e95d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/id.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/id.nix
@@ -1,6 +1,9 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "usr.bin/id";
+
+  meta = {
+    description = "Display user and group identities";
+    mainProgram = "id";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix
index b47c28b9c165..d42643321005 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "sbin/ifconfig";
+
+  meta = {
+    description = "Configure network interfaces";
+    mainProgram = "ifconfig";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
index b29bd81fa65b..a7941585b699 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
@@ -64,4 +64,8 @@ mkDerivation {
   postIncludes = ''
     test -s "$out/include/openssl/obj_mac.h"
   '';
+
+  meta = {
+    description = "OpenBSD system headers";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix
index 91f12045b6de..49ea5ed76f95 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/init/package.nix
@@ -18,6 +18,5 @@ mkDerivation {
     description = "OpenBSD system initialization process";
     license = lib.licenses.bsd3;
     mainProgram = "init";
-    platforms = lib.platforms.openbsd;
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix b/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix
index 6248db492ceb..5ba1a146f533 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix
@@ -5,4 +5,9 @@ mkDerivation {
     "sys"
     "usr.bin/ktrace"
   ];
+
+  meta = {
+    description = "Display kernel trace data";
+    mainProgram = "kdump";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix b/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix
index 62fe71e879e9..8432c517db24 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/kill";
+
+  meta = {
+    description = "Send signals to processes";
+    mainProgram = "kill";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix
index 88258006e262..d6bedac25222 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.bin/ktrace";
+
+  meta = {
+    description = "Enable kernel process tracing";
+    mainProgram = "ktrace";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix
index c8c279f1f6a9..9a3ff9a81fcf 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.sbin/kvm_mkdb";
+
+  meta = {
+    description = "Create a kernel symbol database";
+    mainProgram = "kvm_mkdb";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
index f4817d246392..592c769c1098 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
@@ -48,5 +48,8 @@ symlinkJoin {
     fixupPhase
   '';
 
-  meta.platforms = lib.platforms.openbsd;
+  meta = {
+    description = "OpenBSD C library and runtime support libraries";
+    inherit (libcMinimal.meta) maintainers platforms;
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
index 2d8a6317e225..79e32e44c6ad 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
@@ -92,5 +92,7 @@ mkDerivation {
     popd
   '';
 
-  meta.platforms = lib.platforms.openbsd;
+  meta = {
+    description = "Minimal C library for bootstrapping OpenBSD";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix
index 11185d75261a..4b24ddcc5229 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix
@@ -10,4 +10,8 @@ mkDerivation {
     "AWK=${lib.getBin buildPackages.gawk}/bin/awk"
     "HOSTCC=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
   ];
+
+  meta = {
+    description = "Terminal screen handling library";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix
index 9c98075f529c..8f5403243b88 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix
@@ -4,4 +4,8 @@ mkDerivation {
   preInstall = ''
     mkdir -p $out/include
   '';
+
+  meta = {
+    description = "Event notification library";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix
index 245615cc8d87..681ba30da952 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix
@@ -1,7 +1,4 @@
-{
-  lib,
-  mkDerivation,
-}:
+{ mkDerivation }:
 
 mkDerivation {
   path = "gnu/lib/libexecinfo";
@@ -18,5 +15,7 @@ mkDerivation {
     "man"
   ];
 
-  meta.platforms = lib.platforms.openbsd;
+  meta = {
+    description = "Stack backtrace library";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix
index 6fa352705b13..68eae1d4def7 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix
@@ -1,8 +1,10 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "lib/libkvm";
 
   libcMinimal = true;
+
+  meta = {
+    description = "Library for accessing kernel memory";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libm.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libm.nix
index bf7e933a092b..c6c983cae71d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libm.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libm.nix
@@ -1,4 +1,4 @@
-{ lib, mkDerivation }:
+{ mkDerivation }:
 
 mkDerivation {
   path = "lib/libm";
@@ -12,5 +12,7 @@ mkDerivation {
 
   extraPaths = [ "sys" ];
 
-  meta.platforms = lib.platforms.openbsd;
+  meta = {
+    description = "Mathematical functions for the OpenBSD C library";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix b/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix
index d7f759523972..cc7937e90fab 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   buildPackages,
   mkDerivation,
   bsdSetupHook,
@@ -42,5 +41,7 @@ mkDerivation {
   # Without a working preprocessor, rpcgen silently generates empty stubs.
   makeFlags = [ "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp" ];
 
-  meta.platforms = lib.platforms.openbsd;
+  meta = {
+    description = "Remote procedure call service library";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/librthread.nix b/pkgs/os-specific/bsd/openbsd/pkgs/librthread.nix
index 047877348f08..06953a3b72cb 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/librthread.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/librthread.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   mkDerivation,
   libcMinimal,
 }:
@@ -24,5 +23,7 @@ mkDerivation {
     #"sys"
   ];
 
-  meta.platforms = lib.platforms.openbsd;
+  meta = {
+    description = "POSIX threads library for OpenBSD";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix
index fbb3a66a5707..f0113b3610ff 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   mkDerivation,
   libcMinimal,
   bsdSetupHook,
@@ -35,5 +34,7 @@ mkDerivation {
     statHook
   ];
 
-  meta.platforms = lib.platforms.openbsd;
+  meta = {
+    description = "System utility library for OpenBSD";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix
index e4479146da63..ff074bd3f0da 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/ln";
+
+  meta = {
+    description = "Create hard and symbolic links";
+    mainProgram = "ln";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/login.nix b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
index 3b25577225a5..ec0e0dd2a898 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
@@ -2,5 +2,8 @@
 mkDerivation {
   path = "usr.bin/login";
 
-  meta.mainProgram = "login";
+  meta = {
+    description = "Start a user session";
+    mainProgram = "login";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
index 8d1f1841a63e..22d18d188fba 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
@@ -3,4 +3,9 @@ mkDerivation {
   path = "libexec/login_passwd";
 
   makeFlags = [ "BINMODE=0555" ];
+
+  meta = {
+    description = "Password authentication for OpenBSD";
+    mainProgram = "login_passwd";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix b/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix
index c923a8431768..bdf2d1813fee 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix
@@ -17,5 +17,9 @@ mkDerivation {
     install
   ];
 
-  meta.platforms = lib.platforms.unix;
+  meta = {
+    description = "List dependencies between object files";
+    mainProgram = "lorder";
+    platforms = lib.platforms.unix;
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix
index 814064ceaddf..5a41377071e8 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/ls";
+
+  meta = {
+    description = "List directory contents";
+    mainProgram = "ls";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
index 23fbdaed2deb..c063e6d870bc 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
@@ -49,5 +49,8 @@ mkDerivation {
     runHook postInstall
   '';
 
-  meta.platforms = lib.platforms.unix;
+  meta = {
+    description = "OpenBSD make rules";
+    platforms = lib.platforms.unix;
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix
index 48f5b7176b20..915ed2e4c2c3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix
@@ -33,5 +33,8 @@ mkDerivation {
     chmod +x $out/bin/MAKEDEV
   '';
 
-  meta.mainProgram = "MAKEDEV";
+  meta = {
+    description = "Create device files";
+    mainProgram = "MAKEDEV";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
index e2a473a20d1d..adc5a529d841 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
@@ -36,5 +36,9 @@ mkDerivation {
     runHook postInstallCheck
   '';
 
-  meta.platforms = lib.platforms.openbsd ++ lib.platforms.linux;
+  meta = {
+    description = "Create a file system image from a directory tree";
+    mainProgram = "makefs";
+    platforms = lib.platforms.openbsd ++ lib.platforms.linux;
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix b/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix
index 784f150c2622..6ee020528e1a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/md5";
+
+  meta = {
+    description = "Compute checksums and message digests";
+    mainProgram = "md5";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix
index 3f17118a3d81..7e5706d77831 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/mkdir";
+
+  meta = {
+    description = "Create directories";
+    mainProgram = "mkdir";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix
index fcafa37185de..b61afff23df0 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix
@@ -1,9 +1,9 @@
-{
-  lib,
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "sbin/mknod";
-  meta.mainProgram = "mknod";
-  meta.platforms = lib.platforms.openbsd;
+
+  meta = {
+    description = "Create device files and named pipes";
+    mainProgram = "mknod";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mount/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mount/package.nix
index 1fd2d02bf899..30fe815e1226 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mount/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mount/package.nix
@@ -1,9 +1,11 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 
 mkDerivation {
   path = "sbin/mount";
-  meta.mainProgram = "mount";
   patches = [ ./search-path.patch ];
+
+  meta = {
+    description = "Attach file systems to the directory tree";
+    mainProgram = "mount";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mount_ffs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mount_ffs/package.nix
index ca00207f3efd..c491bb55e2bf 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mount_ffs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mount_ffs/package.nix
@@ -1,8 +1,11 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 
 mkDerivation {
   path = "sbin/mount_ffs";
   extraPaths = [ "sbin/mount" ];
+
+  meta = {
+    description = "Mount a Berkeley Fast File System";
+    mainProgram = "mount_ffs";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix
index d5b14a66c9a9..872fe2f4f5d3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix
@@ -1,12 +1,12 @@
-{
-  lib,
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "sbin/mount_msdos";
   extraPaths = [
     "sbin/mount"
   ];
-  meta.mainProgram = "mount_msdos";
-  meta.platforms = lib.platforms.openbsd;
+
+  meta = {
+    description = "Mount a FAT file system";
+    mainProgram = "mount_msdos";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mount_tmpfs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mount_tmpfs/package.nix
index 641efd6df4ed..3fa3c0aa4247 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mount_tmpfs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mount_tmpfs/package.nix
@@ -1,8 +1,11 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 
 mkDerivation {
   path = "sbin/mount_tmpfs";
   extraPaths = [ "sbin/mount" ];
+
+  meta = {
+    description = "Mount a memory file system";
+    mainProgram = "mount_tmpfs";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix
index e9be285a4636..15dbcbd06b79 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/mt";
+
+  meta = {
+    description = "Control magnetic tape drives";
+    mainProgram = "mt";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix
index 733518920c6e..e9ccfd7e1220 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix
@@ -1,6 +1,9 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "usr.sbin/mtree";
+
+  meta = {
+    description = "Map or verify a directory hierarchy";
+    mainProgram = "mtree";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix
index ffdce887d6e5..d85fc042af9e 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/mv";
+
+  meta = {
+    description = "Move or rename files";
+    mainProgram = "mv";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix
index 4aa9c128bf00..f771fe602bfd 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix
@@ -1,7 +1,4 @@
-{
-  lib,
-  mkDerivation,
-}:
+{ mkDerivation }:
 
 mkDerivation {
   path = "sbin/newfs";
@@ -9,6 +6,9 @@ mkDerivation {
     "sbin/mount"
     "sbin/disklabel"
   ];
-  meta.mainProgram = "newfs";
-  meta.platforms = lib.platforms.openbsd;
+
+  meta = {
+    description = "Create a Fast File System";
+    mainProgram = "newfs";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix b/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix
index b25001111705..13bc0e405e21 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix
@@ -1,10 +1,10 @@
-{
-  lib,
-  mkDerivation,
-}:
+{ mkDerivation }:
 
 mkDerivation {
   path = "sbin/newfs_msdos";
-  meta.mainProgram = "newfs_msdos";
-  meta.platforms = lib.platforms.openbsd;
+
+  meta = {
+    description = "Create a FAT file system";
+    mainProgram = "newfs_msdos";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix b/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix
index 177170edb8f8..ef6cb6196df9 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.bin/newsyslog";
+
+  meta = {
+    description = "Rotate log files";
+    mainProgram = "newsyslog";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/package.nix
index 92d02b3a4468..fdc6a939e2bd 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/package.nix
@@ -5,5 +5,8 @@
 
 makeSetupHook {
   name = "openbsd-setup-hook";
-  meta.license = lib.licenses.mit;
+  meta = {
+    description = "Setup hook for building OpenBSD base system packages";
+    license = lib.licenses.mit;
+  };
 } ./setup-hook.sh
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
index 1d93e0dca9f6..990cd6a663df 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
@@ -10,6 +10,5 @@ mkDerivation {
     description = "OpenBSD password-changing utility";
     license = lib.licenses.bsd3;
     mainProgram = "passwd";
-    platforms = lib.platforms.openbsd;
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix
index 3754218f80be..da32ebe45834 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix
@@ -12,5 +12,8 @@ mkDerivation {
     byacc
   ];
 
-  meta.mainProgram = "pfctl";
+  meta = {
+    description = "Control the OpenBSD packet filter";
+    mainProgram = "pfctl";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
index c2bdc355d668..e992acb79774 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.bin/pkill";
+
+  meta = {
+    description = "Find or signal processes by name";
+    mainProgram = "pkill";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
index b214bbdab01c..c56db6421316 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/ps";
+
+  meta = {
+    description = "Display process status";
+    mainProgram = "ps";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix
index aeafbb9b2f2b..78fa36d1b287 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/pwd";
+
+  meta = {
+    description = "Print the working directory";
+    mainProgram = "pwd";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix
index 5329e58e4747..39d01b8b251c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix
@@ -1,4 +1,9 @@
 { mkDerivation, ... }:
 mkDerivation {
   path = "usr.sbin/pwd_mkdb";
+
+  meta = {
+    description = "Generate password databases";
+    mainProgram = "pwd_mkdb";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
index d3c5c94c9cb9..a48cb6c5f0c4 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
@@ -25,4 +25,8 @@ mkDerivation {
 
     runHook postInstall
   '';
+
+  meta = {
+    description = "System startup scripts and network databases for OpenBSD";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix b/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix
index 946f8427b87a..81cac29b9f14 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "sbin/reboot";
+
+  meta = {
+    description = "Stop or restart the system";
+    mainProgram = "reboot";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix
index f96d361368d4..c7b7cd9d5d36 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/rm";
+
+  meta = {
+    description = "Remove files and directories";
+    mainProgram = "rm";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix
index c716c585a579..67d81db430b5 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/rmdir";
+
+  meta = {
+    description = "Remove empty directories";
+    mainProgram = "rmdir";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/route.nix b/pkgs/os-specific/bsd/openbsd/pkgs/route.nix
index dcf6b66c50e1..9b010637a496 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/route.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/route.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "sbin/route";
+
+  meta = {
+    description = "Display and modify routing tables";
+    mainProgram = "route";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
index c4579344542d..d37fea66ee2a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
@@ -1,7 +1,4 @@
-{
-  lib,
-  mkDerivation,
-}:
+{ mkDerivation }:
 
 mkDerivation {
   path = "libexec/ld.so";
@@ -34,5 +31,7 @@ mkDerivation {
     "man"
   ];
 
-  meta.platforms = lib.platforms.openbsd;
+  meta = {
+    description = "Runtime dynamic linker for OpenBSD";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sed.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sed.nix
index e26700688fad..04571e282910 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sed.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sed.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.bin/sed";
+
+  meta = {
+    description = "Stream editor";
+    mainProgram = "sed";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
index a4d53f36627d..dab3ee4e5da0 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
@@ -14,4 +14,9 @@ mkDerivation {
       --replace-fail /sbin/reboot ${reboot}/bin/reboot \
       --replace-fail /usr/bin/wall ${wall}/bin/wall
   '';
+
+  meta = {
+    description = "Schedule a system halt or reboot";
+    mainProgram = "shutdown";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
index 89f7d8c3328d..84046164b9b3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
@@ -4,4 +4,8 @@ mkDerivation {
 
   extraPaths = [ "sbin/slaacd" ];
 
+  meta = {
+    description = "Control IPv6 stateless address autoconfiguration";
+    mainProgram = "slaacctl";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
index 0823eb2288f5..17ad2a00472b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
@@ -6,4 +6,9 @@ mkDerivation {
   path = "sbin/slaacd";
 
   buildInputs = [ libevent ];
+
+  meta = {
+    description = "IPv6 stateless address autoconfiguration daemon";
+    mainProgram = "slaacd";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix
index fcfc313e15a4..9a35fb00655e 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/sleep";
+
+  meta = {
+    description = "Suspend execution for a specified interval";
+    mainProgram = "sleep";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix
index 4b94d7921ceb..1a33a171f9d7 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix
@@ -66,4 +66,9 @@ mkDerivation {
     export LLVM_OBJCOPY="${buildPackages.llvmPackages.llvm}/bin/llvm-objcopy"
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-pointer-sign"
   '';
+
+  meta = {
+    description = "Boot loaders for OpenBSD on amd64";
+    platforms = [ "x86_64-openbsd" ];
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix
index be5dc37f8acf..194d688cf561 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix
@@ -1,10 +1,10 @@
 { lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/stat";
+
   meta = {
     description = "OpenBSD file status utility";
     license = lib.licenses.bsd2;
     mainProgram = "stat";
-    platforms = lib.platforms.openbsd;
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix b/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix
index 79d5132043a7..f0d94cdf692f 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/stty";
+
+  meta = {
+    description = "Display or change terminal settings";
+    mainProgram = "stty";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/su.nix b/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
index 935de8d09038..4ab971bd943a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
@@ -4,5 +4,8 @@ mkDerivation {
 
   makeFlags = [ "BINMODE=0555" ];
 
-  meta.mainProgram = "su";
+  meta = {
+    description = "Run a shell as another user";
+    mainProgram = "su";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix
index 7474c9bf1780..3b24853a5e58 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "sbin/swapctl";
+
+  meta = {
+    description = "Manage swap devices and files";
+    mainProgram = "swapctl";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix
index 20ce42be239d..d6d74b9674b4 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/sync";
+
+  meta = {
+    description = "Flush pending writes to disk";
+    mainProgram = "sync";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
index aad4cc06e4c5..14ddd033dc2b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
@@ -71,4 +71,9 @@
     # stand is in a separate package
     env.SKIPDIR = "stand";
     env.NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument -Wno-visibility";
+
+    meta = {
+      description = "OpenBSD kernel for amd64";
+      platforms = [ "x86_64-openbsd" ];
+    };
   }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
index b351a477f35b..3164bcf1ce99 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
@@ -1,8 +1,10 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "sbin/sysctl";
   patches = [ ./no-perms.patch ];
-  meta.mainProgram = "sysctl";
+
+  meta = {
+    description = "Get or set kernel parameters";
+    mainProgram = "sysctl";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
index 3fa0f8e9cfb8..a394d5fede99 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
@@ -22,4 +22,9 @@ mkDerivation {
       --replace-fail '"/sbin/syslogd"' '"/bin/syslogd"' \
       --replace-fail '"/libexec/syslogd-parent"' '"/bin/syslogd-parent"'
   '';
+
+  meta = {
+    description = "System logging daemon";
+    mainProgram = "syslogd";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/test.nix b/pkgs/os-specific/bsd/openbsd/pkgs/test.nix
index d8d7baae1ad2..96c77ab83b07 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/test.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/test.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/test";
+
+  meta = {
+    description = "Evaluate conditional expressions";
+    mainProgram = "test";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/top.nix b/pkgs/os-specific/bsd/openbsd/pkgs/top.nix
index 3cd374fd6161..624eded1b269 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/top.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/top.nix
@@ -1,6 +1,14 @@
-{ mkDerivation, libcurses }:
+{
+  mkDerivation,
+  libcurses,
+}:
 mkDerivation {
   path = "usr.bin/top";
 
   buildInputs = [ libcurses ];
+
+  meta = {
+    description = "Display system and process statistics";
+    mainProgram = "top";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix
index da0099b6bceb..7e36f8af8994 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix
@@ -1,6 +1,9 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "sbin/ttyflags";
+
+  meta = {
+    description = "Set device-specific flags for terminals";
+    mainProgram = "ttyflags";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix
index c6b80f18f78a..5b4eb13e3219 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix
@@ -1,10 +1,10 @@
-{
-  lib,
-  mkDerivation,
-}:
+{ mkDerivation }:
 
 mkDerivation {
   path = "sbin/umount";
-  meta.mainProgram = "ummount";
-  meta.platforms = lib.platforms.openbsd;
+
+  meta = {
+    description = "Unmount file systems";
+    mainProgram = "umount";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix b/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
index ade24b6f966a..e940e9ba2745 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
@@ -1,4 +1,9 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.bin/vmstat";
+
+  meta = {
+    description = "Report virtual memory and kernel statistics";
+    mainProgram = "vmstat";
+  };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix b/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
index 164d82fbeae7..17ee9bfd84b9 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
@@ -3,4 +3,9 @@ mkDerivation {
   path = "usr.bin/wall";
 
   makeFlags = [ "BINMODE=0555" ];
+
+  meta = {
+    description = "Write a message to logged-in users";
+    mainProgram = "wall";
+  };
 }
