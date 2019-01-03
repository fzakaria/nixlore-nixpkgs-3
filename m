From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam-run/steam-run-native can't be overriden
Date: Thu, 03 Jan 2019 02:18:57 +0000
Message-ID: <53259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53259
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixpkgs.steam` can easily be override as in the below example, making it easier to add additional packages:

```nix
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (steam.override ({
      withPrimus = true;
      extraPkgs = pkgs: with pkgs; [
        bumblebee
        glxinfo
      ];
    }))
  ];
}
```
However `steam-run` and `steam-run-native` (the chroot that simulates a FHS environment) does not support `override` parameter. It used to support when `steam-run` was part of `steam` package, however since the separation it does not work anymore.

Since one of the objectives of the split between `steam` and `steam-run` was to allow people that want to run non-patched binaries in NixOS without installing the whole `steam` package, it would be interesting to support `override` in  `steam-run` too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53259
