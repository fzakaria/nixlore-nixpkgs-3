From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ati_unfree + linux 4.9.x + GNOME3 = Unable to run X server
Date: Sun, 04 Nov 2018 04:21:52 +0000
Message-ID: <49726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49726
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My iMac has a AMD Mobility Radeon HD 5850 GPU, so i want to benchmark if the proprietary driver has better performance for gaming.

It don't build with current kernel https://github.com/NixOS/nixpkgs/issues/36802
but also don't work anymore with 4.9 kernel.
Everything builds, but X can't start a GNOME3 session (other desktops might work?)

After the boot i see just a blinking cursor, but can't type anything.

journalctl -b > https://gist.github.com/davidak/cc3f9caabc53d55f0fc804ec1796a88c

### Steps to reproduce

```
  boot.kernelPackages = pkgs.linuxPackages_4_9;
  hardware.cpu.intel.updateMicrocode = true;
  services.xserver.videoDrivers = [ "ati_unfree" ];
  hardware.opengl.driSupport32Bit = true;
  nixpkgs.config.allowUnfree = true;
```

See complete config here: https://github.com/davidak/nixos-config/blob/69a516af83ec1093575a08ed363a7af13d79aee0/machines/imac/configuration.nix

## Technical details

My nixpkgs is on 18.09 channel with https://github.com/NixOS/nixpkgs/pull/49722 applied.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.135, NixOS, 18.09.git.06fb025 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.1023.06fb0253afa, nixos-hardware, nixos-unstable-19.03pre156996.c70ad805d21"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49726
