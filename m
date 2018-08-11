From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-generate-config` multi-device file systems: only one luks device entry generated
Date: Sat, 11 Aug 2018 21:21:47 +0000
Message-ID: <44917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44917
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use a Btrfs multi-device file system as my / fs. While the mount command requires only one of the devices to be mentioned, the other Btrfs devices forming the whole file system are discovered at runtime.
If using them on top of LUKS encryption, that means all luks devices need to be unlocked for the mount to succeed. Nevertheless `nixos-generate-config` only creates a `boot.initrd.luks.devices` entry for the device mentioned in the mount command, thus causing all other devices not to be unlocked and the mount to fail.

### Steps to reproduce

1. Set up a multi-device Btrfs file system on top of 2 LUKS containers:
```
cryptsetup luksFormat /dev/sda1
cryptsetup luksFormat /dev/sda2
cryptsetup luksOpen /dev/sda1 crypt1
cryptsetup luksOpen /dev/sda2 crypt2
mkfs.btrfs -d single /dev/mapper/crypt{1,2}
mount /dev/mapper/crypt1 /mnt
```
2. run `nixos-generate-config --root /mnt`
3. see that there's only a `boot.initrd.luks.devices` entry for /dev/sda1 but none for /dev/sda2


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.03.132847.aec217852f2 (Impala)`                                                                                                                                                                        
 - multi-user?: `yes`                                                                                                                                                                                                                        
 - sandbox: `no`                                                                                                                                                                                                                             
 - version: `nix-env (Nix) 2.0.4`                                                                                                                                                                                                            
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44917
