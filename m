From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome3 and Pantheon in the same system does not build
Date: Thu, 11 Jul 2019 00:51:30 +0000
Message-ID: <64611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64611
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to have gnome3 and pantheon desktop managers in the same NixOS system, so that the user can choose the desired one at login time. So I have on `configuration.nix`:

``` nix
  services.xserver.desktopManager.pantheon.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
```

But `nixos-rebuild` gives the following error:
```
error: The unique option `networking.networkmanager.basePackages.modemmanager' is defined multiple times, in:
 - /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/pantheon.nix
 - /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/gnome3.nix.
(use '--show-trace' to show detailed location information)
```

cc @worldofpeace

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.16, NixOS, 19.09pre184855.beff2f8d75e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre184855.beff2f8d75e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64611
