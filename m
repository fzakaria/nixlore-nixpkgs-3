From: "adamscott" <adamscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Sun, 18 Jun 2017 01:15:55 +0000
Message-ID: <14318.c309250231@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-309250231
X-GitHub-Login: adamscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *kinda* found a way to fix this.

From what I read, it seems that gdm honors systemd-localed (`localectl`) for the keyboard layout. 

My *hacky* module, once imported and enabled from a configuration file, creates `/etc/X11/xorg.conf.d/00-keyboard.conf` based on the `services.xserver.layout` and `services.xserver.xkb{Model, Layout, Options}` params. `00-keyboard.conf` is the file in which `localectl` creates and reads the keyboards settings.

```nix
{ config, lib, pkgs, ... }:

with lib;
let
  cfg = config.services.xserver;
  fcfg = cfg.localectlFix;
in {
  options.services.xserver.localectlFix = 
    { enable = mkEnableOption "Enables localectl fix.";
    };

  config = mkIf fcfg.enable {
    environment.etc = mkAssert cfg.enable ''
      X11 must be enabled for the fix to work.
    '' { "X11/xorg.conf.d/00-keyboard.conf".text = ''
          Section "InputClass"
            Identifier "Keyboard catchall"
            MatchIsKeyboard "on"
            Option "XkbRules" "base"
            Option "XkbModel" "${cfg.xkbModel}"
            Option "XkbLayout" "${cfg.layout}"
            Option "XkbOptions" "${cfg.xkbOptions}"
            Option "XkbVariant" "${cfg.xkbVariant}"
          EndSection
        '';
       };
  };
}
```

That seems to do the trick. The layout has changed (for me) in gdm and in `localectl`.

```shell
~ ❯❯❯ localectl
   System Locale: LANG=fr_CA.UTF-8
       VC Keymap: cf
      X11 Layout: ca
       X11 Model: pc104
     X11 Options: terminate:ctrl_alt_bksp
```

One way to fix this issue would be to implement this in [`nixos/modules/services/x11/display-managers/gdm.nix`](https://github.com/NixOS/nixpkgs/blob/a1ae627/nixos/modules/services/x11/display-managers/gdm.nix). Unfortunately, I did not find yet another (and more graceful) way to change this without relaying on a file created in `/etc/X11/xorg.conf.d/`.
