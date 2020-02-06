From: "artisdom" <artisdom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating GRUB menu [?] takes far longer on 17.09ish (on EC2) than I remember
Date: Thu, 06 Feb 2020 06:01:29 +0000
Message-ID: <23878.c582751060@nixpkgs.nixlore.dev>
In-Reply-To: <23878@nixpkgs.nixlore.dev>
References: <23878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23878#issuecomment-582751060
X-GitHub-Login: artisdom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen the same issue after enabling "boot.loader.grub.useOSProber",
the workaround I'm using is enabling "useOSProber" once, then copy the generated entries from /boot/grub/grub.cfg to /etc/nixos/configuration.nix, and then disable "useOSProber".

```
  # Use the systemd-boot EFI boot loader.
  # boot.loader.systemd-boot.enable = true;
  # boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.efiInstallAsRemovable = true;
  boot.loader.grub.efiSupport            = true;
  boot.loader.grub.fsIdentifier          = "label";
  boot.loader.grub.devices               = [ "nodev" ];
  boot.loader.grub.useOSProber = false;
  boot.loader.grub.extraEntries = ''

    menuentry 'Ubuntu 19.10 (19.10) (on /dev/sda1)' --class ubuntu --class gnu-linux --class gnu --class os $menuentry_id_option 'osprober-gnulinux-simple-06491627-dce5-459c-95a6-a0e5d4e15c1a' {
            insmod part_gpt
            insmod ext2
            set root='hd0,gpt1'
            if [ x$feature_platform_search_hint = xy ]; then
              search --no-floppy --fs-uuid --set=root --hint-bios=hd0,gpt1 --hint-efi=hd0,gpt1 --hint-baremetal=ahci0,gpt1  06491627-dce5-459c-95a6-a0e5d4e15c1a
            else
              search --no-floppy --fs-uuid --set=root 06491627-dce5-459c-95a6-a0e5d4e15c1a
            fi
            linux /boot/vmlinuz-5.3.0-40-generic root=UUID=06491627-dce5-459c-95a6-a0e5d4e15c1a ro quiet splash $vt_handoff
            initrd /boot/initrd.img-5.3.0-40-generic
    }

    menuentry 'Arch Linux (on /dev/sda10)' --class arch --class gnu-linux --class gnu --class os $menuentry_id_option 'osprober-gnulinux-simple-990e4bbf-90f7-48d2-b663-c1987f67db9f' {
            insmod part_gpt
            insmod ext2
            set root='hd0,gpt10'
            if [ x$feature_platform_search_hint = xy ]; then
              search --no-floppy --fs-uuid --set=root --hint-bios=hd0,gpt10 --hint-efi=hd0,gpt10 --hint-baremetal=ahci0,gpt10  990e4bbf-90f7-48d2-b663-c1987f67db9f
            else
              search --no-floppy --fs-uuid --set=root 990e4bbf-90f7-48d2-b663-c1987f67db9f
            fi
            linux /boot/vmlinuz-linux root=UUID=990e4bbf-90f7-48d2-b663-c1987f67db9f rw loglevel=3 quiet
            initrd /boot/initramfs-linux.img
    }

    menuentry 'Windows Boot Manager (on /dev/sdb1)' --class windows --class os $menuentry_id_option 'osprober-efi-CAF8-9E7D' {
            insmod part_gpt
            insmod fat
            set root='hd1,gpt1'
            if [ x$feature_platform_search_hint = xy ]; then
              search --no-floppy --fs-uuid --set=root --hint-bios=hd1,gpt1 --hint-efi=hd1,gpt1 --hint-baremetal=ahci1,gpt1  CAF8-9E7D
            else
              search --no-floppy --fs-uuid --set=root CAF8-9E7D
            fi
            chainloader /efi/Microsoft/Boot/bootmgfw.efi
    }

    menuentry "Reboot" {
      reboot
    }
    menuentry "Poweroff" {
      halt
    }
  '';
```

The same issue has also been reported to Debian here, but has been closed.
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=508834
