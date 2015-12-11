From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odroid xu4: kernel + uboot + platform (should also work on xu3)
Date: Fri, 11 Dec 2015 12:28:50 +0000
Message-ID: <11633.patch.959b80375919@nixpkgs.nixlore.dev>
In-Reply-To: <11633@nixpkgs.nixlore.dev>
References: <11633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11633/commits/959b80375919b6f03cbbbf63c38cf6da491641db
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../uboot/MAX_TFTP_PATH_LEN-increase.patch    |  18 ++
 pkgs/misc/uboot/odroid_xu4.nix                |  29 +++
 .../linux/kernel/linux-odroid_xu4.nix         |  22 ++
 pkgs/top-level/all-packages.nix               |  12 +-
 pkgs/top-level/platforms.nix                  | 193 ++++++++++++++++++
 5 files changed, 273 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/misc/uboot/MAX_TFTP_PATH_LEN-increase.patch
 create mode 100755 pkgs/misc/uboot/odroid_xu4.nix
 create mode 100755 pkgs/os-specific/linux/kernel/linux-odroid_xu4.nix
 mode change 100644 => 100755 pkgs/top-level/all-packages.nix
 mode change 100644 => 100755 pkgs/top-level/platforms.nix

diff --git a/pkgs/misc/uboot/MAX_TFTP_PATH_LEN-increase.patch b/pkgs/misc/uboot/MAX_TFTP_PATH_LEN-increase.patch
new file mode 100644
index 000000000000..22f4d8bfe06d
--- /dev/null
+++ b/pkgs/misc/uboot/MAX_TFTP_PATH_LEN-increase.patch
@@ -0,0 +1,18 @@
+A patch to make NixOS on the Odroid XU4 booting with U-Boot/extlinux possible. If not applied U-Boot can't process the long string:
+  FDTDIR ../nixos/ccn1vfjww519c56wy8jkc0p6acw4asf3-linux-4.2.0-5eb40d45b291ee129cbfac2073f1ca7aa32ff4c5-dtbs/exynos5422-odroidxu4.dtb
+---
+
+diff --git a/common/cmd_pxe.c b/common/cmd_pxe.c
+index 080b376..67dd647 100644
+--- a/common/cmd_pxe.c
++++ b/common/cmd_pxe.c
+@@ -19,7 +19,7 @@
+ #include "menu.h"
+ #include "cli.h"
+ 
+-#define MAX_TFTP_PATH_LEN 127
++#define MAX_TFTP_PATH_LEN 512
+ 
+ const char *pxe_default_paths[] = {
+ #ifdef CONFIG_SYS_SOC
+
diff --git a/pkgs/misc/uboot/odroid_xu4.nix b/pkgs/misc/uboot/odroid_xu4.nix
new file mode 100755
index 000000000000..8bd48c6f6988
--- /dev/null
+++ b/pkgs/misc/uboot/odroid_xu4.nix
@@ -0,0 +1,29 @@
+{stdenv, fetchgit, bc, dtc}:
+
+stdenv.mkDerivation rec {
+  name = "uboot-odroid_xu4-${rev}";
+  rev = "fa8883a1e39a20e72aaa5093af0c80062cb95757";
+   
+  src = fetchgit {
+    url = "http://git.denx.de/u-boot.git";
+    sha256 = "19l2dbav7hzw834qx8ihg9cq8ca3qak9aa4vsl05s5rhghj1iwmz";
+    inherit rev;
+  };
+
+  patches = [ ./MAX_TFTP_PATH_LEN-increase.patch ];
+
+  buildInputs = [ bc dtc ];
+
+  # Remove the cross compiler prefix, and add reiserfs support
+  configurePhase = ''
+    make odroid-xu3_defconfig
+    make u-boot-dtb.bin
+  '';
+
+  dontStrip = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp u-boot-dtb.bin $out
+  '';
+}
diff --git a/pkgs/os-specific/linux/kernel/linux-odroid_xu4.nix b/pkgs/os-specific/linux/kernel/linux-odroid_xu4.nix
new file mode 100755
index 000000000000..b1af306faadb
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-odroid_xu4.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchgit, perl, buildLinux, ... } @ args:
+
+let
+
+  rev = "5eb40d45b291ee129cbfac2073f1ca7aa32ff4c5";
+
+in import ./generic.nix (args // rec {
+  version = "4.2.0-${rev}";
+
+  modDirVersion = "4.2.0";
+
+  src = fetchgit {
+    url = "https://github.com/tobetter/linux";
+    branchName = "odroidxu4-v4.2";
+    sha256 = "0jg203wswdkdanxsqycgv1jfx2a05z3p1b44r4xgaqmfcc6fsx70";
+    inherit rev;
+  };
+
+  features.iwlwifi = true;
+
+  extraMeta.hydraPlatforms = [];
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
old mode 100644
new mode 100755
index 9272c8376ac8..d9e437c8dcfd
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9984,6 +9984,10 @@ let
     kernelPatches = [ kernelPatches.bridge_stp_helper ];
   };
 
+  linux_odroid_xu4 = callPackage ../os-specific/linux/kernel/linux-odroid_xu4.nix {
+    kernelPatches = [ kernelPatches.bridge_stp_helper ];
+  };
+
   linux_3_10 = callPackage ../os-specific/linux/kernel/linux-3.10.nix {
     kernelPatches = [ kernelPatches.bridge_stp_helper ]
       ++ lib.optionals ((platform.kernelArch or null) == "mips")
@@ -10214,6 +10218,7 @@ let
 
   # Build the kernel modules for the some of the kernels.
   linuxPackages_rpi = linuxPackagesFor pkgs.linux_rpi linuxPackages_rpi;
+  linuxPackages_odroid_xu4 = linuxPackagesFor pkgs.linux_odroid_xu4 linuxPackages_odroid_xu4;
   linuxPackages_3_10 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_3_10 linuxPackages_3_10);
   linuxPackages_3_10_tuxonice = linuxPackagesFor pkgs.linux_3_10_tuxonice linuxPackages_3_10_tuxonice;
   linuxPackages_3_12 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_3_12 linuxPackages_3_12);
@@ -10537,7 +10542,7 @@ let
     targetPlatforms = ["armv6l-linux"];
     filesToInstall = ["u-boot.bin"];
   };
-
+  
   # Intended only for QEMU's vexpress-a9 emulation target!
   ubootVersatileExpressCA9 = callPackage ../misc/uboot {
     defconfig = "vexpress_ca9x4_defconfig";
@@ -10551,6 +10556,11 @@ let
   ubootNanonote = callPackage ../misc/uboot/nanonote.nix { };
 
   ubootGuruplug = callPackage ../misc/uboot/guruplug.nix { };
+  
+  ubootOdroidXU4 = callPackage ../misc/uboot/odroid_xu4.nix { 
+    bc = bc;
+    dtc = dtc;
+  };
 
   uclibc = callPackage ../os-specific/linux/uclibc { };
 
diff --git a/pkgs/top-level/platforms.nix b/pkgs/top-level/platforms.nix
old mode 100644
new mode 100755
index 805fe4f3825c..1f758f41eda3
--- a/pkgs/top-level/platforms.nix
+++ b/pkgs/top-level/platforms.nix
@@ -21,6 +21,199 @@ rec {
     kernelAutoModules = false;
   };
 
+  odroid_xu4  = {
+    name = "odroid_xu4";
+    kernelMajor = "2.6";
+    kernelHeadersBaseConfig = "multi_v7_defconfig";
+    kernelBaseConfig = "odroidxu4_defconfig";
+    kernelArch = "arm";
+    kernelAutoModules = false;
+
+    kernelMakeFlags = [ "LOADADDR=0x42000000" ];
+    kernelTarget = "zImage";
+
+    ubootConfig = "odroid_config";
+    uboot = "odroid_xu4";
+
+    kernelDTB = true; # Beyond 3.10
+
+   gcc = {
+      arch = "armv7-a";
+      fpu = "neon";
+      float = "hard";
+    };
+
+    kernelExtraConfig =
+      ''
+        BLK_DEV_RAM y
+        BLK_DEV_INITRD y
+        BLK_DEV_CRYPTOLOOP m
+        BLK_DEV_DM m
+        DM_CRYPT m
+        MD y
+        REISERFS_FS m
+        BTRFS_FS y
+        XFS_FS m
+        JFS_FS y
+        EXT4_FS y
+
+        IP_PNP y
+        IP_PNP_DHCP y
+        NFS_FS y
+        ROOT_NFS y
+        TUN m
+        NFS_V4 y
+        NFS_V4_1 y
+        NFS_FSCACHE y
+        NFSD m
+        NFSD_V2_ACL y
+        NFSD_V3 y
+        NFSD_V3_ACL y
+        NFSD_V4 y
+        NETFILTER y
+        IP_NF_IPTABLES y
+        IP_NF_FILTER y
+        IP_NF_MATCH_ADDRTYPE y
+        IP_NF_TARGET_LOG y
+        IP_NF_MANGLE y
+        IPV6 m
+        VLAN_8021Q m
+
+        CIFS y
+        CIFS_XATTR y
+        CIFS_POSIX y
+        CIFS_FSCACHE y
+        CIFS_ACL y
+
+        ZRAM m
+
+        # Fail to build
+        DRM n
+        SCSI_ADVANSYS n
+        USB_ISP1362_HCD n
+        SND_SOC n
+        SND_ALI5451 n
+        FB_SAVAGE n
+        SCSI_NSP32 n
+        ATA_SFF n
+        SUNGEM n
+        IRDA n
+        ATM_HE n
+        SCSI_ACARD n
+        BLK_DEV_CMD640_ENHANCED n
+
+        FUSE_FS m
+
+        # nixos mounts some cgroup
+        CGROUPS y
+
+        # Latencytop 
+        LATENCYTOP y
+
+        NF_DEFRAG_IPV6 m
+        NF_CONNTRACK_IPV6 m
+        NF_REJECT_IPV6 m
+        NF_LOG_IPV6 m
+        IP6_NF_IPTABLES m
+        IP6_NF_FILTER m
+        IPV6 m
+
+        NETFILTER_XT_MARK m
+        NETFILTER_XT_CONNMARK m
+        NETFILTER_XT_SET m
+        NETFILTER_XT_TARGET_AUDIT m
+        NETFILTER_XT_TARGET_CHECKSUM m
+        NETFILTER_XT_TARGET_CLASSIFY m
+        NETFILTER_XT_TARGET_CONNMARK m
+        NETFILTER_XT_TARGET_CONNSECMARK m
+        NETFILTER_XT_TARGET_CT m
+        NETFILTER_XT_TARGET_DSCP m
+        NETFILTER_XT_TARGET_HL m
+        NETFILTER_XT_TARGET_HMARK m
+        NETFILTER_XT_TARGET_IDLETIMER m
+        NETFILTER_XT_TARGET_LED m
+        NETFILTER_XT_TARGET_LOG m
+        NETFILTER_XT_TARGET_MARK m
+        NETFILTER_XT_NAT m
+        NETFILTER_XT_TARGET_NETMAP m
+        NETFILTER_XT_TARGET_NFLOG m
+        NETFILTER_XT_TARGET_NFQUEUE m
+        NETFILTER_XT_TARGET_NOTRACK m
+        NETFILTER_XT_TARGET_RATEEST m
+        NETFILTER_XT_TARGET_REDIRECT m
+        NETFILTER_XT_TARGET_TEE m
+        NETFILTER_XT_TARGET_TPROXY m
+        NETFILTER_XT_TARGET_TRACE m
+        NETFILTER_XT_TARGET_SECMARK m
+        NETFILTER_XT_TARGET_TCPMSS m
+        NETFILTER_XT_TARGET_TCPOPTSTRIP m
+        NETFILTER_XT_MATCH_ADDRTYPE m
+        NETFILTER_XT_MATCH_BPF m
+        NETFILTER_XT_MATCH_CGROUP m
+        NETFILTER_XT_MATCH_CLUSTER m
+        NETFILTER_XT_MATCH_COMMENT m
+        NETFILTER_XT_MATCH_CONNBYTES m
+        NETFILTER_XT_MATCH_CONNLABEL m
+        NETFILTER_XT_MATCH_CONNLIMIT m
+        NETFILTER_XT_MATCH_CONNMARK m
+        NETFILTER_XT_MATCH_CONNTRACK m
+        NETFILTER_XT_MATCH_CPU m
+        NETFILTER_XT_MATCH_DCCP m
+        NETFILTER_XT_MATCH_DEVGROUP m
+        NETFILTER_XT_MATCH_DSCP m
+        NETFILTER_XT_MATCH_ECN m
+        NETFILTER_XT_MATCH_ESP m
+        NETFILTER_XT_MATCH_HASHLIMIT m
+        NETFILTER_XT_MATCH_HELPER m
+        NETFILTER_XT_MATCH_HL m
+        NETFILTER_XT_MATCH_IPCOMP m
+        NETFILTER_XT_MATCH_IPRANGE m
+        NETFILTER_XT_MATCH_IPVS m
+        NETFILTER_XT_MATCH_L2TP m
+        NETFILTER_XT_MATCH_LENGTH m
+        NETFILTER_XT_MATCH_LIMIT m
+        NETFILTER_XT_MATCH_MAC m
+        NETFILTER_XT_MATCH_MARK m
+        NETFILTER_XT_MATCH_MULTIPORT m
+        NETFILTER_XT_MATCH_NFACCT m
+        NETFILTER_XT_MATCH_OSF m
+        NETFILTER_XT_MATCH_OWNER m
+        NETFILTER_XT_MATCH_POLICY m
+        NETFILTER_XT_MATCH_PHYSDEV m
+        NETFILTER_XT_MATCH_PKTTYPE m
+        NETFILTER_XT_MATCH_QUOTA m
+        NETFILTER_XT_MATCH_RATEEST m
+        NETFILTER_XT_MATCH_REALM m
+        NETFILTER_XT_MATCH_RECENT m
+        NETFILTER_XT_MATCH_SCTP m
+        NETFILTER_XT_MATCH_SOCKET m
+        NETFILTER_XT_MATCH_STATE m
+        NETFILTER_XT_MATCH_STATISTIC m
+        NETFILTER_XT_MATCH_STRING m
+        NETFILTER_XT_MATCH_TCPMSS m
+        NETFILTER_XT_MATCH_TIME m
+        NETFILTER_XT_MATCH_U32 m
+        NF_CONNTRACK_MARK y
+        NF_CONNTRACK_SECMARK y
+        NF_CONNTRACK_PROCFS y
+        NF_CONNTRACK_LABELS y
+        NF_CONNTRACK_AMANDA m
+        NF_CONNTRACK_FTP m
+        NF_CONNTRACK_H323 m
+        NF_CONNTRACK_IRC m
+        NF_CONNTRACK_BROADCAST m
+        NF_CONNTRACK_NETBIOS_NS m
+        NF_CONNTRACK_SNMP m
+        NF_CONNTRACK_PPTP m
+        NF_CONNTRACK_SANE m
+        NF_CONNTRACK_SIP m
+        NF_CONNTRACK_TFTP m
+        NF_CONNTRACK_IPV4 m
+        NF_CONNTRACK_PROC_COMPAT y
+        NF_CONNTRACK_IPV6 m
+      '';
+  };
+
   sheevaplug = {
     name = "sheevaplug";
     kernelMajor = "2.6";
