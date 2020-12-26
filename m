From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Sat, 26 Dec 2020 09:27:55 +0000
Message-ID: <55678.c751338355@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-751338355
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ config, lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "steam"
    "steam-original"
    "steam-runtime"
  ];

  programs.steam.enable = true;
  hardware.steam-hardware.enable = true;
}
```
(this is less code and easier to understand for me)
```
[davidak@gaming:~]$ nix-instantiate ~/code/nixpkgs/ -I nixos-config=/tmp/steam-davidak.nix
error: Please be informed that this pseudo-package is not the only part of
Nixpkgs that fails to evaluate. You should not evaluate entire Nixpkgs
without some special measures to handle failing packages, like those taken
by Hydra.
```
```
[davidak@gaming:~]$ nix-instantiate '<nixos-unstable>' -I nixos-config=/tmp/steam-davidak.nix
error: Please be informed that this pseudo-package is not the only part of
Nixpkgs that fails to evaluate. You should not evaluate entire Nixpkgs
without some special measures to handle failing packages, like those taken
by Hydra.
```
I always get this error. `~/code/nixpkgs/` is on master.
