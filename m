From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Sun, 27 Sep 2026 09:18:56 +0000
Message-ID: <567389.patch.a0afab7a12cc@nixpkgs.nixlore.dev>
In-Reply-To: <567389@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389/commits/a0afab7a12ccd9b87688d268cab63e92713511d7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 325 ++++++++++---------
 1 file changed, 178 insertions(+), 147 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index ff3277de9409..7b1dc204766b 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -23,7 +23,7 @@ let
         # Fallback to UEFI console for boot, efifb sometimes has difficulties.
         terminal_output console
 
-        linux ${image} \''${isoboot} ${params}
+        linux ${image} ''${isoboot} ${params}
         initrd ${initrd}
       }
     '';
@@ -218,6 +218,9 @@ let
 
   grubPkgs = if config.boot.loader.grub.forcei686 then pkgs.pkgsi686Linux else pkgs;
 
+  # Per-(sub)menu GRUB config snippet
+  # * ''${loadFontsCalls} gets substituted via envsubst in a final step, because it
+  #   requires running `find` on the configured theme path
   grubMenuCfg = ''
     set textmode=${lib.boolToString (config.isoImage.forceTextMode)}
 
@@ -251,7 +254,7 @@ let
       ]
     }
 
-    if [ "\$textmode" == "false" ]; then
+    if [ "$textmode" == "false" ]; then
       terminal_output gfxterm
       terminal_input  console
     else
@@ -262,110 +265,200 @@ let
       set menu_color_highlight=white/blue
     fi
 
-    ${
-      # When there is a theme configured, use it, otherwise use the background image.
-      if config.isoImage.grubTheme != null then
-        ''
-          # Sets theme.
-          set theme=(\$root)/EFI/BOOT/grub-theme/theme.txt
-          # Load theme fonts
-          $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (\$root)/EFI/BOOT/grub-theme/%P\n")
-        ''
-      else
-        ''
-          if background_image (\$root)/EFI/BOOT/efi-background.png; then
-            # Black background means transparent background when there
-            # is a background image set... This seems undocumented :(
-            set color_normal=black/black
-            set color_highlight=white/blue
-          else
-            # Falls back again to proper colors.
-            set menu_color_normal=cyan/blue
-            set menu_color_highlight=white/blue
-          fi
-        ''
-    }
+  ''
+  # When there is a theme configured, use it, otherwise use the background image.
+  + (
+    if config.isoImage.grubTheme != null then
+      ''
+        # Sets theme.
+        set theme=($root)/EFI/BOOT/grub-theme/theme.txt
+        # Load theme fonts
+        ''${loadFontsCalls}
+      ''
+    else
+      ''
+        if background_image ($root)/EFI/BOOT/efi-background.png; then
+          # Black background means transparent background when there
+          # is a background image set... This seems undocumented :(
+          set color_normal=black/black
+          set color_highlight=white/blue
+        else
+          # Falls back again to proper colors.
+          set menu_color_normal=cyan/blue
+          set menu_color_highlight=white/blue
+        fi
+      ''
+  )
+  + ''
 
     hiddenentry 'Text mode' --hotkey 't' {
-      loadfont (\$root)/EFI/BOOT/unicode.pf2
+      loadfont ($root)/EFI/BOOT/unicode.pf2
       set textmode=true
       terminal_output console
     }
 
-    ${lib.optionalString (config.isoImage.grubTheme != null) ''
-      hiddenentry 'GUI mode' --hotkey 'g' {
-        $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (\$root)/EFI/BOOT/grub-theme/%P\n")
-        set textmode=false
-        terminal_output gfxterm
-      }
-    ''}
+  ''
+  + lib.optionalString (config.isoImage.grubTheme != null) ''
+    hiddenentry 'GUI mode' --hotkey 'g' {
+      ''${loadFontsCalls}
+      set textmode=false
+      terminal_output gfxterm
+    }
   '';
 
-  # The EFI boot image.
-  # Notes about grub:
+  # The full GRUB config.
   #  * Yes, the grubMenuCfg has to be repeated in all submenus. Otherwise you
   #    will get white-on-black console-like text on sub-menus. *sigh*
+  grubFullCfg = pkgs.writers.writeText "grub-full.cfg" (
+    ''
+      set timeout=${toString grubEfiTimeout}
+
+      clear
+      # This message will only be viewable on the default (UEFI) console.
+      echo ""
+      echo "Loading graphical boot menu..."
+      echo ""
+      echo "Press 't' to use the text boot menu on this console..."
+      echo ""
+
+    ''
+    + grubMenuCfg
+    + ''
+
+      # If the parameter iso_path is set, append the findiso parameter to the kernel
+      # line. We need this to allow the nixos iso to be booted from grub directly.
+      if [ ''${iso_path} ] ; then
+        set isoboot="findiso=''${iso_path}"
+      fi
+
+      #
+      # Menu entries
+      #
+
+    ''
+    + (buildMenuGrub2 { })
+    + ''
+      submenu "Options" --class submenu --class hidpi {
+    ''
+    + grubMenuCfg
+    + (lib.concatMapStringsSep "\n" (
+      {
+        title,
+        class,
+        params,
+      }:
+      ''
+        submenu "${title}" --class ${class} {
+          ${grubMenuCfg}
+          ${buildMenuGrub2 { inherit params; }}
+        }
+      ''
+    ) optionsSubMenus)
+    + ''
+      }
+    ''
+    + lib.optionalString config.boot.loader.grub.memtest86.enable ''
+      menuentry 'Memtest86+' --class debug {
+        linux ($root)/boot/memtest.bin ${toString config.boot.loader.grub.memtest86.params}
+      }
+    ''
+    + ''
+      menuentry 'Firmware Setup' --class settings {
+        fwsetup
+        clear
+        echo ""
+        echo "If you see this message, your EFI system doesn't support this feature."
+        echo ""
+      }
+      menuentry 'Shutdown' --class shutdown {
+        halt
+      }
+    ''
+  );
+
+  grubModulesRequired = [
+    # Basic modules for filesystems and partition schemes
+    "fat"
+    "iso9660"
+    "part_gpt"
+    "part_msdos"
+
+    # Basic stuff
+    "normal"
+    "boot"
+    "linux"
+    "configfile"
+    "loopback"
+    "chain"
+    "halt"
+
+    # Allows rebooting into firmware setup interface
+    "efifwsetup"
+
+    # EFI Graphics Output Protocol
+    "efi_gop"
+
+    # User commands
+    "ls"
+
+    # System commands
+    "search"
+    "search_label"
+    "search_fs_uuid"
+    "search_fs_file"
+    "echo"
+
+    # We're not using it anymore, but we'll leave it in so it can be used
+    # by user, with the console using "C"
+    "serial"
+
+    # Graphical mode stuff
+    "gfxmenu"
+    "gfxterm"
+    "gfxterm_background"
+    "test"
+    "loadenv"
+    "all_video"
+    "videoinfo"
+
+    # File types for graphical mode
+    "png"
+  ];
+
+  grubModulesOptional = [
+    "efi_uga"
+  ];
+
+  # The EFI boot image.
   efiDir =
     pkgs.runCommand "efi-directory"
       {
-        nativeBuildInputs = [ pkgs.buildPackages.grub2_efi ];
+        nativeBuildInputs = with pkgs.buildPackages; [
+          gettext # envsubst
+          grub2_efi
+        ];
         strictDeps = true;
       }
       ''
         mkdir -p $out/EFI/BOOT
+        export loadFontsCalls="$(
+          find ${config.isoImage.grubTheme} \
+            -iname '*.pf2' \
+            -printf 'loadfont ($root)/EFI/BOOT/grub-theme/%P\n'
+        )"
+        envsubst "\''${loadFontsCalls}" <${grubFullCfg} >$out/EFI/BOOT/grub.cfg
+
+        echo "Checking full config: $out/EFI/BOOT/grub.cfg"
+        grub-script-check $out/EFI/BOOT/grub.cfg || (
+          cat --number $out/EFI/BOOT/grub.cfg
+          exit 1
+        )
 
         # Add a marker so GRUB can find the filesystem.
         touch $out/EFI/nixos-installer-image
 
         # ALWAYS required modules.
-        MODULES=(
-          # Basic modules for filesystems and partition schemes
-          "fat"
-          "iso9660"
-          "part_gpt"
-          "part_msdos"
-
-          # Basic stuff
-          "normal"
-          "boot"
-          "linux"
-          "configfile"
-          "loopback"
-          "chain"
-          "halt"
-
-          # Allows rebooting into firmware setup interface
-          "efifwsetup"
-
-          # EFI Graphics Output Protocol
-          "efi_gop"
-
-          # User commands
-          "ls"
-
-          # System commands
-          "search"
-          "search_label"
-          "search_fs_uuid"
-          "search_fs_file"
-          "echo"
-
-          # We're not using it anymore, but we'll leave it in so it can be used
-          # by user, with the console using "C"
-          "serial"
-
-          # Graphical mode stuff
-          "gfxmenu"
-          "gfxterm"
-          "gfxterm_background"
-          "test"
-          "loadenv"
-          "all_video"
-          "videoinfo"
-
-          # File types for graphical mode
-          "png"
-        )
+        MODULES=(${lib.strings.concatMapStringsSep " " lib.strings.escapeShellArg grubModulesRequired})
 
         echo "Building GRUB with modules:"
         for mod in ''${MODULES[@]}; do
@@ -374,7 +467,7 @@ let
 
         # Modules that may or may not be available per-platform.
         echo "Adding additional modules:"
-        for mod in efi_uga; do
+        for mod in ${lib.strings.concatStringsSep " " grubModulesOptional}; do
           if [ -f ${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget}/$mod.mod ]; then
             echo " - $mod"
             MODULES+=("$mod")
@@ -390,68 +483,6 @@ let
           -O ${grubPkgs.grub2_efi.grubTarget} \
           ''${MODULES[@]}
         cp ${grubPkgs.grub2_efi}/share/grub/unicode.pf2 $out/EFI/BOOT/
-
-        cat <<EOF > $out/EFI/BOOT/grub.cfg
-
-        set timeout=${toString grubEfiTimeout}
-
-        clear
-        # This message will only be viewable on the default (UEFI) console.
-        echo ""
-        echo "Loading graphical boot menu..."
-        echo ""
-        echo "Press 't' to use the text boot menu on this console..."
-        echo ""
-
-        ${grubMenuCfg}
-
-        # If the parameter iso_path is set, append the findiso parameter to the kernel
-        # line. We need this to allow the nixos iso to be booted from grub directly.
-        if [ \''${iso_path} ] ; then
-          set isoboot="findiso=\''${iso_path}"
-        fi
-
-        #
-        # Menu entries
-        #
-
-        ${buildMenuGrub2 { }}
-        submenu "Options" --class submenu --class hidpi {
-          ${grubMenuCfg}
-
-          ${lib.concatMapStringsSep "\n" (
-            {
-              title,
-              class,
-              params,
-            }:
-            ''
-              submenu "${title}" --class ${class} {
-                ${grubMenuCfg}
-                ${buildMenuGrub2 { inherit params; }}
-              }
-            ''
-          ) optionsSubMenus}
-        }
-
-        ${lib.optionalString config.boot.loader.grub.memtest86.enable ''
-          menuentry 'Memtest86+' --class debug {
-            linux (\$root)/boot/memtest.bin ${toString config.boot.loader.grub.memtest86.params}
-          }
-        ''}
-        menuentry 'Firmware Setup' --class settings {
-          fwsetup
-          clear
-          echo ""
-          echo "If you see this message, your EFI system doesn't support this feature."
-          echo ""
-        }
-        menuentry 'Shutdown' --class shutdown {
-          halt
-        }
-        EOF
-
-        grub-script-check $out/EFI/BOOT/grub.cfg
       '';
 
   efiImg =
