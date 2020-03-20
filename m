From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CPU hogged by "gvfsd-trash" when using MATE desktop manager
Date: Fri, 20 Mar 2020 19:51:42 +0000
Message-ID: <83023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83023
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm using mate desktop manager with LightDM display manager.

When I login to `mate`, CPU is hogged by `gvfsd-trash` and I'm unable to open `caja` from anywhere.

On `htop` I can see that `caja` processes pop up and get removed simultaneously with PID number rising quickly until `gvfsd-trash` clogs one of my CPU core to 100%. From this, I assumed that `caja` is being generated very rapidly and also killed rapidly at the same time by `gvfsd-trash`.

One way to stop this is executing `caja` before `gvfsd-trash` gets over 10% of CPU. When `gvfsd-trash` gets over 10% usage of CPU, it's usage grows exponentially and explodes to 100% very quickly. When `gvfsd-trash` uses 100% of CPU and try `caja` on terminal, error message appears.

```
$ caja
Could not register the application: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.gtk.Actions” on object at path /org/mate/Caja
```
And you have to kill `gvfsd-trash` and try `caja --gtk-debug=y` to calm down `gvfsd-trash`.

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
module: services/x11/desktop-managers/mate.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83023
