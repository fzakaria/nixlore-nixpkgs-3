From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] udisks-2: make bin path for parted, also fix mkfs.* and *label programs
Date: Sun, 25 Feb 2018 15:45:53 +0000
Message-ID: <35551.patch.c33abb3c63f8@nixpkgs.nixlore.dev>
In-Reply-To: <35551@nixpkgs.nixlore.dev>
References: <35551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35551/commits/c33abb3c63f8dc571a3843b71b2e7bf44f8bbb86
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/udisks/2-default.nix   | 16 +++++++++------
 pkgs/os-specific/linux/udisks/fix-paths.patch | 20 -------------------
 .../os-specific/linux/udisks/force-path.patch | 13 ++++++++++++
 3 files changed, 23 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/os-specific/linux/udisks/force-path.patch

diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
index def74ba4c830..179054450fbb 100644
--- a/pkgs/os-specific/linux/udisks/2-default.nix
+++ b/pkgs/os-specific/linux/udisks/2-default.nix
@@ -2,6 +2,7 @@
 , gnome3, gtk-doc, acl, systemd, glib, libatasmart, polkit, coreutils, bash
 , expat, libxslt, docbook_xsl, utillinux, mdadm, libgudev, libblockdev, parted
 , gobjectIntrospection, docbook_xml_dtd_43
+, libxfs, f2fs-tools, dosfstools, e2fsprogs, btrfs-progs, exfat, nilfs-utils, udftools, ntfs3g
 }:
 
 let
@@ -21,15 +22,18 @@ in stdenv.mkDerivation rec {
   patches = [
     (substituteAll {
       src = ./fix-paths.patch;
-      parted = "${parted}/bin/parted";
-      mdadm = "${mdadm}/bin/mdadm";
-      blkid = "${utillinux}/bin/blkid";
-      sh = "${bash}/bin/sh";
       bash = "${bash}/bin/bash";
+      blkid = "${utillinux}/bin/blkid";
+      false = "${coreutils}/bin/false";
+      mdadm = "${mdadm}/bin/mdadm";
       sed = "${gnused}/bin/sed";
-      true = "${coreutils}/bin/true";
+      sh = "${bash}/bin/sh";
       sleep = "${coreutils}/bin/sleep";
-      false = "${coreutils}/bin/false";
+      true = "${coreutils}/bin/true";
+    })
+    (substituteAll {
+      src = ./force-path.patch;
+      path = stdenv.lib.makeBinPath [ btrfs-progs coreutils dosfstools e2fsprogs exfat f2fs-tools nilfs-utils libxfs ntfs3g parted utillinux ];
     })
   ];
 
diff --git a/pkgs/os-specific/linux/udisks/fix-paths.patch b/pkgs/os-specific/linux/udisks/fix-paths.patch
index 125fcf83a686..c2744c3b42e1 100644
--- a/pkgs/os-specific/linux/udisks/fix-paths.patch
+++ b/pkgs/os-specific/linux/udisks/fix-paths.patch
@@ -129,23 +129,3 @@
    udisks_spawned_job_start (job);
    g_object_unref (job);
  }
---- a/src/udiskslinuxfsinfo.c
-+++ b/src/udiskslinuxfsinfo.c
-@@ -211,7 +211,7 @@
-       NULL,
-       FALSE, /* supports_online_label_rename */
-       FALSE, /* supports_owners */
--      "parted --script $DEVICE mktable msdos",
-+      "@parted@ --script $DEVICE mktable msdos",
-       NULL,
-     },
-     {
-@@ -220,7 +220,7 @@
-       NULL,
-       FALSE, /* supports_online_label_rename */
-       FALSE, /* supports_owners */
--      "parted --script $DEVICE mktable gpt",
-+      "@parted@ --script $DEVICE mktable gpt",
-       NULL,
-     },
-     /* empty */
diff --git a/pkgs/os-specific/linux/udisks/force-path.patch b/pkgs/os-specific/linux/udisks/force-path.patch
new file mode 100644
index 000000000000..16c7ea5322fa
--- /dev/null
+++ b/pkgs/os-specific/linux/udisks/force-path.patch
@@ -0,0 +1,13 @@
+diff -ruN udisks-2.1.0.orig/src/main.c udisks-2.1.0/src/main.c
+--- udisks-2.1.0.orig/src/main.c	2013-04-02 10:43:41.629332135 +0000
++++ udisks-2.1.0/src/main.c	2013-04-02 11:04:55.635342823 +0000
+@@ -140,8 +140,7 @@
+         }
+     }
+ 
+-  if (g_getenv ("PATH") == NULL)
+-    g_setenv ("PATH", "/usr/bin:/bin:/usr/sbin:/sbin", TRUE);
++  g_setenv ("PATH", "@path@", TRUE);
+ 
+   udisks_notice ("udisks daemon version %s starting", PACKAGE_VERSION);
+ 
