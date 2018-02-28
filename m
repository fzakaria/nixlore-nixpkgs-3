From: "ljani" <ljani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyper-V triggered shutdown does not work
Date: Wed, 28 Feb 2018 20:46:28 +0000
Message-ID: <35902.c369377001@nixpkgs.nixlore.dev>
In-Reply-To: <35902@nixpkgs.nixlore.dev>
References: <35902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35902#issuecomment-369377001
X-GitHub-Login: ljani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Hey, great, `Stop-VM` with 17.09 works! Here's my current config:
```
{ config, pkgs, options, ... }:

let
  unstable = import <nixos-unstable> {
    virtualisation.hypervGuest.enable = true;
  };
in {
  imports =
    [
      ./hardware-configuration.nix
    ];

# ...
}
```
So, this seems like a regression.

EDIT: also current system info:
```
[jani@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.84, NixOS, 17.09.3094.211309626af (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(jani): `""`
 - channels(root): `"nixos-17.09.3094.211309626af"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
