From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Question] How to enable a service from a different channel
Date: Mon, 22 Feb 2021 23:34:05 +0000
Message-ID: <41212.c783754986@nixpkgs.nixlore.dev>
In-Reply-To: <41212@nixpkgs.nixlore.dev>
References: <41212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41212#issuecomment-783754986
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do i import a module from a GitHub PR (branch)? (not channel)

This does not work.

```
[root@gaming:~]# nixos-rebuild switch
error: cannot coerce a set to a string, at /root/nixos/profiles/gaming.nix:16:14
```

```
{ config, lib, pkgs, ... }:

let
  pr_114024 = import (builtins.fetchTarball {
    name = "nixos-pr_114024";
    url = "https://api.github.com/repos/LuigiPiucco/nixpkgs/tarball/pressure-vessel";
    sha256 = "1l2x6ybq2l1h5nmwx4q654wx32d40fdlfaiw18awx93hmmz98s02";
  }) {
        config.allowUnfree = true;
      };

in
{

  imports = "${pr_114024}/modules/programs/steam.nix";
  disabledModules = [ "programs/steam.nix" ];

  programs.steam.enable = true;
}
```
