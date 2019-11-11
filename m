From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 11 Nov 2019 12:10:16 +0000
Message-ID: <63720.c552419451@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-552419451
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ardumont this seems like your system config's boot section is not properly defined.

Yes, it sure does.

But that's already what i declare though:

```
    loader = {
      # NixOS wants to enable GRUB by default
      grub.enable = false;
      raspberryPi = {
        enable = true;
        version = 4;
        # not working yet https://github.com/NixOS/nixpkgs/pull/70796#issuecomment-552238845
        uboot = false;
        # possibility to add some config.txt stanza
        # firmwareConfig = ''
      };
      # Enables the generation of /boot/extlinux/extlinux.conf
      generic-extlinux-compatible.enable = true;
    };

  # for the next point
  fileSystems = {
    "/" = {  # bootable as per other images
      device = "/dev/disk/by-label/NIXOS_SD";
      fsType = "ext4";
    };
    "/boot/firmware" = {  # for ease of introspection, it should not really be needed... i think?
      device = "/dev/disk/by-label/FIRMWARE";
      fsType = "vfat";
    };
  };

```

> Also, I think the bootloader assumes the firmware partition is mounted to /boot, while the sd image mounts it to /boot/firmware.

That's the part where i'm a bit fuzzy reading through the different image definitions (and tryouts).
So thanks for pointing it out. I'll have a look again there ;)
