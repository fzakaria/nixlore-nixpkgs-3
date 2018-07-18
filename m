From: "mtetreault" <mtetreault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xfce with I3 doesn't display properly
Date: Wed, 18 Jul 2018 02:44:25 +0000
Message-ID: <43714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43714
X-GitHub-Login: mtetreault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I configure xfce with `noDesktop = false`. I have I3+xfce that display and I also have another xfce window on top of that.

However, if I set `noDesktop = true`. I only have I3 displayed.

To be quite honest, I have not clue on where to start to debug this.

### Steps to reproduce
```
  services.xserver = {
    enable = true;
    autorun = true;
 
    windowManager = {
      default = "i3";
      i3.enable = true;
    };

    desktopManager = {
      default = "xfce";
      xfce = {
        enable = true;
        enableXfwm = false;
        noDesktop = true;
      };
    };

    displayManager = {
      lightdm.enable = true;
      sessionCommands = ''
        ${pkgs.networkmanagerapplet}/bin/nm-applet &
        '';
    };
  };
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.55, NixOS, 18.03.132865.411cc559c05 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43714
