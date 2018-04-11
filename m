From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xterm and konsole not working (possibly related to neo2 keyboard layout)
Date: Wed, 11 Apr 2018 16:57:06 +0000
Message-ID: <38785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38785
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

* In `xterm`: Several keys don't work, e.g. `Shift + W`. Some keys yield unexpected results, for example `Shift + Q` enlarges the font.
* In `konsole`: Arrow keys don't work.

`xev` correctly recognises the above mentioned keys, and in all other programs I've tested so far (e.g. `gnome-terminal`, everything works fine.

### Steps to reproduce

1. Make a config similar to the one below
2. Launch `xterm` and enter `Shift + W` or `Shift + Q`
3. Launch `konsole` and press arrow keys.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.15, NixOS, 18.03pre131740.09bca91e3b5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - channels(turion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`


### Probably relevant parts of my `configuration.nix`:

```
{ config, pkgs, ... }:

{
  # A lot of stuff

  # Select internationalisation properties.
  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleKeyMap = "neo";
    defaultLocale = "de_DE.UTF-8";
  };

  # Set your time zone.
  time.timeZone = "Europe/Vienna";

  programs.bash.enableCompletion = true;

  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = with pkgs; [
    # Many packages...
    konsole
    # Many more packages...
    xorg.xev
  ];


  # services...

  services.xserver = {
  # Enable the X11 windowing system.
    enable = true;
    layout = "de";
    xkbVariant = "neo";
  # services.xserver.xkbOptions = "eurosign:e";

    windowManager = {
      xmonad = {
        enable = true;
        enableContribAndExtras = true;
      };
      default = "xmonad";
    };
    synaptics = {
      enable = true;
      accelFactor = "0.01";
      maxSpeed = "3.0";
    };
  };


}

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38785
