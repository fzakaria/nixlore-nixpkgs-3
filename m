From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Wed, 13 May 2020 19:59:35 +0000
Message-ID: <23926.c628214078@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-628214078
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the Raspberry Pi folks chiming in: [`boot.loader.generic-extlinux-compatible.configurationLimit`](https://nixos.org/nixos/options.html#boot.loader.generic-extlinux-compatible.configurationlimit) should probably be set lower (looks like it's the corrollary to the `grub` setting people mention above).

You will likely need to manually delete some files in `/boot/nixos/` before you can `sudo nixos-rebuild switch` -- perhaps look for names that suggest part of an older linux kernel.

Unfortunately it looks like the total size of a single boot configuration is ~50M, so my 130MB boot partition probably won't do much good.

```console
$ ls /boot/nixos
66i7fz4ssgh90pw352qm1wd6yig7k1z3-linux-5.6.12-dtbs  66i7fz4ssgh90pw352qm1wd6yig7k1z3-linux-5.6.12-Image  6cw641p81man2k0p4iavwbvwf8j5pzzd-initrd-linux-5.6.12-initrd
$ du -sh /boot/nixos/
53M	/boot/nixos/
```

On the other hand, it looks like the wiki has been updated to [recommend against using a separate boot partition on NixOS >= 19.09](https://nixos.wiki/wiki/NixOS_on_ARM#NixOS_installation_.26_configuration):

```
# File systems configuration for using the installer's partition layout
  fileSystems = {
    # Prior to 19.09, the boot partition was hosted on the smaller first partition
    # Starting with 19.09, the /boot folder is on the main bigger partition.
    # The following is to be used only with older images.
    /*
    "/boot" = {
      device = "/dev/disk/by-label/NIXOS_BOOT";
      fsType = "vfat";
    };
    */
    "/" = {
      device = "/dev/disk/by-label/NIXOS_SD";
      fsType = "ext4";
    };
  };
```

Also see the section on the same page: `Disable use of /boot partition`
