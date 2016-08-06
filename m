From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` switches out of graphical mode
Date: Sat, 06 Aug 2016 16:31:20 +0000
Message-ID: <17560.c238032109@nixpkgs.nixlore.dev>
In-Reply-To: <17560@nixpkgs.nixlore.dev>
References: <17560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17560#issuecomment-238032109
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've only managed to reproduce this by reducing my configuration.nix to just

``` nix
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot = {
    loader.grub = {
      enable = true;
      version = 2;
      device = "/dev/sda";
    };
    tmpOnTmpfs = true;
  };

}
```

and then running `sudo nixos-rebuild test`. It seems to only occur after large changes, for some definition of “large” which includes replacing the configuration.nix file and updating nixpkgs.
