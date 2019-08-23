From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: loginctl lock-session isn't working as services.xserver.xautolock.locker
Date: Fri, 23 Aug 2019 14:13:15 +0000
Message-ID: <67350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67350
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to setup ```xautolock``` with ```slimlock``` as locker. Using ```slimlock``` directly as ```services.xserver.xautolock.locker``` does not preserve ```SLIM_CFGFILE``` and ```SLIM_THEMESDIR``` environment variables so ```slimlock``` uses default slim theme.
There is workaround to start ```slimlock``` via ```xss-lock``` triggered by ```loginctl lock-session``` but here is what i get:
```
Aug 23 16:26:08 localhost xautolock[27959]: Failed to issue method call: Caller does not belong to any known session
```

Seems that ```loginctl lock-session``` wants ```$XDG_SESSION_ID``` (https://github.com/systemd/systemd/issues/6032) but ```xautolock``` process does not have it.

Adding ```$XDG_SESSION_ID``` here may be a fix for this.
https://github.com/NixOS/nixpkgs/blob/c6a082b8a72d505a3bbff45f095cff9edc50e1b7/nixos/modules/services/x11/display-managers/default.nix#L79

Here is what home-manager does: https://github.com/rycee/home-manager/blob/eb1b86a5ec7baf1a1ce2c277d568a8751c24a7ee/modules/xsession.nix#L80

Maybe adding some kind of ```importedVariables``` option is even better.

My xserver config:
```nix
{ config, pkgs, ... }:

{
  services.xserver = {
    enable = true;
    autorun = true;

    displayManager = {
      slim = {
        enable = true;
        theme = pkgs.fetchurl {
          url = "https://maxwell.ydns.eu/git/rnhmjoj/nix-slim/archive/0.3.0.tar.gz";
          sha256 = "1m0l1bmagxq4i8db51ldgxwpyhrqh9fnm4szqcz871r8q3fqgl3k";
        };
      };
    };

    xautolock = {
      enable = true;
      locker = ''${pkgs.systemd}/bin/loginctl lock-session ''${XDG_SESSION_ID}'';
      time = 1;
    };

    windowManager.dwm.enable = true;

    desktopManager = {
      default = "none";
      xterm.enable = false;
    };
  };
  environment.systemPackages = with pkgs; [
    xss-lock
  ];
}
```

**To Reproduce**
Steps to reproduce the behavior:
1. Use config from above
1. Login to your account
1. Start xss-lock: ```xss-lock -- slimlock &```
1. Run ```loginctl lock-session``` to make sure xss-lock is working
1. Login to your account again
1. Wait one minute and check logs: ```journalctl  --user -u xautolock```

**Expected behavior**
slimlock starts with correct theme

**Metadata**
```
% nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.9, NixOS, 19.09pre190139.54c76638733 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre190139.54c76638733, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- services.xserver.xautolock.locker
# a list of nixos modules affected by the problem
module:
- services.xserver.displayManager
- services.xserver.xautolock
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67350
