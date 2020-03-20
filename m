From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate desktop manager crashes with xmonad
Date: Fri, 20 Mar 2020 16:47:06 +0000
Message-ID: <82719.c601801109@nixpkgs.nixlore.dev>
In-Reply-To: <82719@nixpkgs.nixlore.dev>
References: <82719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82719#issuecomment-601801109
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm using mate desktop manager on LightDM display manager.

When I login to `mate`, CPU is hogged by `gvfsd-trash` and I'm unable to open `caja` from anywhere.

On `htop` I can see that `caja` processes pop up and get removed simultaneously with PID risning quickly until `gvfsd-trash` clogs one of my CPU core to 100%. From this, I assumed that `caja` is being generated very rapidly and also killed rapidly at the same time by `gvfsd-trash`.

Very strange thing is that with second code in **To Reproduce**,
you can normally use xmonad with mate. There must be something going on with mate-session or xsession.


**To Reproduce**
Steps to reproduce the behavior:
1. use this as `configuration.nix`
```
{ config, pkgs, ... }:
{  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  services = {
    xserver = { 
      enable = true; 
      layout = "us";
      xkbVariant = "dvorak";
      desktopManager. mate.enable = true;
    };  
  };

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.useDHCP = false;
  networking.interfaces.wlp1s0.useDHCP = true;
 
  networking.hostName = "test";
  networking.networkmanager.enable = true; 
  environment.systemPackages = with pkgs; 
    [
    vimHugeX
    firefox
    lvm2
    networkmanager
    htop
    flameshot
    ];

  system.stateVersion = "19.09";
}

```


**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.09pre217261.a2e06fc3423 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: 
```
