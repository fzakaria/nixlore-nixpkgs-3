From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/88] parted: Add patch to correctly get sector size
Date: Sun, 25 Dec 2016 06:10:15 +0000
Message-ID: <21403.patch.96f98dd47d9d@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/96f98dd47d9d11f34e64ca464d1f2600515d22c6
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once again a patch from Fedora:

http://pkgs.fedoraproject.org/cgit/rpms/parted.git/tree/0031-Use-BLKSSZGET-to-get-device-sector-size-in-_device_p.patch

Submitted upstream at:

http://lists.alioth.debian.org/pipermail/parted-devel/2016-March/004817.html

This fixes the remaining failing tests for libblockdev.

Tested by building against i686-linux and x86_64-linux.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/tools/misc/parted/default.nix            |   1 +
 .../parted/fix-determining-sector-size.patch  | 101 ++++++++++++++++++
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/tools/misc/parted/fix-determining-sector-size.patch

diff --git a/pkgs/tools/misc/parted/default.nix b/pkgs/tools/misc/parted/default.nix
index 26a869b7428a..85a905afd090 100644
--- a/pkgs/tools/misc/parted/default.nix
+++ b/pkgs/tools/misc/parted/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    ./fix-determining-sector-size.patch
     ./add-libparted-fs-resize.pc.patch
     ./fix-fat16-resize-crash.patch
   ] ++ stdenv.lib.optional doCheck ./gpt-unicode-test-fix.patch;
diff --git a/pkgs/tools/misc/parted/fix-determining-sector-size.patch b/pkgs/tools/misc/parted/fix-determining-sector-size.patch
new file mode 100644
index 000000000000..b458a2d937d3
--- /dev/null
+++ b/pkgs/tools/misc/parted/fix-determining-sector-size.patch
@@ -0,0 +1,101 @@
+From 61dd3d4c5eb782eb43caa95342e63727db3f8281 Mon Sep 17 00:00:00 2001
+From: David Cantrell <dcantrell@redhat.com>
+Date: Thu, 17 Mar 2016 09:24:55 -0400
+Subject: [PATCH] Use BLKSSZGET to get device sector size in
+ _device_probe_geometry()
+
+Seen on certain newer devices (such as >32G SDHC memory cards), the
+HDIO_GETGEO ioctl does not return useful information.  The libparted
+code records hardware and bios reported geometry information, but all of
+that is largely unusable these days.  The information is used in the
+PedConstraint code for aligning partitions.  The sector count is most
+useful.  Rather than only trying HDIO_GETGIO, first initialize the
+bios_geom fields to 0 and then use BLKSSZGET to capture the sector size.
+If that fails, try HDIO_GETGEO.  And if that fails, raise a warning and
+fall back on the library's default sector size macro.
+
+This problem showed up on Raspberry Pi devices where users were
+attempting to grow a partition to fill the SDHC card.  Using the
+optimal_aligned_constraint returned invalid geometry information
+(98703359 instead of 124735488 sectors).  The issue was reported here:
+
+    https://github.com/fedberry/fedberry/issues/8
+
+And to the pyparted project:
+
+    https://github.com/rhinstaller/pyparted/issues/25
+
+I've applied this patch locally to parted, rebuilt, and reinstalled it
+and it is working correctly for the problem SDHC cards.
+
+Signed-off-by: Brian C. Lane <bcl@redhat.com>
+---
+ libparted/arch/linux.c | 40 +++++++++++++++++++++++++---------------
+ 1 file changed, 25 insertions(+), 15 deletions(-)
+
+diff --git a/libparted/arch/linux.c b/libparted/arch/linux.c
+index 1198f52..326b956 100644
+--- a/libparted/arch/linux.c
++++ b/libparted/arch/linux.c
+@@ -852,6 +852,7 @@ _device_probe_geometry (PedDevice* dev)
+         LinuxSpecific*          arch_specific = LINUX_SPECIFIC (dev);
+         struct stat             dev_stat;
+         struct hd_geometry      geometry;
++        int                     sector_size = 0;
+ 
+         if (!_device_stat (dev, &dev_stat))
+                 return 0;
+@@ -863,26 +864,35 @@ _device_probe_geometry (PedDevice* dev)
+         if (!dev->length)
+                 return 0;
+ 
+-        /* The GETGEO ioctl is no longer useful (as of linux 2.6.x).  We could
+-         * still use it in 2.4.x, but this is contentious.  Perhaps we should
+-         * move to EDD. */
+-        dev->bios_geom.sectors = 63;
+-        dev->bios_geom.heads = 255;
+-        dev->bios_geom.cylinders
+-                = dev->length / (63 * 255);
++        /* initialize the bios_geom values to something */
++        dev->bios_geom.sectors = 0;
++        dev->bios_geom.heads = 0;
++        dev->bios_geom.cylinders = 0;
+ 
+-        /* FIXME: what should we put here?  (TODO: discuss on linux-kernel) */
+-        if (!ioctl (arch_specific->fd, HDIO_GETGEO, &geometry)
++        if (!ioctl (arch_specific->fd, BLKSSZGET, &sector_size)) {
++                /* get the sector count first */
++                dev->bios_geom.sectors = 1 + (sector_size / PED_SECTOR_SIZE_DEFAULT);
++                dev->bios_geom.heads = 255;
++        } else if (!ioctl (arch_specific->fd, HDIO_GETGEO, &geometry)
+                         && geometry.sectors && geometry.heads) {
+-                dev->hw_geom.sectors = geometry.sectors;
+-                dev->hw_geom.heads = geometry.heads;
+-                dev->hw_geom.cylinders
+-                        = dev->length / (dev->hw_geom.heads
+-                                         * dev->hw_geom.sectors);
++                /* if BLKSSZGET failed, try the deprecated HDIO_GETGEO */
++                dev->bios_geom.sectors = geometry.sectors;
++                dev->bios_geom.heads = geometry.heads;
+         } else {
+-                dev->hw_geom = dev->bios_geom;
++                ped_exception_throw (
++                        PED_EXCEPTION_WARNING,
++                        PED_EXCEPTION_OK,
++                        _("Could not determine sector size for %s: %s.\n"
++                          "Using the default sector size (%lld)."),
++                        dev->path, strerror (errno), PED_SECTOR_SIZE_DEFAULT);
++                dev->bios_geom.sectors = 2;
++                dev->bios_geom.heads = 255;
+         }
+ 
++        dev->bios_geom.cylinders
++                = dev->length / (dev->bios_geom.heads
++                                 * dev->bios_geom.sectors);
++        dev->hw_geom = dev->bios_geom;
+         return 1;
+ }
+ 
+-- 
+2.5.0
+
