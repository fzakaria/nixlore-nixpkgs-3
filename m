From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default kernel in nixos-19.03 doesn't find luks volume
Date: Sat, 27 Apr 2019 04:57:38 +0000
Message-ID: <60305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60305
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After switching from channel nixos-18.09 to nixos-19.03 and issuing 
```bash
sudo nixos-rebuild switch --upgrade
```
udev can't find the volume where my operating system is.

### Steps to reproduce

configuration.nix
```
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  # decrypt LUKS partition
  boot.initrd.luks.devices = [
    {
      name = "root";
      device = "/dev/nvme0n1p2";
      preLVM = true;
    }
  ];

  boot.extraModulePackages = [
    config.boot.kernelPackages.broadcom_sta
  ];
  boot.initrd.kernelModules = [
    "wl"
  ];
```
command
```bash
sudo nixos-rebuild switch --upgrade
```
Note that the problem was solved by pinning the kernel to an older version
```nix
  # Pin kernel
  boot.kernelPackages = pkgs.linuxPackages_4_14;
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.113, NixOS, 19.03.172361.cf3e277dd0b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(dmvianna): `""`
 - channels(root): `"nixos-19.03.172361.cf3e277dd0b, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

The kernel that doesn't boot is Linux kernel 4.19.36. On 18.09 I was using Linux kernel 4.14.105.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60305
