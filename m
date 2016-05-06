From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Fri, 06 May 2016 15:59:37 +0000
Message-ID: <15096.c217483861@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-217483861
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR with a rough implementation, it still need some polishing and test but the few display/desktop/window manager related tests in `release.nix` I tested passed.

There might need assertions to make the system work nicely for edge cases like when incompatible window managers and desktop managers are enabled together.

This remove a fair amount of options and might break some configurations so it should be tested with `nixos-rebuild build-vm` and a custom `nixos-config` to avoid trouble.

So, the detail:
- there is no need to set `services.xserver.enable = true;` anymore, it will be set automatically if a wm or dm is enabled.
- `services.xserver.desktopManager.enable` is a list of enums, the first item in the list is the default desktop manager
- `services.xserver.windowManager.enable` is a list of enums, the first item in the list is the default window manager
- the `auto` display manager is disabled, just use `slim.autoLogin` and `slim.defaultUser` instead.
- the display manager is set depending the used desktop/window manager (just `kdm` or `lightdm` at the moment), but it can also be set manually with `services.xserver.displayManager.enable`.
- all the `services.xserver.[window|desktop]Manager.*.enable`options are gone in favor of `services.xserver.[window|desktop]Manager.enable`.

So for example to use xfce and kde and use xfce as the default session:

```
services.xserver.desktopManager.enable = [ "xfce" "kde4" ];
```

To use i3 only:

```
services.xserver.windowManager.enable = [ "i3" ];
```

To use xmonad and slim:

```
services.xserver.windowManager.enable = [ "xmonad" ];
services.xserver.displayManager.enable = "slim";
```
