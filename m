From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openbsd: declare licenses per package
Date: Mon, 21 Dec 2026 03:46:22 +0000
Message-ID: <605330.patch.ff2c51e33d52@nixpkgs.nixlore.dev>
In-Reply-To: <605330@nixpkgs.nixlore.dev>
References: <605330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605330/commits/ff2c51e33d5295aa08bf4c0941441707879973c5
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most OpenBSD packages aren't exclusively BSD-2-Clause licensed.
Drop the default from mkDerivation and declare licenses individually.

Add five missing SPDX licenses and account for the firmware
embedded in the kernel.

Assisted-by: Codex (GPT-6.3-Astra)
---
 lib/licenses/licenses.nix                     | 25 +++++++++++++
 .../bsd/openbsd/pkgs/boot-config.nix          |  6 +++
 .../bsd/openbsd/pkgs/boot-ctags.nix           |  1 +
 .../os-specific/bsd/openbsd/pkgs/cap_mkdb.nix |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/cat.nix     |  3 +-
 .../bsd/openbsd/pkgs/chmod/package.nix        |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix     |  3 +-
 .../bsd/openbsd/pkgs/compat/package.nix       |  1 +
 pkgs/os-specific/bsd/openbsd/pkgs/cp.nix      |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/csu.nix     |  8 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/date.nix    |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/dd.nix      |  3 +-
 .../os-specific/bsd/openbsd/pkgs/dev_mkdb.nix |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/df.nix      |  3 +-
 .../bsd/openbsd/pkgs/dhcpleasectl.nix         |  3 +-
 .../bsd/openbsd/pkgs/dhcpleased.nix           |  7 ++++
 .../bsd/openbsd/pkgs/disklabel/package.nix    |  7 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix   |  3 +-
 .../bsd/openbsd/pkgs/domainname.nix           |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/echo.nix    |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/ed.nix      |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/expr.nix    |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix   |  2 +
 .../bsd/openbsd/pkgs/fsck/package.nix         |  8 +++-
 .../os-specific/bsd/openbsd/pkgs/fsck_ffs.nix |  8 +++-
 .../bsd/openbsd/pkgs/fsck_msdos.nix           |  8 +++-
 pkgs/os-specific/bsd/openbsd/pkgs/getent.nix  |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/getty.nix   |  2 +
 .../os-specific/bsd/openbsd/pkgs/hostname.nix |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/id.nix      |  3 +-
 .../os-specific/bsd/openbsd/pkgs/ifconfig.nix |  9 ++++-
 .../bsd/openbsd/pkgs/include/package.nix      | 20 ++++++++++
 pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix   |  8 +++-
 pkgs/os-specific/bsd/openbsd/pkgs/kill.nix    |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix  |  9 ++++-
 .../os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/libc.nix    | 37 +++++++++----------
 .../bsd/openbsd/pkgs/libcMinimal/package.nix  | 17 +++++++++
 .../bsd/openbsd/pkgs/libcurses.nix            |  1 +
 .../os-specific/bsd/openbsd/pkgs/libevent.nix |  8 +++-
 .../bsd/openbsd/pkgs/libexecinfo.nix          |  8 +++-
 pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix  |  9 ++++-
 pkgs/os-specific/bsd/openbsd/pkgs/libm.nix    | 12 +++++-
 .../bsd/openbsd/pkgs/librpcsvc.nix            |  2 +
 .../bsd/openbsd/pkgs/librthread.nix           | 11 ++++++
 pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix | 10 +++++
 pkgs/os-specific/bsd/openbsd/pkgs/ln.nix      |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/login.nix   |  9 ++++-
 .../bsd/openbsd/pkgs/login_passwd.nix         |  8 +++-
 pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix  |  1 +
 pkgs/os-specific/bsd/openbsd/pkgs/ls.nix      |  9 ++++-
 .../bsd/openbsd/pkgs/make-rules/package.nix   |  2 +
 .../bsd/openbsd/pkgs/makedev/package.nix      |  2 +
 .../bsd/openbsd/pkgs/makefs/package.nix       |  8 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/md5.nix     |  8 +++-
 .../bsd/openbsd/pkgs/mkDerivation.nix         |  1 -
 pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix   |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix   |  8 +++-
 .../bsd/openbsd/pkgs/mount/package.nix        |  3 +-
 .../bsd/openbsd/pkgs/mount_ffs/package.nix    |  3 +-
 .../bsd/openbsd/pkgs/mount_msdos/package.nix  |  8 +++-
 .../bsd/openbsd/pkgs/mount_tmpfs/package.nix  |  8 +++-
 pkgs/os-specific/bsd/openbsd/pkgs/mt.nix      |  3 +-
 .../bsd/openbsd/pkgs/mtree/package.nix        |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/mv.nix      |  3 +-
 .../bsd/openbsd/pkgs/newfs/package.nix        |  8 +++-
 .../bsd/openbsd/pkgs/newfs_msdos.nix          |  3 +-
 .../bsd/openbsd/pkgs/newsyslog.nix            |  8 +++-
 .../bsd/openbsd/pkgs/passwd/package.nix       |  7 +++-
 .../bsd/openbsd/pkgs/pfctl/package.nix        |  8 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix   |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/ps.nix      |  8 +++-
 pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix     |  3 +-
 .../os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix |  3 +-
 .../bsd/openbsd/pkgs/rc/package.nix           |  8 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix  |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/rm.nix      |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix   |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/route.nix   |  8 +++-
 .../bsd/openbsd/pkgs/rtld/package.nix         | 11 +++++-
 pkgs/os-specific/bsd/openbsd/pkgs/sed.nix     |  3 +-
 .../os-specific/bsd/openbsd/pkgs/shutdown.nix |  2 +
 .../os-specific/bsd/openbsd/pkgs/slaacctl.nix |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix  |  7 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix   |  3 +-
 .../bsd/openbsd/pkgs/stand/package.nix        | 13 +++++++
 pkgs/os-specific/bsd/openbsd/pkgs/stty.nix    |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/su.nix      |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/sync.nix    |  3 +-
 .../bsd/openbsd/pkgs/sys/package.nix          | 21 +++++++++++
 .../bsd/openbsd/pkgs/sysctl/package.nix       |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix |  8 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/test.nix    |  8 +++-
 pkgs/os-specific/bsd/openbsd/pkgs/top.nix     |  7 ++++
 .../bsd/openbsd/pkgs/ttyflags/package.nix     |  3 +-
 .../bsd/openbsd/pkgs/umount/package.nix       |  3 +-
 pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix  |  8 +++-
 pkgs/os-specific/bsd/openbsd/pkgs/wall.nix    |  3 +-
 99 files changed, 501 insertions(+), 90 deletions(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 2ea18af306d2..636f242a14bf 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -493,6 +493,11 @@ lib.mapAttrs mkLicense (
       fullName = "Classpath exception 2.0";
     };
 
+    cmuMach = {
+      spdxId = "CMU-Mach";
+      fullName = "CMU Mach License";
+    };
+
     cockroachdb-community-license = {
       fullName = "CockroachDB Community License Agreement";
       url = "https://www.cockroachlabs.com/cockroachdb-community-license/";
@@ -705,6 +710,11 @@ lib.mapAttrs mkLicense (
       fullName = "GCC Runtime Library exception 3.1";
     };
 
+    genericXts = {
+      spdxId = "generic-xts";
+      fullName = "Generic XTS License";
+    };
+
     geogebra = {
       fullName = "GeoGebra Non-Commercial License Agreement";
       url = "https://www.geogebra.org/license";
@@ -1080,6 +1090,11 @@ lib.mapAttrs mkLicense (
       fullName = "lsof License"; # also known as Purdue BSD-Style License
     };
 
+    martinBirgmeier = {
+      spdxId = "Martin-Birgmeier";
+      fullName = "Martin Birgmeier License";
+    };
+
     miros = {
       spdxId = "MirOS";
       fullName = "MirOS License";
@@ -1546,6 +1561,11 @@ lib.mapAttrs mkLicense (
       fullName = "MIT-STK License";
     };
 
+    sunPro = {
+      spdxId = "SunPro";
+      fullName = "SunPro License";
+    };
+
     sustainableUse = {
       spdxId = "SUL-1.0";
       fullName = "Sustainable Use License";
@@ -1791,6 +1811,11 @@ lib.mapAttrs mkLicense (
       url = "https://gitlab.freedesktop.org/xorg/driver/xf86-video-geode/-/blob/d147c3f1b6907ae9db6f12853cedd450537d99d2/COPYING";
     };
 
+    x11DistributeModificationsVariant = {
+      spdxId = "X11-distribute-modifications-variant";
+      fullName = "X11 License Distribution Modification Variant";
+    };
+
     x11NoPermitPersons = {
       spdxId = "X11-no-permit-persons";
       fullName = "X11 no permit persons clause";
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix b/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix
index 3074b042ca18..3fd21da5c1ae 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix
@@ -29,6 +29,12 @@ mkDerivation {
 
   meta = {
     description = "Generate kernel build directories for OpenBSD";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2 # misc.c
+        bsd3
+      ];
     mainProgram = "config";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix b/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
index 3045dd9efe95..9c24b7cff852 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
@@ -10,6 +10,7 @@ mkDerivation {
 
   meta = {
     description = "Generate source code tags for the OpenBSD build";
+    license = lib.licenses.bsd3;
     mainProgram = "ctags";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix
index c8bafc7f29da..d8b0954e86a7 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/cap_mkdb";
 
   meta = {
     description = "Create capability databases";
+    license = lib.licenses.bsd3;
     mainProgram = "cap_mkdb";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix
index dcea46c9e95a..ee60dc195cda 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cat.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/cat";
 
   meta = {
     description = "Concatenate and print files";
+    license = lib.licenses.bsd3;
     mainProgram = "cat";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix
index 2ac18051e0ae..2200172198fb 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/chmod/package.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/chmod";
 
@@ -6,6 +6,7 @@ mkDerivation {
 
   meta = {
     description = "Change file modes, ownership and flags";
+    license = lib.licenses.bsd3;
     mainProgram = "chmod";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix
index 9dc2668e8199..b4e54b564a55 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cmp.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/cmp";
 
   meta = {
     description = "Compare two files";
+    license = lib.licenses.bsd3;
     mainProgram = "cmp";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix
index d5644cf1e7a3..1904de1bbe2b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/package.nix
@@ -6,6 +6,7 @@ runCommand "openbsd-compat"
 
     meta = {
       description = "Compatibility headers for building OpenBSD software on Linux";
+      license = lib.licenses.mit;
       platforms = lib.platforms.linux;
       maintainers = with lib.maintainers; [ artemist ];
     };
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix
index 44e048349ff8..53e830dfc30a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cp.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/cp";
 
   meta = {
     description = "Copy files and directories";
+    license = lib.licenses.bsd3;
     mainProgram = "cp";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix b/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix
index c93e1134e2cd..d86e3af2551f 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/csu.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   fetchpatch,
   bsdSetupHook,
@@ -31,5 +32,12 @@ mkDerivation {
 
   meta = {
     description = "C runtime startup objects for OpenBSD";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2 # boot.h
+        bsdOriginal # crt0.c and crtbegin.c
+        isc # extern.h
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/date.nix b/pkgs/os-specific/bsd/openbsd/pkgs/date.nix
index bdeeed84cdfe..61a0f8917fdb 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/date.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/date.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/date";
 
   meta = {
     description = "Display or set the system clock";
+    license = lib.licenses.bsd3;
     mainProgram = "date";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix
index 5036923b2c36..a9257c0cdf1a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dd.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/dd";
 
   meta = {
     description = "Convert and copy a file";
+    license = lib.licenses.bsd3;
     mainProgram = "dd";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix
index 1086b362a2e1..94af7e6db3a0 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dev_mkdb.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.sbin/dev_mkdb";
 
   meta = {
     description = "Create the device database";
+    license = lib.licenses.bsd3;
     mainProgram = "dev_mkdb";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/df.nix b/pkgs/os-specific/bsd/openbsd/pkgs/df.nix
index 4d2c4a27b7b0..2426e36cec10 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/df.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/df.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/df";
 
   meta = {
     description = "Display free disk space";
+    license = lib.licenses.bsd3;
     mainProgram = "df";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
index a2c047f63016..0fcb7b2c99fb 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleasectl.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.sbin/dhcpleasectl";
 
@@ -6,6 +6,7 @@ mkDerivation {
 
   meta = {
     description = "Control the OpenBSD DHCP client";
+    license = lib.licenses.isc;
     mainProgram = "dhcpleasectl";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
index c47a0c3074a1..a3e4ce9b2980 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   libevent,
   byacc,
@@ -11,6 +12,12 @@ mkDerivation {
 
   meta = {
     description = "DHCP client for OpenBSD";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        isc
+      ];
     mainProgram = "dhcpleased";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix
index 217220a3b7a3..7bc951ab7a06 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   mandoc,
 }:
@@ -10,6 +11,12 @@ mkDerivation {
 
   meta = {
     description = "Read and write disk labels";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        isc
+      ];
     mainProgram = "disklabel";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix
index 267df248665d..6f658fd30251 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/dmesg";
 
   meta = {
     description = "Display the kernel message buffer";
+    license = lib.licenses.bsd3;
     mainProgram = "dmesg";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix b/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix
index 54264edff4b2..2f9648fe7a4b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/domainname.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/domainname";
 
   meta = {
     description = "Display or set the YP domain name";
+    license = lib.licenses.bsd3;
     mainProgram = "domainname";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix b/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix
index 1dc03679872b..f51b870ca00b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/echo.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/echo";
 
   meta = {
     description = "Write arguments to standard output";
+    license = lib.licenses.bsd3;
     mainProgram = "echo";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix
index ac538d60075d..45f58d103278 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ed.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/ed";
 
   meta = {
     description = "Line-oriented text editor";
+    license = lib.licenses.bsd2;
     mainProgram = "ed";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix b/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix
index ec66a4ad1c1e..691dd6084b7d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/expr.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/expr";
 
   meta = {
     description = "Evaluate expressions";
+    license = lib.licenses.publicDomain;
     mainProgram = "expr";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix
index 27058aa5b39f..b6c23ef6a84c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   mandoc,
 }:
@@ -8,6 +9,7 @@ mkDerivation {
 
   meta = {
     description = "Edit disk partition tables";
+    license = lib.licenses.isc;
     mainProgram = "fdisk";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix
index 4cdf3309e7ed..43de4e0fe06c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck/package.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/fsck";
 
@@ -6,6 +6,12 @@ mkDerivation {
 
   meta = {
     description = "Check and repair file systems";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+      ];
     mainProgram = "fsck";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix
index b2ae2ff2959e..879439ad412f 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/fsck_ffs";
   extraPaths = [
@@ -8,6 +8,12 @@ mkDerivation {
 
   meta = {
     description = "Check and repair Fast File Systems";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        free # extern.h has a nonstandard BSD notice
+      ];
     mainProgram = "fsck_ffs";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix
index 072609a6e76f..f40a89effdc3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix
@@ -1,10 +1,16 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/fsck_msdos";
   extraPaths = [ "sbin/fsck" ];
 
   meta = {
     description = "Check and repair FAT file systems";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3 # fsutil.c from fsck
+      ];
     mainProgram = "fsck_msdos";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix
index afafdda8b6fc..65a94c810e0c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getent.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/getent";
 
   meta = {
     description = "Look up entries in administrative databases";
+    license = lib.licenses.bsd2;
     mainProgram = "getent";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
index 36ebb8416f37..aaf55137495f 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   login,
 }:
@@ -19,6 +20,7 @@ mkDerivation {
 
   meta = {
     description = "Set up a terminal and prompt for a login name";
+    license = lib.licenses.bsd3;
     mainProgram = "getty";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix b/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix
index 51d98acae7df..88d884f297e0 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/hostname.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/hostname";
 
   meta = {
     description = "Display or set the host name";
+    license = lib.licenses.bsd3;
     mainProgram = "hostname";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/id.nix b/pkgs/os-specific/bsd/openbsd/pkgs/id.nix
index a4bcecd0e95d..45099bd02f9b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/id.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/id.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/id";
 
   meta = {
     description = "Display user and group identities";
+    license = lib.licenses.bsd3;
     mainProgram = "id";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix
index d42643321005..0b022c511f51 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ifconfig.nix
@@ -1,9 +1,16 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/ifconfig";
 
   meta = {
     description = "Configure network interfaces";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        isc
+      ];
     mainProgram = "ifconfig";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
index a7941585b699..c22c0627fd18 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   makeMinimal,
   bsdSetupHook,
@@ -67,5 +68,24 @@ mkDerivation {
 
   meta = {
     description = "OpenBSD system headers";
+    license =
+      with lib.licenses;
+      AND [
+        bsd1
+        bsd2
+        bsd3
+        bsdOriginal
+        cmuMach
+        free # Additional notices in device and crypto headers
+        genericXts
+        hpndSellVariant
+        isc
+        mit
+        openssl # LibreSSL headers
+        publicDomain
+        sunPro # math.h
+        x11DistributeModificationsVariant # curses.h
+        zlib
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix b/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix
index 5ba1a146f533..dc8e82d4c9cf 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/kdump.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/kdump";
   extraPaths = [
@@ -8,6 +8,12 @@ mkDerivation {
 
   meta = {
     description = "Display kernel trace data";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        isc
+      ];
     mainProgram = "kdump";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix b/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix
index 8432c517db24..541fdfe51db1 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/kill.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/kill";
 
   meta = {
     description = "Send signals to processes";
+    license = lib.licenses.bsd3;
     mainProgram = "kill";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix
index d6bedac25222..149cea70f278 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ktrace.nix
@@ -1,9 +1,16 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/ktrace";
 
   meta = {
     description = "Enable kernel process tracing";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        isc
+      ];
     mainProgram = "ktrace";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix
index 9a3ff9a81fcf..d4cafb3079f3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/kvm_mkdb.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.sbin/kvm_mkdb";
 
   meta = {
     description = "Create a kernel symbol database";
+    license = lib.licenses.bsd3;
     mainProgram = "kvm_mkdb";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
index 592c769c1098..534e23aec4c3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
@@ -13,6 +13,18 @@
   version,
 }:
 
+let
+  libraries = [
+    libcMinimal
+    libm
+    librthread
+    librpcsvc
+    libutil
+    libexecinfo
+    libkvm
+  ]
+  ++ (lib.optional (!stdenvNoLibc.hostPlatform.isStatic) rtld);
+in
 symlinkJoin {
   pname = "libc-openbsd";
   inherit version;
@@ -23,25 +35,11 @@ symlinkJoin {
     "man"
   ];
 
-  paths =
-    lib.concatMap
-      (p: [
-        (lib.getDev p)
-        (lib.getLib p)
-        (lib.getMan p)
-      ])
-      (
-        [
-          libcMinimal
-          libm
-          librthread
-          librpcsvc
-          libutil
-          libexecinfo
-          libkvm
-        ]
-        ++ (lib.optional (!stdenvNoLibc.hostPlatform.isStatic) rtld)
-      );
+  paths = lib.concatMap (p: [
+    (lib.getDev p)
+    (lib.getLib p)
+    (lib.getMan p)
+  ]) libraries;
 
   postBuild = ''
     rm -r "$out/nix-support"
@@ -50,6 +48,7 @@ symlinkJoin {
 
   meta = {
     description = "OpenBSD C library and runtime support libraries";
+    license = lib.licenses.AND (map (p: p.meta.license) libraries);
     inherit (libcMinimal.meta) maintainers platforms;
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
index 79e32e44c6ad..90ad09f02bae 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
@@ -94,5 +94,22 @@ mkDerivation {
 
   meta = {
     description = "Minimal C library for bootstrapping OpenBSD";
+    license =
+      with lib.licenses;
+      AND [
+        include.meta.license
+        csu.meta.license
+        bsd1
+        bsd2
+        bsd3
+        bsdOriginal
+        cmuMach
+        free # wcsdup.c
+        isc
+        martinBirgmeier # rand48
+        mit
+        publicDomain
+        smlnj # gdtoa
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix
index 4b24ddcc5229..7bdf84ba8e0d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libcurses.nix
@@ -13,5 +13,6 @@ mkDerivation {
 
   meta = {
     description = "Terminal screen handling library";
+    license = lib.licenses.x11DistributeModificationsVariant;
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix
index 8f5403243b88..b005d229109a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libevent.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "lib/libevent";
   preInstall = ''
@@ -7,5 +7,11 @@ mkDerivation {
 
   meta = {
     description = "Event notification library";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        isc # evbuffer_new.3
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix
index 681ba30da952..28b2aa03b779 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "gnu/lib/libexecinfo";
@@ -17,5 +17,11 @@ mkDerivation {
 
   meta = {
     description = "Stack backtrace library";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        (WITH asl20 llvm-exception) # Includes LLVM libunwind objects
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix
index 68eae1d4def7..73ad348e8844 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libkvm.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "lib/libkvm";
 
@@ -6,5 +6,12 @@ mkDerivation {
 
   meta = {
     description = "Library for accessing kernel memory";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        isc
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libm.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libm.nix
index c6c983cae71d..ab151fcdadbf 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libm.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libm.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "lib/libm";
@@ -14,5 +14,15 @@ mkDerivation {
 
   meta = {
     description = "Mathematical functions for the OpenBSD C library";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        bsdOriginal # e_exp.S
+        isc
+        publicDomain
+        sunPro # fdlibm
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix b/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix
index cc7937e90fab..eb66638550fb 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/librpcsvc.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildPackages,
   mkDerivation,
   bsdSetupHook,
@@ -43,5 +44,6 @@ mkDerivation {
 
   meta = {
     description = "Remote procedure call service library";
+    license = lib.licenses.bsd3;
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/librthread.nix b/pkgs/os-specific/bsd/openbsd/pkgs/librthread.nix
index 06953a3b72cb..cf9bf0b8be16 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/librthread.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/librthread.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   libcMinimal,
 }:
@@ -25,5 +26,15 @@ mkDerivation {
 
   meta = {
     description = "POSIX threads library for OpenBSD";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        bsdOriginal # pthread manual pages
+        free # rthread_fork.c has a nonstandard BSD notice
+        isc
+        publicDomain
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix
index f0113b3610ff..088349a8d694 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libutil.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   libcMinimal,
   bsdSetupHook,
@@ -36,5 +37,14 @@ mkDerivation {
 
   meta = {
     description = "System utility library for OpenBSD";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        bsdOriginal # check_expire.c
+        isc
+        tcpWrappers # login_fbtab.c and login_fbtab.3
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix
index ff074bd3f0da..5e22ebb4644c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ln.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/ln";
 
   meta = {
     description = "Create hard and symbolic links";
+    license = lib.licenses.bsd3;
     mainProgram = "ln";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/login.nix b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
index ec0e0dd2a898..1a6901306158 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
@@ -1,9 +1,16 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/login";
 
   meta = {
     description = "Start a user session";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        bsdOriginal
+        isc
+      ];
     mainProgram = "login";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
index 22d18d188fba..05e723af8a03 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "libexec/login_passwd";
 
@@ -6,6 +6,12 @@ mkDerivation {
 
   meta = {
     description = "Password authentication for OpenBSD";
+    license =
+      with lib.licenses;
+      AND [
+        bsdOriginal
+        isc # login_passwd.8
+      ];
     mainProgram = "login_passwd";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix b/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix
index bdf2d1813fee..76528cd6aeba 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix
@@ -19,6 +19,7 @@ mkDerivation {
 
   meta = {
     description = "List dependencies between object files";
+    license = lib.licenses.bsd3;
     mainProgram = "lorder";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix
index 5a41377071e8..87c446ac9a84 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ls.nix
@@ -1,9 +1,16 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/ls";
 
   meta = {
     description = "List directory contents";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        isc
+        publicDomain # main.c
+      ];
     mainProgram = "ls";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
index c063e6d870bc..1e9a667d647c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
@@ -51,6 +51,8 @@ mkDerivation {
 
   meta = {
     description = "OpenBSD make rules";
+    # The makefiles have no explicit license. See https://www.openbsd.org/policy.html
+    license = lib.licenses.free;
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix
index 915ed2e4c2c3..01e1667f2318 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   runtimeShell,
   m4,
@@ -35,6 +36,7 @@ mkDerivation {
 
   meta = {
     description = "Create device files";
+    license = lib.licenses.isc;
     mainProgram = "MAKEDEV";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
index adc5a529d841..787c986b8a64 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
@@ -38,6 +38,14 @@ mkDerivation {
 
   meta = {
     description = "Create a file system image from a directory tree";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        bsdOriginal
+        unicode-dfs-2015 # Case folding data in msdosfs_unicode.c
+      ];
     mainProgram = "makefs";
     platforms = lib.platforms.openbsd ++ lib.platforms.linux;
   };
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix b/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix
index 6ee020528e1a..470edc7a2885 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/md5.nix
@@ -1,9 +1,15 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/md5";
 
   meta = {
     description = "Compute checksums and message digests";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3 # cksum.1
+        isc
+      ];
     mainProgram = "md5";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
index ce1d2419af43..c13373132b37 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
@@ -107,7 +107,6 @@ lib.makeOverridable (
           iamanaws
         ];
         platforms = lib.platforms.openbsd;
-        license = lib.licenses.bsd2;
       }
       // attrs.meta or { };
     }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix
index 7e5706d77831..29f8f020a4dc 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkdir.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/mkdir";
 
   meta = {
     description = "Create directories";
+    license = lib.licenses.bsd3;
     mainProgram = "mkdir";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix
index b61afff23df0..a9a4e8b16b34 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mknod.nix
@@ -1,9 +1,15 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/mknod";
 
   meta = {
     description = "Create device files and named pipes";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3 # mknod.8
+        isc
+      ];
     mainProgram = "mknod";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mount/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mount/package.nix
index 30fe815e1226..55b644c56ef2 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mount/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mount/package.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "sbin/mount";
@@ -6,6 +6,7 @@ mkDerivation {
 
   meta = {
     description = "Attach file systems to the directory tree";
+    license = lib.licenses.bsd3;
     mainProgram = "mount";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mount_ffs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mount_ffs/package.nix
index c491bb55e2bf..80c67212dc2e 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mount_ffs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mount_ffs/package.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "sbin/mount_ffs";
@@ -6,6 +6,7 @@ mkDerivation {
 
   meta = {
     description = "Mount a Berkeley Fast File System";
+    license = lib.licenses.bsd3;
     mainProgram = "mount_ffs";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix
index 872fe2f4f5d3..ca6f90ee1e84 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/mount_msdos";
   extraPaths = [
@@ -7,6 +7,12 @@ mkDerivation {
 
   meta = {
     description = "Mount a FAT file system";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3 # getmntopts.c from mount
+        bsdOriginal
+      ];
     mainProgram = "mount_msdos";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mount_tmpfs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mount_tmpfs/package.nix
index 3fa3c0aa4247..519ad2a7693d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mount_tmpfs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mount_tmpfs/package.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "sbin/mount_tmpfs";
@@ -6,6 +6,12 @@ mkDerivation {
 
   meta = {
     description = "Mount a memory file system";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3 # getmntopts.c from mount
+      ];
     mainProgram = "mount_tmpfs";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix
index 15dbcbd06b79..0f90edf40c89 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mt.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/mt";
 
   meta = {
     description = "Control magnetic tape drives";
+    license = lib.licenses.bsd3;
     mainProgram = "mt";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix
index e9ccfd7e1220..eed28a448234 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mtree/package.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.sbin/mtree";
 
   meta = {
     description = "Map or verify a directory hierarchy";
+    license = lib.licenses.bsd3;
     mainProgram = "mtree";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix
index d85fc042af9e..ceb909f32391 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mv.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/mv";
 
   meta = {
     description = "Move or rename files";
+    license = lib.licenses.bsd3;
     mainProgram = "mv";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix
index f771fe602bfd..bd4c3462af02 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "sbin/newfs";
@@ -9,6 +9,12 @@ mkDerivation {
 
   meta = {
     description = "Create a Fast File System";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+      ];
     mainProgram = "newfs";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix b/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix
index 13bc0e405e21..e3e959c5d169 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix
@@ -1,10 +1,11 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "sbin/newfs_msdos";
 
   meta = {
     description = "Create a FAT file system";
+    license = lib.licenses.bsd2;
     mainProgram = "newfs_msdos";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix b/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix
index ef6cb6196df9..5c5dbd9a6035 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/newsyslog.nix
@@ -1,9 +1,15 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/newsyslog";
 
   meta = {
     description = "Rotate log files";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        isc
+      ];
     mainProgram = "newsyslog";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
index 990cd6a663df..1eb4d4191450 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
@@ -8,7 +8,12 @@ mkDerivation {
 
   meta = {
     description = "OpenBSD password-changing utility";
-    license = lib.licenses.bsd3;
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        bsdOriginal # pwd_check.c
+      ];
     mainProgram = "passwd";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix
index da32ebe45834..495ce45d027c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   byacc,
 }:
@@ -14,6 +15,13 @@ mkDerivation {
 
   meta = {
     description = "Control the OpenBSD packet filter";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        isc
+      ];
     mainProgram = "pfctl";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
index e992acb79774..d6451d2985c0 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/pkill";
 
   meta = {
     description = "Find or signal processes by name";
+    license = lib.licenses.bsd2;
     mainProgram = "pkill";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
index c56db6421316..5c9021868b26 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
@@ -1,9 +1,15 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/ps";
 
   meta = {
     description = "Display process status";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        isc
+      ];
     mainProgram = "ps";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix
index 78fa36d1b287..4c1279f8a790 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pwd.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/pwd";
 
   meta = {
     description = "Print the working directory";
+    license = lib.licenses.bsd3;
     mainProgram = "pwd";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix
index 39d01b8b251c..09a67b47abb8 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pwd_mkdb.nix
@@ -1,9 +1,10 @@
-{ mkDerivation, ... }:
+{ lib, mkDerivation, ... }:
 mkDerivation {
   path = "usr.sbin/pwd_mkdb";
 
   meta = {
     description = "Generate password databases";
+    license = lib.licenses.bsd3;
     mainProgram = "pwd_mkdb";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
index a48cb6c5f0c4..59693940bebc 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rc/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   bsdSetupHook,
 }:
@@ -28,5 +29,12 @@ mkDerivation {
 
   meta = {
     description = "System startup scripts and network databases for OpenBSD";
+    license =
+      with lib.licenses;
+      AND [
+        cc0 # IANA protocol and service assignments
+        isc # rc.d/rc.subr
+        free # rc and netstart specify no license. See https://www.openbsd.org/policy.html
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix b/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix
index 81cac29b9f14..cb1169a36101 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/reboot.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/reboot";
 
   meta = {
     description = "Stop or restart the system";
+    license = lib.licenses.bsd3;
     mainProgram = "reboot";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix
index c7b7cd9d5d36..46cde51a3f46 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rm.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/rm";
 
   meta = {
     description = "Remove files and directories";
+    license = lib.licenses.bsd3;
     mainProgram = "rm";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix
index 67d81db430b5..8999a113648f 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rmdir.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/rmdir";
 
   meta = {
     description = "Remove empty directories";
+    license = lib.licenses.bsd3;
     mainProgram = "rmdir";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/route.nix b/pkgs/os-specific/bsd/openbsd/pkgs/route.nix
index 9b010637a496..40d9f2dc3672 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/route.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/route.nix
@@ -1,9 +1,15 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/route";
 
   meta = {
     description = "Display and modify routing tables";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        isc
+      ];
     mainProgram = "route";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
index d37fea66ee2a..6dbe10e7facc 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "libexec/ld.so";
@@ -33,5 +33,14 @@ mkDerivation {
 
   meta = {
     description = "Runtime dynamic linker for OpenBSD";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        bsdOriginal # sod.c and ld.so.1
+        isc
+        publicDomain # ffs.c from libc
+      ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sed.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sed.nix
index 04571e282910..c88ec4d4ad95 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sed.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sed.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/sed";
 
   meta = {
     description = "Stream editor";
+    license = lib.licenses.bsd3;
     mainProgram = "sed";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
index dab3ee4e5da0..fe773cfe6dba 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   reboot,
   wall,
@@ -17,6 +18,7 @@ mkDerivation {
 
   meta = {
     description = "Schedule a system halt or reboot";
+    license = lib.licenses.bsd3;
     mainProgram = "shutdown";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
index 84046164b9b3..01a8c406a0d6 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/slaacctl.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.sbin/slaacctl";
 
@@ -6,6 +6,7 @@ mkDerivation {
 
   meta = {
     description = "Control IPv6 stateless address autoconfiguration";
+    license = lib.licenses.isc;
     mainProgram = "slaacctl";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
index 17ad2a00472b..de425aba5e30 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   libevent,
 }:
@@ -9,6 +10,12 @@ mkDerivation {
 
   meta = {
     description = "IPv6 stateless address autoconfiguration daemon";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        isc
+      ];
     mainProgram = "slaacd";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix
index 9a35fb00655e..9b526ec31faa 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sleep.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/sleep";
 
   meta = {
     description = "Suspend execution for a specified interval";
+    license = lib.licenses.bsd3;
     mainProgram = "sleep";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix
index 1a33a171f9d7..36a12a16632b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   stdenv,
   buildPackages,
@@ -69,6 +70,18 @@ mkDerivation {
 
   meta = {
     description = "Boot loaders for OpenBSD on amd64";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        bsdOriginal
+        cmuMach # gateA20.c
+        genericXts # aes_xts.c
+        isc
+        publicDomain
+        zlib
+      ];
     platforms = [ "x86_64-openbsd" ];
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix b/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix
index f0d94cdf692f..19540af1696c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/stty.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/stty";
 
   meta = {
     description = "Display or change terminal settings";
+    license = lib.licenses.bsd3;
     mainProgram = "stty";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/su.nix b/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
index 4ab971bd943a..19415e37c015 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/su";
 
@@ -6,6 +6,7 @@ mkDerivation {
 
   meta = {
     description = "Run a shell as another user";
+    license = lib.licenses.bsd3;
     mainProgram = "su";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix b/pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix
index 3b24853a5e58..b342a80375af 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/swapctl.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/swapctl";
 
   meta = {
     description = "Manage swap devices and files";
+    license = lib.licenses.bsd2;
     mainProgram = "swapctl";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix
index d6d74b9674b4..100d5c369994 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sync.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/sync";
 
   meta = {
     description = "Flush pending writes to disk";
+    license = lib.licenses.bsd3;
     mainProgram = "sync";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
index 14ddd033dc2b..5eaf943f9180 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildPackages,
   stdenvNoLibc,
   overrideCC,
@@ -74,6 +75,26 @@
 
     meta = {
       description = "OpenBSD kernel for amd64";
+      license =
+        with lib.licenses;
+        AND [
+          bsd2
+          bsd3
+          bsdOriginal
+          cmuMach
+          free # Additional driver and early SSLeay notices
+          genericXts
+          hpndSellVariant
+          isc
+          mit # DRM
+          publicDomain
+          unfreeRedistributableFirmware # Embedded QLogic firmware
+          zlib
+        ];
+      sourceProvenance = with lib.sourceTypes; [
+        fromSource
+        binaryFirmware
+      ];
       platforms = [ "x86_64-openbsd" ];
     };
   }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
index 3164bcf1ce99..dc7fdf6674b4 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
@@ -1,10 +1,11 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/sysctl";
   patches = [ ./no-perms.patch ];
 
   meta = {
     description = "Get or set kernel parameters";
+    license = lib.licenses.bsd3;
     mainProgram = "sysctl";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
index a394d5fede99..4567f9ee81b3 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   libressl,
   libevent,
@@ -25,6 +26,13 @@ mkDerivation {
 
   meta = {
     description = "System logging daemon";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        isc
+      ];
     mainProgram = "syslogd";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/test.nix b/pkgs/os-specific/bsd/openbsd/pkgs/test.nix
index 96c77ab83b07..c77a8f3fc4c7 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/test.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/test.nix
@@ -1,9 +1,15 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "bin/test";
 
   meta = {
     description = "Evaluate conditional expressions";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3 # test.1
+        publicDomain # test.c
+      ];
     mainProgram = "test";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/top.nix b/pkgs/os-specific/bsd/openbsd/pkgs/top.nix
index 624eded1b269..09dfaca96d40 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/top.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/top.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   libcurses,
 }:
@@ -9,6 +10,12 @@ mkDerivation {
 
   meta = {
     description = "Display system and process statistics";
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+      ];
     mainProgram = "top";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix
index 7e36f8af8994..68fa03188e0c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ttyflags/package.nix
@@ -1,9 +1,10 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "sbin/ttyflags";
 
   meta = {
     description = "Set device-specific flags for terminals";
+    license = lib.licenses.bsdOriginal;
     mainProgram = "ttyflags";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix
index 5b4eb13e3219..8321979c0a3a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/umount/package.nix
@@ -1,10 +1,11 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 
 mkDerivation {
   path = "sbin/umount";
 
   meta = {
     description = "Unmount file systems";
+    license = lib.licenses.bsd3;
     mainProgram = "umount";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix b/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
index e940e9ba2745..9fdf22255c6c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
@@ -1,9 +1,15 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/vmstat";
 
   meta = {
     description = "Report virtual memory and kernel statistics";
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        bsdOriginal # dkstats.c
+      ];
     mainProgram = "vmstat";
   };
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix b/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
index 17ee9bfd84b9..aab621fd0310 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/wall";
 
@@ -6,6 +6,7 @@ mkDerivation {
 
   meta = {
     description = "Write a message to logged-in users";
+    license = lib.licenses.bsd3;
     mainProgram = "wall";
   };
 }
