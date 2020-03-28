From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iso-image: use only grub2 and make it easer to add boot menu items
Date: Sat, 28 Mar 2020 11:19:37 +0000
Message-ID: <83585.patch.0d0cc1c2911a@nixpkgs.nixlore.dev>
In-Reply-To: <83585@nixpkgs.nixlore.dev>
References: <83585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83585/commits/0d0cc1c2911a1d1e6ffa6fe5a1485a463cadffeb
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-iso9660-image.nix             |  38 +--
 nixos/lib/make-iso9660-image.sh              | 141 ++++++++--
 nixos/modules/installer/cd-dvd/iso-image.nix | 263 ++++++-------------
 3 files changed, 213 insertions(+), 229 deletions(-)

diff --git a/nixos/lib/make-iso9660-image.nix b/nixos/lib/make-iso9660-image.nix
index 549530965f6e..9e31177e5b2d 100644
--- a/nixos/lib/make-iso9660-image.nix
+++ b/nixos/lib/make-iso9660-image.nix
@@ -1,4 +1,4 @@
-{ stdenv, closureInfo, xorriso, syslinux, libossp_uuid
+{ stdenv, closureInfo, xorriso, mtools, grub2_efi, grub2_full, dosfstools, libossp_uuid, grubDir, grubCfg
 
 , # The file name of the resulting ISO image.
   isoName ? "cd.iso"
@@ -17,7 +17,7 @@
   storeContents ? []
 
 , # Whether this should be an El-Torito bootable CD.
-  bootable ? false
+  mbrBootable ? false
 
 , # Whether this should be an efi-bootable El-Torito CD.
   efiBootable ? false
@@ -25,15 +25,6 @@
 , # Whether this should be an hybrid CD (bootable from USB as well as CD).
   usbBootable ? false
 
-, # The path (in the ISO file system) of the boot image.
-  bootImage ? ""
-
-, # The path (in the ISO file system) of the efi boot image.
-  efiBootImage ? ""
-
-, # The path (outside the ISO file system) of the isohybrid-mbr image.
-  isohybridMbrImage ? ""
-
 , # Whether to compress the resulting ISO image with zstd.
   compressImage ? false, zstd
 
@@ -41,16 +32,27 @@
   volumeID ? ""
 }:
 
-assert bootable -> bootImage != "";
-assert efiBootable -> efiBootImage != "";
-assert usbBootable -> isohybridMbrImage != "";
-
 stdenv.mkDerivation {
   name = isoName;
   builder = ./make-iso9660-image.sh;
-  nativeBuildInputs = [ xorriso syslinux zstd libossp_uuid ];
-
-  inherit isoName bootable bootImage compressImage volumeID efiBootImage efiBootable isohybridMbrImage usbBootable;
+  buildInputs = [
+    grub2_full
+    grub2_efi
+    xorriso
+    mtools # mmd
+    dosfstools # mkfs.vfat
+    zstd
+    libossp_uuid
+  ];
+
+  grubEfi = grub2_efi;
+  grubMbr = grub2_full;
+
+  inherit
+    isoName volumeID
+    compressImage
+    mbrBootable efiBootable usbBootable
+    grubDir grubCfg;
 
   # !!! should use XML.
   sources = map (x: x.source) contents;
diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
index 4740b05f9557..2ccea295a635 100644
--- a/nixos/lib/make-iso9660-image.sh
+++ b/nixos/lib/make-iso9660-image.sh
@@ -6,6 +6,8 @@ targets_=($targets)
 objects=($objects)
 symlinks=($symlinks)
 
+# Reference
+# https://willhaley.com/blog/custom-debian-live-environment/
 
 # Remove the initial slash from a path, since genisofs likes it that way.
 stripSlash() {
@@ -29,39 +31,113 @@ addPath() {
 
 stripSlash "$bootImage"; bootImage="$res"
 
-
-if test -n "$bootable"; then
-
-    # The -boot-info-table option modifies the $bootImage file, so
-    # find it in `contents' and make a copy of it (since the original
-    # is read-only in the Nix store...).
-    for ((i = 0; i < ${#targets_[@]}; i++)); do
-        stripSlash "${targets_[$i]}"
-        if test "$res" = "$bootImage"; then
-            echo "copying the boot image ${sources_[$i]}"
-            cp "${sources_[$i]}" boot.img
-            chmod u+w boot.img
-            sources_[$i]=boot.img
-        fi
-    done
-
-    isoBootFlags="-eltorito-boot ${bootImage}
-                  -eltorito-catalog .boot.cat
-                  -no-emul-boot -boot-load-size 4 -boot-info-table
-                  --sort-weight 1 /isolinux" # Make sure isolinux is near the beginning of the ISO
-fi
-
-if test -n "$usbBootable"; then
-    usbBootFlags="-isohybrid-mbr ${isohybridMbrImage}"
+TMP=$(mktemp -d)
+
+mkdir -p append/boot/grub
+mkdir append/EFI
+touch append/boot/grub/device.map
+addPath "/" "$PWD/append"
+
+if test -n "$mbrBootable"; then
+  "$grubMbr/bin/grub-mkstandalone" \
+      --format=i386-pc \
+      --output="$TMP/core.img" \
+      --install-modules="linux normal iso9660 biosdisk memdisk search tar ls configfile part_gpt part_msdos" \
+      --modules="linux normal iso9660 biosdisk search" \
+      --locales="" \
+      --fonts="" \
+      "boot/grub/grub.cfg=$grubCfg"
+
+  # TODO: fix this hack to REALLY skip fsprobe
+  "$grubMbr/bin/grub-install" \
+      --target=i386-pc \
+      --boot-directory=$PWD/append/boot \
+      --no-bootsector \
+      --skip-fs-probe \
+      "/dev/null" -v --force || true
+
+  cat \
+      "$grubMbr/lib/grub/i386-pc/cdboot.img" \
+      "$TMP/core.img" \
+  > "$TMP/bios.img"
+
+  addPath /boot/grub/bios.img "$TMP/bios.img"
+
+  isoBootFlags=" -eltorito-boot
+                    boot/grub/bios.img
+                    -no-emul-boot
+                    -boot-load-size 4
+                    -boot-info-table
+                    --eltorito-catalog boot/grub/boot.cat
+                --grub2-boot-info
+                --grub2-mbr $grubMbr/lib/grub/i386-pc/boot_hybrid.img"
 fi
 
 if test -n "$efiBootable"; then
-    efiBootFlags="-eltorito-alt-boot
-                  -e $efiBootImage
-                  -no-emul-boot
-                  -isohybrid-gpt-basdat"
+  "$grubEfi/bin/grub-mkstandalone" \
+      --format=x86_64-efi \
+      --output="$TMP/bootx64.efi" \
+      --locales="" \
+      --fonts="" \
+      "boot/grub/grub.cfg=$grubCfg"
+
+  # TODO: fix this hack to REALLY skip fsprobe
+  "$grubEfi/bin/grub-install" \
+      --target=x86_64-efi \
+      --efi-directory=$PWD/append/EFI \
+      --boot-directory=$PWD/append/boot \
+      --no-nvram \
+      --skip-fs-probe \
+      --removable \
+      -v --force || true
+
+  (pushd "$TMP" && \
+      dd if=/dev/zero of=efiboot.img bs=1M count=10 && \
+      mkfs.vfat efiboot.img && \
+      mmd -i efiboot.img efi efi/boot && \
+      mcopy -i efiboot.img ./bootx64.efi ::efi/boot/ \
+   && popd)
+
+   addPath /EFI/efiboot.img "$TMP/efiboot.img"
+
+   efiBootFlags=" -eltorito-alt-boot
+                      -e EFI/efiboot.img
+                      -no-emul-boot
+                  -append_partition 2 0xef $TMP/efiboot.img"
 fi
 
+# if test -n "$bootable"; then
+#
+#     # The -boot-info-table option modifies the $bootImage file, so
+#     # find it in `contents' and make a copy of it (since the original
+#     # is read-only in the Nix store...).
+#     for ((i = 0; i < ${#targets_[@]}; i++)); do
+#         stripSlash "${targets_[$i]}"
+#         if test "$res" = "$bootImage"; then
+#             echo "copying the boot image ${sources_[$i]}"
+#             cp "${sources_[$i]}" boot.img
+#             chmod u+w boot.img
+#             sources_[$i]=boot.img
+#         fi
+#     done
+#
+#     isoBootFlags="-eltorito-boot ${bootImage}
+#                   -eltorito-catalog .boot.cat
+#                   -no-emul-boot -boot-load-size 4 -boot-info-table
+#                   --sort-weight 1 /isolinux" # Make sure isolinux is near the beginning of the ISO
+# fi
+#
+# if test -n "$usbBootable"; then
+#     usbBootFlags="-isohybrid-mbr ${isohybridMbrImage}"
+# fi
+#
+# if test -n "$efiBootable"; then
+#     efiBootFlags="-eltorito-alt-boot
+#                   -e $efiBootImage
+#                   -no-emul-boot
+#                   -isohybrid-gpt-basdat"
+# fi
+
 touch pathlist
 
 
@@ -123,6 +199,15 @@ xorriso="xorriso
 
 $xorriso -output $out/iso/$isoName
 
+#if test -n "$usbBootable"; then
+#    echo "Making image hybrid..."
+#    if test -n "$efiBootable"; then
+#        isohybrid --uefi $out/iso/$isoName
+#    else
+#        isohybrid $out/iso/$isoName
+#    fi
+#fi
+
 if test -n "$compressImage"; then
     echo "Compressing image..."
     zstd -T$NIX_BUILD_CORES --rm $out/iso/$isoName
diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 43d20a556f8d..daef54dd8adf 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -7,6 +7,13 @@
 with lib;
 
 let
+  bootItems = config.isoImage.prependItems ++ [
+      { class = "installer"; }
+      { class = "nomodeset"; params = "nomodeset"; }
+      { class = "copytoram"; params = "copytoram"; }
+      { class = "debug";     params = "debug loglevel=7"; }
+    ] ++ config.isoImage.appendItems;
+
   /**
    * Given a list of `options`, concats the result of mapping each options
    * to a menuentry for use in grub.
@@ -22,7 +29,7 @@ let
       (option: ''
         menuentry '${defaults.name} ${
         # Name appended to menuentry defaults to params if no specific name given.
-        option.name or (if option ? params then "(${option.params})" else "")
+        option.name or (if option ? params then "(${option.class})" else "")
         }' ${if option ? class then " --class ${option.class}" else ""} {
           linux ${defaults.image} \''${isoboot} ${defaults.params} ${
             option.params or ""
@@ -56,12 +63,7 @@ let
   in
     menuBuilderGrub2
     finalCfg
-    [
-      { class = "installer"; }
-      { class = "nomodeset"; params = "nomodeset"; }
-      { class = "copytoram"; params = "copytoram"; }
-      { class = "debug";     params = "debug"; }
-    ]
+    (bootItems)
   ;
 
   # Timeout in syslinux is in units of 1/10 of a second.
@@ -87,87 +89,12 @@ let
   #   * COM32 entries (chainload, reboot, poweroff) are not recognized. They
   #     result in incorrect boot entries.
 
-  baseIsolinuxCfg = ''
-    SERIAL 0 115200
-    TIMEOUT ${builtins.toString syslinuxTimeout}
-    UI vesamenu.c32
-    MENU TITLE NixOS
-    MENU BACKGROUND /isolinux/background.png
-    MENU RESOLUTION 800 600
-    MENU CLEAR
-    MENU ROWS 6
-    MENU CMDLINEROW -4
-    MENU TIMEOUTROW -3
-    MENU TABMSGROW  -2
-    MENU HELPMSGROW -1
-    MENU HELPMSGENDROW -1
-    MENU MARGIN 0
-
-    #                                FG:AARRGGBB  BG:AARRGGBB   shadow
-    MENU COLOR BORDER       30;44      #00000000    #00000000   none
-    MENU COLOR SCREEN       37;40      #FF000000    #00E2E8FF   none
-    MENU COLOR TABMSG       31;40      #80000000    #00000000   none
-    MENU COLOR TIMEOUT      1;37;40    #FF000000    #00000000   none
-    MENU COLOR TIMEOUT_MSG  37;40      #FF000000    #00000000   none
-    MENU COLOR CMDMARK      1;36;40    #FF000000    #00000000   none
-    MENU COLOR CMDLINE      37;40      #FF000000    #00000000   none
-    MENU COLOR TITLE        1;36;44    #00000000    #00000000   none
-    MENU COLOR UNSEL        37;44      #FF000000    #00000000   none
-    MENU COLOR SEL          7;37;40    #FFFFFFFF    #FF5277C3   std
-
-    DEFAULT boot
-
-    LABEL boot
-    MENU LABEL NixOS ${config.system.nixos.label}${config.isoImage.appendToMenuLabel}
-    LINUX /boot/${config.system.boot.loader.kernelFile}
-    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}
-    INITRD /boot/${config.system.boot.loader.initrdFile}
-
-    # A variant to boot with 'nomodeset'
-    LABEL boot-nomodeset
-    MENU LABEL NixOS ${config.system.nixos.label}${config.isoImage.appendToMenuLabel} (nomodeset)
-    LINUX /boot/${config.system.boot.loader.kernelFile}
-    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} nomodeset
-    INITRD /boot/${config.system.boot.loader.initrdFile}
-
-    # A variant to boot with 'copytoram'
-    LABEL boot-copytoram
-    MENU LABEL NixOS ${config.system.nixos.label}${config.isoImage.appendToMenuLabel} (copytoram)
-    LINUX /boot/${config.system.boot.loader.kernelFile}
-    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} copytoram
-    INITRD /boot/${config.system.boot.loader.initrdFile}
-
-    # A variant to boot with verbose logging to the console
-    LABEL boot-debug
-    MENU LABEL NixOS ${config.system.nixos.label}${config.isoImage.appendToMenuLabel} (debug)
-    LINUX /boot/${config.system.boot.loader.kernelFile}
-    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} loglevel=7
-    INITRD /boot/${config.system.boot.loader.initrdFile}
-
-    # A variant to boot with a serial console enabled
-    LABEL boot-serial
-    MENU LABEL NixOS ${config.system.nixos.label}${config.isoImage.appendToMenuLabel} (serial console=ttyS0,115200n8)
-    LINUX /boot/${config.system.boot.loader.kernelFile}
-    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} console=ttyS0,115200n8
-    INITRD /boot/${config.system.boot.loader.initrdFile}
-  '';
-
-  isolinuxMemtest86Entry = ''
-    LABEL memtest
-    MENU LABEL Memtest86+
-    LINUX /boot/memtest.bin
-    APPEND ${toString config.boot.loader.grub.memtest86.params}
-  '';
-
-  isolinuxCfg = concatStringsSep "\n"
-    ([ baseIsolinuxCfg ] ++ optional config.boot.loader.grub.memtest86.enable isolinuxMemtest86Entry);
-
   # Setup instructions for rEFInd.
   refind =
     if targetArch == "x64" then
       ''
       # Adds rEFInd to the ISO.
-      cp -v ${pkgs.refind}/share/refind/refind_x64.efi $out/EFI/boot/
+      cp -v ${pkgs.refind}/share/refind/refind_x64.efi $out/boot/
       ''
     else
       "# No refind for ${targetArch}"
@@ -186,7 +113,7 @@ let
 
     # Fonts can be loaded?
     # (This font is assumed to always be provided as a fallback by NixOS)
-    if loadfont (hd0)/EFI/boot/unicode.pf2; then
+    if loadfont (\$root)/boot/unicode.pf2; then
       # Use graphical term, it can be either with background image or a theme.
       # input is "console", while output is "gfxterm".
       # This enables "serial" input and output only when possible.
@@ -207,11 +134,11 @@ let
     ${ # When there is a theme configured, use it, otherwise use the background image.
     if config.isoImage.grubTheme != null then ''
       # Sets theme.
-      set theme=(hd0)/EFI/boot/grub-theme/theme.txt
+      set theme=(\$root)/boot/grub/grub-theme/theme.txt
       # Load theme fonts
-      $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (hd0)/EFI/boot/grub-theme/%P\n")
+      $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (\$root)/boot/grub/grub-theme/%P\n")
     '' else ''
-      if background_image (hd0)/EFI/boot/efi-background.png; then
+      if background_image (\$root)/boot/background.png; then
         # Black background means transparent background when there
         # is a background image set... This seems undocumented :(
         set color_normal=black/black
@@ -224,12 +151,41 @@ let
     ''}
   '';
 
+  grubCfg = pkgs.writeText "grub.cfg" ''
+    # needed to load config from /boot folder
+    insmod configfile
+    # those are needed if the ISO gets written to a USB
+    insmod part_gpt
+    insmod part_msdos
+
+    search --set=root --file /${config.isoImage.volumeID}
+
+    if ! echo; then # if we can't load the echo module, try loading it from the ISO (we're really just testing if we've got all or just a subset of modules)
+      set prefix=($root)/boot/grub # see grub dl.c:71
+      export prefix
+    fi
+
+    # re-try import if anything failed
+
+    # this one fixes a UEFI boot issue (booting in silent mode)
+    insmod all_video
+    insmod configfile
+    # double holds better
+    insmod part_gpt
+    insmod part_msdos
+
+    source ($root)/boot/grub/grub.cfg
+  '';
+
   # The EFI boot image.
   # Notes about grub:
   #  * Yes, the grubMenuCfg has to be repeated in all submenus. Otherwise you
   #    will get white-on-black console-like text on sub-menus. *sigh*
-  efiDir = pkgs.runCommand "efi-directory" {} ''
-    mkdir -p $out/EFI/boot/
+  grubDir = pkgs.runCommand "grub-directory" {} ''
+    mkdir -p $out/boot/grub/
+
+    cp -p "${config.boot.kernelPackages.kernel}/${config.system.boot.loader.kernelFile}" \
+      "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}" $out/boot/
 
     # ALWAYS required modules.
     MODULES="fat iso9660 part_gpt part_msdos \
@@ -242,27 +198,11 @@ let
              echo serial \
             "
 
-    echo "Building GRUB with modules:"
-    for mod in $MODULES; do
-      echo " - $mod"
-    done
-
-    # Modules that may or may not be available per-platform.
-    echo "Adding additional modules:"
-    for mod in efi_uga; do
-      if [ -f ${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget}/$mod.mod ]; then
-        echo " - $mod"
-        MODULES+=" $mod"
-      fi
-    done
+    cp ${grubPkgs.grub2_efi}/share/grub/unicode.pf2 $out/boot/
 
-    # Make our own efi program, we can't rely on "grub-install" since it seems to
-    # probe for devices, even with --skip-fs-probe.
-    ${grubPkgs.grub2_efi}/bin/grub-mkimage -o $out/EFI/boot/boot${targetArch}.efi -p /EFI/boot -O ${grubPkgs.grub2_efi.grubTarget} \
-      $MODULES
-    cp ${grubPkgs.grub2_efi}/share/grub/unicode.pf2 $out/EFI/boot/
+    cat <<EOF > $out/boot/grub/grub.cfg
 
-    cat <<EOF > $out/EFI/boot/grub.cfg
+    insmod all_video
 
     # If you want to use serial for "terminal_*" commands, you need to set one up:
     #   Example manual configuration:
@@ -273,6 +213,9 @@ let
     export with_serial
     clear
     set timeout=10
+
+    search --set=root --file /${config.isoImage.volumeID}
+
     ${grubMenuCfg}
 
     # If the parameter iso_path is set, append the findiso parameter to the kernel
@@ -338,9 +281,7 @@ let
     }
 
     menuentry 'rEFInd' --class refind {
-      # UUID is hard-coded in the derivation.
-      search --set=root --no-floppy --fs-uuid 1234-5678
-      chainloader (\$root)/EFI/boot/refind_x64.efi
+      chainloader (\$root)/boot/refind_x64.efi
     }
     menuentry 'Firmware Setup' --class settings {
       fwsetup
@@ -357,32 +298,6 @@ let
     ${refind}
   '';
 
-  efiImg = pkgs.runCommand "efi-image_eltorito" { buildInputs = [ pkgs.mtools pkgs.libfaketime ]; }
-    # Be careful about determinism: du --apparent-size,
-    #   dates (cp -p, touch, mcopy -m, faketime for label), IDs (mkfs.vfat -i)
-    ''
-      mkdir ./contents && cd ./contents
-      cp -rp "${efiDir}"/EFI .
-      mkdir ./boot
-      cp -p "${config.boot.kernelPackages.kernel}/${config.system.boot.loader.kernelFile}" \
-        "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}" ./boot/
-      touch --date=@0 ./EFI ./boot
-
-      usage_size=$(du -sb --apparent-size . | tr -cd '[:digit:]')
-      # Make the image 110% as big as the files need to make up for FAT overhead
-      image_size=$(( ($usage_size * 110) / 100 ))
-      # Make the image fit blocks of 1M
-      block_size=$((1024*1024))
-      image_size=$(( ($image_size / $block_size + 1) * $block_size ))
-      echo "Usage size: $usage_size"
-      echo "Image size: $image_size"
-      truncate --size=$image_size "$out"
-      ${pkgs.libfaketime}/bin/faketime "2000-01-01 00:00:00" ${pkgs.dosfstools}/sbin/mkfs.vfat -i 12345678 -n EFIBOOT "$out"
-      mcopy -psvm -i "$out" ./EFI ./boot ::
-      # Verify the FAT partition.
-      ${pkgs.dosfstools}/sbin/fsck.vfat -vn "$out"
-    ''; # */
-
   # Name used by UEFI for architectures.
   targetArch =
     if pkgs.stdenv.isi686 || config.boot.loader.grub.forcei686 then
@@ -496,23 +411,13 @@ in
       '';
     };
 
-    isoImage.efiSplashImage = mkOption {
-      default = pkgs.fetchurl {
+    isoImage.splashImage = mkOption {
+      default = pkgs.fetchurl { # TODO: update to resized legacy splash
           url = "https://raw.githubusercontent.com/NixOS/nixos-artwork/a9e05d7deb38a8e005a2b52575a3f59a63a4dba0/bootloader/efi-background.png";
           sha256 = "18lfwmp8yq923322nlb9gxrh5qikj1wsk6g5qvdh31c4h5b1538x";
         };
       description = ''
-        The splash image to use in the EFI bootloader.
-      '';
-    };
-
-    isoImage.splashImage = mkOption {
-      default = pkgs.fetchurl {
-          url = "https://raw.githubusercontent.com/NixOS/nixos-artwork/a9e05d7deb38a8e005a2b52575a3f59a63a4dba0/bootloader/isolinux/bios-boot.png";
-          sha256 = "1wp822zrhbg4fgfbwkr7cbkr4labx477209agzc0hr6k62fr6rxd";
-        };
-      description = ''
-        The splash image to use in the legacy-boot bootloader.
+        The splash image to use in the bootloader.
       '';
     };
 
@@ -536,6 +441,17 @@ in
       '';
     };
 
+    isoImage.appendItems = mkOption {
+      default = [];
+      type = types.listOf types.attrs;
+      description = "Append menuItems <literalExample>{ class = \"copytoram+persistent\"; params = \"boot.persistence=/dev/disk/by-label/nixos-portable copytoram\"; }</literalExample>";
+    };
+
+    isoImage.prependItems = mkOption {
+      default = [];
+      type = types.listOf types.attrs;
+      description = "Prepend menuItems <literalExample>{ class = \"copytoram+persistent\"; params = \"boot.persistence=/dev/disk/by-label/nixos-portable copytoram\"; }</literalExample>";
+    };
   };
 
   config = {
@@ -559,9 +475,7 @@ in
     # here and it causes a cyclic dependency.
     boot.loader.grub.enable = false;
 
-    environment.systemPackages =  [ grubPkgs.grub2 grubPkgs.grub2_efi ]
-      ++ optional canx86BiosBoot pkgs.syslinux
-    ;
+    environment.systemPackages =  [ grubPkgs.grub2 grubPkgs.grub2_efi ];
 
     # In stage 1 of the boot, mount the CD as the root FS by label so
     # that we don't need to know its device.  We pass the label of the
@@ -646,31 +560,18 @@ in
           target = "/nix-store.squashfs";
         }
         { source = config.isoImage.splashImage;
-          target = "/isolinux/background.png";
+          target = "/boot/grub/background.png";
         }
         { source = pkgs.writeText "version" config.system.nixos.label;
           target = "/version.txt";
         }
-      ] ++ optionals canx86BiosBoot [
-        { source = pkgs.substituteAll  {
-            name = "isolinux.cfg";
-            src = pkgs.writeText "isolinux.cfg-in" isolinuxCfg;
-            bootRoot = "/boot";
-          };
-          target = "/isolinux/isolinux.cfg";
-        }
-        { source = "${pkgs.syslinux}/share/syslinux";
-          target = "/isolinux";
+        {
+          source = grubDir;
+          target = "/";
         }
-      ] ++ optionals config.isoImage.makeEfiBootable [
-        { source = efiImg;
-          target = "/boot/efi.img";
-        }
-        { source = "${efiDir}/EFI";
-          target = "/EFI";
-        }
-        { source = (pkgs.writeTextDir "grub/loopback.cfg" "source /EFI/boot/grub.cfg") + "/grub";
-          target = "/boot/grub";
+        {
+          source = pkgs.writeText config.isoImage.volumeID "STUB TO FIND IMAGE";
+          target = "/${config.isoImage.volumeID}";
         }
       ] ++ optionals (config.boot.loader.grub.memtest86.enable && canx86BiosBoot) [
         { source = "${pkgs.memtest86plus}/memtest.bin";
@@ -678,11 +579,7 @@ in
         }
       ] ++ optionals (config.isoImage.grubTheme != null) [
         { source = config.isoImage.grubTheme;
-          target = "/EFI/boot/grub-theme";
-        }
-      ] ++ [
-        { source = config.isoImage.efiSplashImage;
-          target = "/EFI/boot/efi-background.png";
+          target = "/boot/grub/grub-theme";
         }
       ];
 
@@ -691,15 +588,15 @@ in
     # Create the ISO image.
     system.build.isoImage = pkgs.callPackage ../../../lib/make-iso9660-image.nix ({
       inherit (config.isoImage) isoName compressImage volumeID contents;
-      bootable = canx86BiosBoot;
-      bootImage = "/isolinux/isolinux.bin";
-      syslinux = if canx86BiosBoot then pkgs.syslinux else null;
+
+      grubDir = grubDir;
+      grubCfg = grubCfg;
+
+      mbrBootable = canx86BiosBoot;
     } // optionalAttrs (config.isoImage.makeUsbBootable && canx86BiosBoot) {
       usbBootable = true;
-      isohybridMbrImage = "${pkgs.syslinux}/share/syslinux/isohdpfx.bin";
     } // optionalAttrs config.isoImage.makeEfiBootable {
       efiBootable = true;
-      efiBootImage = "boot/efi.img";
     });
 
     boot.postBootCommands =
