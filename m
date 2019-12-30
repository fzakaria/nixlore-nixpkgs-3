From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: useOSProber fails to detect (LVM-installed) OSes
Date: Mon, 30 Dec 2019 11:54:13 +0000
Message-ID: <76690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76690
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Setting `boot.loader.grub.useOSProber = true;` in `configuration.nix` does *not* add Ubuntu to GRUB, despite `sudo os-prober` finding it. Ubuntu is on an LVM partition, but NixOS is not.

**To Reproduce**
Steps to reproduce the behavior:
1. `Add boot.loader.grub.useOSProber = true;` to `configuration.nix`
2. `sudo nixos-rebuild switch --install-bootloader`

**Expected behavior**
Ubuntu appearing in GRUB

**Additional context**
- [Configuration](https://github.com/jakobrs/nixos-configuration/blob/os-prober-madness/configuration.nix)
- UEFI
- Partition format:
  ```
  /dev/sda
  + /dev/sda1             FAT32 ESP system partition
  + /dev/sda2             LVM partition
  | + /dev/vgubuntu/root  Ubuntu root
  | + /dev/vgubuntu/swap  Ubuntu swap
  + /dev/sda3             ext4 partition with NixOS
  ```
- Running `nix-shell -p os-prober --run "sudo os-prober"` yields
  ```
  /dev/mapper/vgubuntu-root:Ubuntu 19.10 (19.10):Ubuntu:linux
  ```
- **This *did* work with a previous installation of Ubuntu that was not using LVM.**

**Metadata**
- system: `"x86_64-linux"`
- host os: `Linux 5.4.1, NixOS, 19.09.1529.808d3c6d123 (Loris)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3`
- channels(jakob): `"nixpkgs-20.03pre206749.5a3c1eda46e"`
- nixpkgs: `/home/jakob/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76690
