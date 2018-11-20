From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3 enables networkmanager, which disables useDHCP, which breaks initrd network
Date: Tue, 20 Nov 2018 07:39:37 +0000
Message-ID: <50832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50832
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On a system with initrd networking configured with DHCP, if you change `services.xserver.desktopManager.gnome3.enable` to `true`, suddenly

* nixos/modules/services/x11/desktop-managers/gnome3.nix defaults `networking.networkmanager.enable` to `true`,
* so nixos/modules/services/networking/networkmanager.nix forces `networking.useDHCP` to `false`,
* so nixos/modules/system/boot/initrd-network.nix refuses to run `udhcpc`,
* so the initrd environment has no networking.

You might agree that this is a surprising consequence of enabling a desktop environment.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 18.09.1373.50fb6820759 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1373.50fb6820759"`
 - channels(anders): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50832
