From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install NixOS on btrfs encrypted root
Date: Sat, 28 May 2016 16:46:09 +0000
Message-ID: <15786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15786
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installer is doing something wrong when installing on an encrypted btrfs root. At install time everything's okay. At boot time the following things happen:
- User is asked for the passphrase (which is correct)
- If the passphrase is correct it then fails complaining about not being able to mount root on /mnt-root
- If "continue" is chosen at this point, kernel panics and no emergency shell is spawn
### Steps to reproduce
1. Boot the nixos-emu graphical installer
2. Setup disk partitions like this: a small sda1 for boot, the rest goes to sda2 for use as luks container
3. cryptsetup luksFormat /dev/sda2
4. cryptsetup open /dev/sda2 cryptoroot
5. format cryptoroot with mkfs.btrfs
6. mount /dev/mapper/cryptoroot in /mnt
7. mount /dev/sda1 in /mnt/boot (after creating the mountpoint)
8. proceed with installation (config below)
9. reboot

Relevant parts of `configuration.nix`

```
 # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  # Define on which hard drive you want to install Grub.
  boot.loader.grub.device = "/dev/sda";

  # LUKS configuration
  boot.initrd.luks.devices = [ { name = "luksroot"; device = "/dev/sda2"; } ];

  fileSystems."/" =
    { device = "/dev/mapper/luksroot";
      fsType = "btrfs";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/537d95d8-0f65-41ac-9d36-79d2dd3c312f";
      fsType = "ext2";
    };
```

the hardware-configuration file of course has no parts about the filtesystems.

following the very same procedure by changing `mkfs.btrfs` to `mkfs.ext4` makes everything work so I assume it's just a btrfs related problem
## Technical details

NixOS version: 16.03.714.69420c5 (Emu)
16.03.714.69420c5 (Emu)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15786
