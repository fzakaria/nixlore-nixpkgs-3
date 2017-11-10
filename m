From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fonts.fontconfig.localConf ignored unless fonts.fontconfig.penultimate is disabled
Date: Fri, 10 Nov 2017 19:53:44 +0000
Message-ID: <31500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31500
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to add a custom snippet of fontconfig settings to my system, and `fonts.fontconfig.penultimate.enable` is `true` (which is the default).  It looks like I should be able to put my custom settings in `fonts.fontconfig.localConf`, but it appears that [nixos/modules/config/fonts/fontconfig.nix](https://github.com/NixOS/nixpkgs/blob/3ab45f4b369c9c741b55ddedeaac4c797dc61c04/nixos/modules/config/fonts/fontconfig.nix#L452) totally ignores that config field unless `penultimate.enable` is `false`

### Steps to reproduce
```nix
{ config, pkgs, ... }:

{
  fonts.fontconfig.localConf = ''
    <fontconfig>
      ...custom local fontconfig stuff goes here...
    </fontconfig>
  '';
  fonts.fontconfig.penultimate.enable = true;
}
```
Build a system including the above config.  Look in /etc/fonts: `/etc/fonts/conf.d/51-local.conf` and `/etc/fonts/2.11/conf.d/51-local.conf` both refer to `local.conf` (with `ignore_missing="yes"`), but none of `/etc/fonts/local.conf`, `/etc/fonts/conf.d/local.conf`, `/etc/fonts/2.11/local.conf` exist.

## Technical details

* System: 18.03.git.9919a33 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03.git.9919a33a1fdM
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31500
