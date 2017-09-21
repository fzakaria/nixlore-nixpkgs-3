From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't setup LUKS on BIOS/legacy system
Date: Thu, 21 Sep 2017 23:49:06 +0000
Message-ID: <29654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29654
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried installing NixOS on a LUKS encrypted disk. The installation of grub fails with the error described in #11521. The problem is the device I'm installing grub to is mounted and I don't have a /boot EFI partition.

### Steps to reproduce
1. Boot in BIOS mode
2. Partition the drive like this (GTP):

| Device      | Size  | Type                   |
| :-----------: | -----: | :---------------------|
| /dev/sda1 |    1M | BIOS boot          |
| /dev/sda2 |    4G | Linux swap         |
| /dev/sda3 |  30G | Linux filesystem  |
| /dev/sda4 |    xG | Linux filesystem  |

3. Build NixOS using this options
```
boot.initrd.luks.devices = {
  "swap".device = "/dev/sda2";
  "nixos".device = "/dev/sda3";
  "home".device = "/dev/sda4";
}

boot.loader.grub.device = "/dev/sda";

fileSystem."/" = {
  device = "/dev/mapper/nixos";
  fsType = "ext4";
}

fileSystem."/home" = {
  device = "/dev/mapper/home";
  fsType = "ext4";
}

swapDevices = [ { label = "swap"; } ];
```


## Technical details

* System: 17.03.1853.b7e4857dd9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29654
