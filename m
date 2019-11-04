From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to acquire RNG protocol: Not Found
Date: Mon, 04 Nov 2019 11:54:43 +0000
Message-ID: <72773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72773
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
During the boot getting message
SHA256 validated
**Failed to acquire RNG protocol: Not Found**

**To Reproduce**
1. In configure.nix using "kernelPackages = pkgs.linuxPackages_latest;"
2.  Message during the boot **Failed to acquire RNG protocol: Not Found**

**Expected behaviour**
No error message on RNG

**Additional context**
NixOS running on older Desktop PC 
Specs:
Intel(R) i7-4770K CPU
ASUS MAXIMUS VI GENE

```
bootctl
System:
     Firmware: UEFI 2.31 (American Megatrends 4.654)
  Secure Boot: disabled
   Setup Mode: user

Current Boot Loader:
      Product: systemd-boot 243
     Features: ✓ Boot counting
               ✓ Menu timeout control
               ✓ One-shot menu timeout control
               ✓ Default entry control
               ✓ One-shot entry control
               ✓ Support for XBOOTLDR partition
               ✓ Support for passing random seed to OS
          ESP: /dev/disk/by-partuuid/11c984ea-e7a4-4eb0-a235-476c97f80cfe
         File: └─/EFI/systemd/systemd-bootx64.efi

Random Seed:
 Passed to OS: yes
 System Token: set
       Exists: yes

...
...
...

Default Boot Loader Entry:
        title: NixOS (Generation 56 NixOS 19.09.1019.c5aabb0d603, Linux Kernel 5.3.8, Built on 2019-11-04)
           id: nixos-generation-56
       source: /boot/loader/entries/nixos-generation-56.conf
      version: Generation 56 NixOS 19.09.1019.c5aabb0d603, Linux Kernel 5.3.8, Built on 2019-11-04
   machine-id: 56c6d4e336564850a9873710478633b1
        linux: /efi/nixos/pqwx8b5imy39vchh925hqh6zclw7a2pv-linux-5.3.8-bzImage.efi
       initrd: /efi/nixos/jf1c9z9m21p6cqbr0pbsnc599kax55kp-initrd-linux-5.3.8-initrd.efi
      options: systemConfig=/nix/store/r535x985xpp2b8xl8xrh0f14b4hpv9km-nixos-system-desktop-nixos-19.09.1019.c5aabb0d603 init=/nix/store/r535x985xpp2b8xl8xrh0f14b4hpv9km-nixos-system-desktop-nixos-19.09.1019.c>

```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603, home-manager, unstable-20.03pre196586.b943338ea58"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Note: On arch linux forum is a similar bug posted > https://bugs.archlinux.org/task/63698
Bug Opened on systemd > https://github.com/systemd/systemd/issues/13503

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72773
