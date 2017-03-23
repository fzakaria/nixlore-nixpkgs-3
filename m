From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite recursion when using allowUnfree
Date: Thu, 23 Mar 2017 21:06:59 +0000
Message-ID: <24251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24251
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using `config.nixkpgs.config.allowUnfree` to set `videservices.xserver.videoDrivers` produces this error: `infinite recursion encountered, at undefined position`

### Steps to reproduce
Use this minimal configuration file
```nix
{ config, lib, pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  boot.loader.grub.enable = true;

  nixpkgs.config.allowUnfree = true;

  services.xserver = {
      enable = true;
      videoDrivers = [ (if config.nixpkgs.config.allowUnfree then "nvidia" else "nouveau") ];
  };
}
```
and try to build it
```bash
> nixos-rebuild build -I nixos-config=test.nix
building Nix...
error: infinite recursion encountered, at undefined position
(use ‘--show-trace’ to show detailed location information)
building the system configuration...
error: infinite recursion encountered, at undefined position
(use ‘--show-trace’ to show detailed location information)
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  17.09.git.be5f725 (Hummingbird)
* Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.8
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "17.09pre104252.632e810"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24251
