From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/platforms.nix: Reformat and clean up whitespace
Date: Mon, 10 Apr 2017 19:23:15 +0000
Message-ID: <24804.c293052242@nixpkgs.nixlore.dev>
In-Reply-To: <24804@nixpkgs.nixlore.dev>
References: <24804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24804#issuecomment-293052242
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very crude diff of how things evaluate:
```fish
# run before and after this PR to make what is diffed
# n.b. this is a fish script, I think just replace `\\\\` with `\\` for bourne-like shell.
printf ":p import pkgs/top-level/platforms.nix\n:q" | nix-repl | sed -E 's_(;|\\\\n)_\n_g' > platforms.txt
```
```diff
diff --git a/home/john/Code/git/nixpkgs-base/platforms.txt b/home/john/Code/git/nixpkgs/platforms.txt
index 3127bc42c7..9cbb47bdbf 100644
--- a/home/john/Code/git/nixpkgs-base/platforms.txt
+++ b/home/john/Code/git/nixpkgs/platforms.txt
@@ -222,7 +222,7 @@ FUSE_FS m
 # systemd uses cgroups
 CGROUPS y
 
-# Latencytop 
+# Latencytop
 LATENCYTOP y
 
 # Ubi for the mtd
@@ -360,7 +360,7 @@ FUSE_FS m
 # nixos mounts some cgroup
 CGROUPS y
 
-# Latencytop 
+# Latencytop
 LATENCYTOP y
 "
  kernelHeadersBaseConfig = "bcm2835_defconfig"
@@ -374,77 +374,77 @@ LATENCYTOP y
  kernelAutoModules = false
  kernelBaseConfig = "bcm2709_defconfig"
  kernelDTB = true
- kernelExtraConfig = "        BLK_DEV_RAM y
-        BLK_DEV_INITRD y
-        BLK_DEV_CRYPTOLOOP m
-        BLK_DEV_DM m
-        DM_CRYPT m
-        MD y
-        REISERFS_FS m
-        BTRFS_FS y
-        XFS_FS m
-        JFS_FS y
-        EXT4_FS y
-
-        IP_PNP y
-        IP_PNP_DHCP y
-        NFS_FS y
-        ROOT_NFS y
-        TUN m
-        NFS_V4 y
-        NFS_V4_1 y
-        NFS_FSCACHE y
-        NFSD m
-        NFSD_V2_ACL y
-        NFSD_V3 y
-        NFSD_V3_ACL y
-        NFSD_V4 y
-        NETFILTER y
-        IP_NF_IPTABLES y
-        IP_NF_FILTER y
-        IP_NF_MATCH_ADDRTYPE y
-        IP_NF_TARGET_LOG y
-        IP_NF_MANGLE y
-        IPV6 m
-        VLAN_8021Q m
-
-        CIFS y
-        CIFS_XATTR y
-        CIFS_POSIX y
-        CIFS_FSCACHE y
-        CIFS_ACL y
-
-        ZRAM m
-
-        # Disable OABI to have seccomp_filter (required for systemd)
-        # https://github.com/raspberrypi/firmware/issues/651
-        OABI_COMPAT n
-
-        # Fail to build
-        DRM n
-        SCSI_ADVANSYS n
-        USB_ISP1362_HCD n
-        SND_SOC n
-        SND_ALI5451 n
-        FB_SAVAGE n
-        SCSI_NSP32 n
-        ATA_SFF n
-        SUNGEM n
-        IRDA n
-        ATM_HE n
-        SCSI_ACARD n
-        BLK_DEV_CMD640_ENHANCED n
-
-        FUSE_FS m
-
-        # nixos mounts some cgroup
-        CGROUPS y
-
-        # Latencytop 
-        LATENCYTOP y
-
-        # Disable the common config Xen, it doesn't build on ARM
-\tXEN? n
+ kernelExtraConfig = "BLK_DEV_RAM y
+BLK_DEV_INITRD y
+BLK_DEV_CRYPTOLOOP m
+BLK_DEV_DM m
+DM_CRYPT m
+MD y
+REISERFS_FS m
+BTRFS_FS y
+XFS_FS m
+JFS_FS y
+EXT4_FS y
+
+IP_PNP y
+IP_PNP_DHCP y
+NFS_FS y
+ROOT_NFS y
+TUN m
+NFS_V4 y
+NFS_V4_1 y
+NFS_FSCACHE y
+NFSD m
+NFSD_V2_ACL y
+NFSD_V3 y
+NFSD_V3_ACL y
+NFSD_V4 y
+NETFILTER y
+IP_NF_IPTABLES y
+IP_NF_FILTER y
+IP_NF_MATCH_ADDRTYPE y
+IP_NF_TARGET_LOG y
+IP_NF_MANGLE y
+IPV6 m
+VLAN_8021Q m
+
+CIFS y
+CIFS_XATTR y
+CIFS_POSIX y
+CIFS_FSCACHE y
+CIFS_ACL y
+
+ZRAM m
+
+# Disable OABI to have seccomp_filter (required for systemd)
+# https://github.com/raspberrypi/firmware/issues/651
+OABI_COMPAT n
+
+# Fail to build
+DRM n
+SCSI_ADVANSYS n
+USB_ISP1362_HCD n
+SND_SOC n
+SND_ALI5451 n
+FB_SAVAGE n
+SCSI_NSP32 n
+ATA_SFF n
+SUNGEM n
+IRDA n
+ATM_HE n
+SCSI_ACARD n
+BLK_DEV_CMD640_ENHANCED n
+
+FUSE_FS m
+
+# nixos mounts some cgroup
+CGROUPS y
+
+# Latencytop
+LATENCYTOP y
+
+# Disable the common config Xen, it doesn't build on ARM
+XEN? n
 "
  kernelHeadersBaseConfig = "multi_v7_defconfig"
  kernelMajor = "2.6"
@@ -539,7 +539,7 @@ FUSE_FS m
 # systemd uses cgroups
 CGROUPS y
 
-# Latencytop 
+# Latencytop
 LATENCYTOP y
 
 # Ubi for the mtd

```
