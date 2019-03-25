From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] customizable fsType for make-disk-image
Date: Mon, 25 Mar 2019 17:57:35 +0000
Message-ID: <58279.patch.586a5cef3215@nixpkgs.nixlore.dev>
In-Reply-To: <58279@nixpkgs.nixlore.dev>
References: <58279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58279/commits/586a5cef32153378ff04095f3ae33072e6ed1a72
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 5e86ea479d51..d33b8c5061e0 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -44,8 +44,6 @@
 }:
 
 assert partitionTableType == "legacy" || partitionTableType == "efi" || partitionTableType == "none";
-# We use -E offset=X below, which is only supported by e2fsprogs
-assert partitionTableType != "none" -> fsType == "ext4";
 
 with lib;
 
@@ -70,14 +68,14 @@ let format' = format; in let
     legacy = ''
       parted --script $diskImage -- \
         mklabel msdos \
-        mkpart primary ext4 1MiB -1
+        mkpart primary ${fsType} 1MiB -1
     '';
     efi = ''
       parted --script $diskImage -- \
         mklabel gpt \
         mkpart ESP fat32 8MiB 256MiB \
         set 1 boot on \
-        mkpart primary ext4 256MiB -1
+        mkpart primary ${fsType} 256MiB -1
     '';
     none = "";
   }.${partitionTableType};
@@ -96,11 +94,16 @@ let format' = format; in let
     echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
   '';
 
+  fsTools = with pkgs; {
+    ext4 = e2fsprogs;
+    btrfs = btrfs-progs;
+  };
+
   binPath = with pkgs; makeBinPath (
     [ rsync
       utillinux
       parted
-      e2fsprogs
+      fsTools.${fsType}
       lkl
       config.system.build.nixos-install
       config.system.build.nixos-enter
@@ -115,6 +118,11 @@ let format' = format; in let
 
   closureInfo = pkgs.closureInfo { rootPaths = [ config.system.build.toplevel channelSources ]; };
 
+  mkfsFlags = {
+    ext4 = label: dest: "-F -L ${label} ${dest} -F $(sectorsToKilobytes $SECTORS)K";
+    btrfs = label: dest: "-f -L ${label} -b $(sectorsToBytes $SECTORS) ${dest}";
+  };
+
   prepareImage = ''
     export PATH=${binPath}
 
@@ -137,9 +145,12 @@ let format' = format; in let
       # Get start & length of the root partition in sectors to $START and $SECTORS.
       eval $(partx $diskImage -o START,SECTORS --nr ${rootPartition} --pairs)
 
-      mkfs.${fsType} -F -L ${label} $diskImage -E offset=$(sectorsToBytes $START) $(sectorsToKilobytes $SECTORS)K
+      partImage=part.raw
+      truncate -s $(sectorsToBytes $SECTORS) $partImage
+      mkfs.${fsType} ${mkfsFlags.${fsType} label "$partImage"}
+      dd if=$partImage of=$diskImage bs=1M oflag=seek_bytes seek=$(sectorsToBytes $START)
     '' else ''
-      mkfs.${fsType} -F -L ${label} $diskImage
+      mkfs.${fsType} ${mkfsFlags.${fsType} label "$diskImage"}
     ''}
 
     root="$PWD/root"
@@ -190,7 +201,7 @@ let format' = format; in let
 in pkgs.vmTools.runInLinuxVM (
   pkgs.runCommand name
     { preVM = prepareImage;
-      buildInputs = with pkgs; [ utillinux e2fsprogs dosfstools ];
+      buildInputs = with pkgs; [ utillinux fsTools.${fsType} dosfstools ];
       postVM = ''
         ${if format == "raw" then ''
           mv $diskImage $out/${filename}
