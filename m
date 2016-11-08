From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser: startup failure when running under KDM
Date: Tue, 08 Nov 2016 01:59:46 +0000
Message-ID: <20157.c259023282@nixpkgs.nixlore.dev>
In-Reply-To: <20157@nixpkgs.nixlore.dev>
References: <20157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20157#issuecomment-259023282
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So .. when running sessions with lightdm, sddb, slim and gdm, tor-browser works. I can reproduce the failure in a vm with this profile:

``` nix
{ config, pkgs, ... }:
{
  users.extraUsers.root.password = "123";
  users.extraUsers.vm.password = "123";
  users.extraUsers.vm.isNormalUser = true;
  users.mutableUsers = false;
  networking.hostName = "vm";
  environment.systemPackages = with pkgs; [
    torbrowser
  ];

  services.xserver = {
    enable = true;
    layout = "us";
    xkbOptions = "eurosign:e";
    displayManager.kdm.enable = true;
    desktopManager.xterm.enable = true;
  };
}
```
