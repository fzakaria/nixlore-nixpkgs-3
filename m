From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma5 forces "breeze" theme for SDDM
Date: Thu, 18 Jan 2018 22:17:29 +0000
Message-ID: <34027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34027
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using Plasma5 as desktop manager, it is impossible to set a theme for SDDM via services.xserver.displayManager.sddm.theme because "breeze" is hard-coded in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/plasma5.nix on line 194-196

I am not sure, if there is a technical reason why "breeze" is hard-coded there, but if there isn't, it shouldn't be.


### Steps to reproduce
Set
`  services.xserver.desktopManager.plasma5.enable = true;
`
and 
`services.xserver.displayManager.sddm.theme = "maledives";` or any other pre-installed SDDM theme

`nixos-rebuild`

`error: The unique option services.xserver.displayManager.sddm.theme is defined multiple times, in /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/x11/desktop-managers/plasma5.nix and /etc/nixos/configuration.nix.
`

### Technical details

The option is hard-coded on 17.09 aswell as on master, so I guess this does not matter.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34027
