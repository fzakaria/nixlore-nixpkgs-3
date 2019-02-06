From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Manual is wrong. How to install?
Date: Wed, 06 Feb 2019 12:09:55 +0000
Message-ID: <55332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55332
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My motherboard uses UEFI, not BIOS, but the NixOS installer gives this error:
```
[root@nixos:~]# nixos-install
building the configuration in /mnt/etc/nixos/configuration.nix...
error: 
Failed assertions:
- You must set the option ‘boot.loader.grub.devices’ or 'boot.loader.grub.mirroredBoots' to make the system bootable.
(use '--show-trace' to show detailed location information)
```

Following the instructions [here](https://itsfoss.com/check-uefi-or-bios/) to see if the system is UEFI or BIOS , there is no such folder as "/sys/firmware/efi" . How is this possible?

> Check if you are using UEFI or BIOS on Linux
>
> The easiest way to find out if you are running UEFI or BIOS is to look for a folder /sys/firmware/efi. The folder will be missing if your system is using BIOS.

After doing what the error message tells me, it tries to install NixOS, but fails a different way:

```
[root@nixos:~]# nixos-install                        
building the configuration in /mnt/etc/nixos/configuration.nix...
[168 built, 375 copied (1556.3 MiB), 7.5 MiB DL]
copying channel...
installing the boot loader...
setting up /etc...
Initializing machine ID from random generator.
updating GRUB 2 menu...
mktemp: failed to create directory via template ‘/tmp/os-prober.XXXXXX’: No such file or directory
grub-probe: error: cannot find a GRUB drive for /dev/sda1.  Check your device.map.
mktemp: failed to create directory via template ‘/tmp/os-prober.XXXXXX’: No such file or directory
Found Windows 10 on /dev/sdc1
installing the GRUB 2 boot loader on /dev/nvme0n1...
Installing for i386-pc platform.
/nix/store/zgcj53sxwri8wjm7zxw82c8cv67qjwfn-grub-2.02/sbin/grub-install: warning: this GPT partition label contains no BIOS Boot Partition; embedding won't be possible.
/nix/store/zgcj53sxwri8wjm7zxw82c8cv67qjwfn-grub-2.02/sbin/grub-install: warning: Embedding is not possible.  GRUB can only be installed in this setup by using blocklists.  However, blocklists are UNRELIABLE and their use is discouraged..
/nix/store/zgcj53sxwri8wjm7zxw82c8cv67qjwfn-grub-2.02/sbin/grub-install: error: will not proceed with blocklists.
/nix/store/qn1321bzrc0v9pzyznmhw0zvj8p8dnyi-install-grub.pl: installation of GRUB on /dev/nvme0n1 failed
```

## Technical details

I have ASrock Z170m Pro4s motherboard
https://www.asrock.com/mb/Intel/Z170M%20Pro4S/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55332
