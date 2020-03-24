From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to setup keyfile LUKS with `nixos-install`
Date: Tue, 24 Mar 2020 06:40:43 +0000
Message-ID: <83266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83266
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nixos-install` seems not correctly solving where `extraInitrd` file is. In particular, if I setup key file at first with `nixos-install`, the installation reports no warning or error, while after reboot, NixOS could not find key file.
(see also [post in forum](https://discourse.nixos.org/t/extrainitrd-doesnt-play-well-in-fresh-nixos-installation/6390))

**To Reproduce**
Steps to reproduce the behavior:
Suppose we have `/dev/sda1` unencrypted as `/mnt/boot/efi/` and `/dev/sda2` encrypted as `/mnt/` (naming `cryptroot`).
1. Generate key file and add it to a partition as follows.
```bash
dd bs=512 count=4 if=/dev/random of=/mnt/keyfile.bin iflag=fullblock
echo /mnt/keyfile.bin | cpio -o -H newc -R +0:+0 --reproducible | gzip -9 >${MOUNTPOINT}/boot/initrd.keys.gz
cryptsetup luksAddKey /dev/sda2 /mnt/keyfile.bin
chmod 600 /mnt/keyfile.bin
chmod 600 /mnt/boot/initrd.keys.gz
```
2. Add following options in addition to what `nixos-generate-config` provides:
```nix
boot.initrd.luks.devices."cryptroot".keyFile = "/keyfile.bin";
boot.loader.grub.extraInitrd = "/boot/initrd.keys.gz";
```
(Full configuration regarding this part is at [here](https://github.com/LEXUGE/nixos/blob/master/src/system/boot.nix))
3. `nixos-install`

**NOTE: above steps work flawless if you are not in fresh installation. (i.e. generate key file, add it and `nixos-rebuild switch`)**

**Expected behavior**
After keying in the passphrase for GRUB to decrypt the `/boot`, I don't need to type it again and NixOS should use key file to decrypt it automatically.

**Screenshots**
![photo_2020-03-24_08-24-07](https://user-images.githubusercontent.com/13804737/77395444-8c29be00-6ddc-11ea-904f-4ae9ffec0251.jpg)

**Additional context**
I think this is caused because nix under LiveCD could not interpret `/boot/initrd.keys.gz` as `/mnt/boot/initrd.keys.gz`. But I found no complaint or warning from nix during `nixos-install`.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.9, NixOS, 20.09pre217537.d96bd3394b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre217537.d96bd3394b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83266
