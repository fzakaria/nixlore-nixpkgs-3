From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE ignores choice of XMonad window manager on first attempt
Date: Sat, 03 Sep 2016 00:01:11 +0000
Message-ID: <18238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18238
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After a reboot, choosing “xfce + xmonad” from LightDM gives a plain xfce (+ xfwm) session. A workaround is to log out and (without doing anything else) log back in again.
### Steps to reproduce

Boot, choose “xfce + xmonad”, log in.

Relevant parts of configuration.nix:

``` nix
{
  # ...

  services = {
    xserver = {
      enable = true;
      exportConfiguration = true;

      # ...

      windowManager = {
        default = "xmonad";
        xmonad.enable = true;
        xmonad.extraPackages = haskellPackages: with haskellPackages; [
          xmonad-contrib
          xmonad-extras
          regex-posix
          taffybar
          turtle
          #xmonad-screenshot
        ];
      };
      desktopManager = {
        default = "xfce";
        xfce = {
          enable = true;
          thunarPlugins = with pkgs.xfce;
          [ thunar_volman thunar-archive-plugin tumbler ];
        };
      };
      displayManager = {
        lightdm.enable = true;
        sessionCommands = ''
          ${pkgs.networkmanagerapplet}/bin/nm-applet &
        '';
      };

      autorun = true;
    };
  };

  # ...
}
```
## Technical details
- System: 16.09.git.6b20d5b (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: 16.09.git.6b20d5b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18238
