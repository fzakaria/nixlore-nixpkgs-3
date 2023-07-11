From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing VirtualBox from unstable
Date: Tue, 11 Jul 2023 11:10:07 +0000
Message-ID: <35440.c1630628370@nixpkgs.nixlore.dev>
In-Reply-To: <35440@nixpkgs.nixlore.dev>
References: <35440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35440#issuecomment-1630628370
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I'm not sure if what I'm doing is even correct, since I think that the kernel modules don't come from nixos2205 in my case, but still from the current nixos channel (which probably is a good thing in my case?).

Also, I changed my configuration.nix to the following and don't know if there is any downside to that:
```
{ config, pkgs, lib, ... }:
let
  nixos2205 = import <nixos-22.05> {
    config.allowUnfree = true;
  };
in {
  
  nixpkgs.config = {
    allowUnfree = true;
    packageOverrides = pkgs: {
      virtualbox = nixos2205.virtualbox;
      virtualboxExtpack = nixos2205.virtualboxExtpack;
    };
  };

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;

  ...
}
```
