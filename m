From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Mon, 09 May 2016 12:53:24 +0000
Message-ID: <15096.c217855899@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-217855899
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, I totally agree with the large incompatibilities and risks this PR brings, and at the moment I personally see it more as an experiment which the main point is to look for ways to be more user friendly.

Regarding the little gain,  it depends on the standing point I guess, for a normal xmonad setup the following is currently needed:

```
services.xserver.enable = true;
services.xserver.windowManager.xmonad.enable = true;

services.xserver.windowManager.default = "xmonad";
# or
services.xserver.windowManager.xterm.enable = false;
```

The `default = "monad";` or `xterm.enable = false;` requirement is in my humble opinion not user very friendly, and might require some search to find.

That is because the way `windowManager.default` and `desktopManager.default` logic is managed when none is set is quite arbitrary as it depends of the order of the imports in the module file.

> Another problem is that enums are not modular. For example, how can I extend the enumeration in nixos/modules/services/x11/window-managers/default.nix from an external module to add a new desktop manager?

I think that at the moment this is not possible, but in the current implementation we also have non modular things like setting `services.xserver.displayManager.slim.enable = false;` in every display manager module that is not slim.
And to be fair, adding a new desktop manager also requires to modify `nixos/modules/services/x11/desktop-managers/default.nix` to put the import in the "right" position for the `default` option to work nicely.

> An alternative is to have the desktop managers enable X11 and preferred display managers by default, e.g. KDE could do:

Please correct me if wrong, but I think that this alternative will not work well if, for example, the user enable gnome and kde4 and each enable a different display manager as there can be only one display manager enabled. 
Unless of course, the user explicitly set the display managers he doesn't want to use to `false`, but then again he has to find which display managers are set by the desktop managers he enabled.

Anyway, I agree these are fair concerns that we should think when the PR is more mature to decide whether it is a real improvement and worth merging or not.

By the way, do you have any preference on the option name mentioned in my previous comment?
