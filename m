From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Setting_`nixos.config.networking.enable`:_attribute_=E2=80=98ne?= =?utf-8?q?tworking=E2=80=99_missing?=
Date: Sat, 03 Sep 2016 19:12:45 +0000
Message-ID: <18271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18271
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description / reproduce steps

I have
``` nix
let
  nixos = (import <nixos> {});
  wlanPkgs = pkgs:
    if nixos.config.networking.wireless.enable then
      [
        # some pkgs
      ]
    else [];
in
pkgs: [
    # some pkgs
] ++ (wlanPkgs pkgs)
```
in my `configuration.nix` setup. Today, after a channel update to current nixos-unstable, I get this error:
```
sudo nixos-rebuild -Q switch
building Nix...
building the system configuration...
error: attribute ‘networking’ missing, at /nix/store/njjlcj5knbsbsldy1n3khfskib1cldld-nixos/pkgs/networkingPackages.nix:4:8
(use ‘--show-trace’ to show detailed location information)
```
## Technical details
- System: 16.09pre90254.6b20d5b (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: "16.09pre90254.6b20d5b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18271
