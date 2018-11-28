From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [aarch64] The sd-image-aarch64 FAT32 partition does not pass `fsck`
Date: Wed, 28 Nov 2018 00:47:43 +0000
Message-ID: <51150.c442275510@nixpkgs.nixlore.dev>
In-Reply-To: <51150@nixpkgs.nixlore.dev>
References: <51150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51150#issuecomment-442275510
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this diff:

```diff
diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
index b6e1d11c2b5..8d0b53efe90 100644
--- a/nixos/modules/installer/cd-dvd/sd-image.nix
+++ b/nixos/modules/installer/cd-dvd/sd-image.nix
@@ -128,6 +128,7 @@ in
         eval $(partx $img -o START,SECTORS --nr 1 --pairs)
         truncate -s $((SECTORS * 512)) bootpart.img
         faketime "1970-01-01 00:00:00" mkfs.vfat -i ${config.sdImage.bootPartitionID} -n NIXOS_BOOT bootpart.img
+        fsck.vfat -vn bootpart.img
 
         # Populate the files intended for /boot
         mkdir boot
@@ -135,6 +136,9 @@ in
 
         # Copy the populated /boot into the SD image
         (cd boot; mcopy -bpsvm -i ../bootpart.img ./* ::)
+
+        fsck.vfat -vn bootpart.img
+
         dd conv=notrunc if=bootpart.img of=$img seek=$START count=$SECTORS
       '';
     }) {};
```

I can attest that the failure happens at build time, after using `mcopy` from `mtools` to build the FS, on nixos-unstable, nixos-18.09 and nixos-18.03 as well.

This test probably should be added to the build scripts.
