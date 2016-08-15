From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Mon, 15 Aug 2016 00:06:34 +0000
Message-ID: <15096.c239707873@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-239707873
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp 

> Thus, I absolutely wanted to avoid having an enumeration of names, as having such enumeration is likely a hint that imply that one is not able to extend NixOS with a new displayManager, windowManager, or desktopManager.
> The way the list of window managers is made in the current set of patches ( https://github.com/ericsagnes/nixpkgs/blob/3d6c83aab2c11f5c2877b517b2a528e865d37c93/nixos/modules/services/x11/window-managers/default.nix#L43 ) is a limitation to the modularity.

It totally make sense, but the current module system have also some un-modular parts.
- `services.xserver.displayManager.slim.enable = false;` [in](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/gdm.nix#L83) [every](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/kdm.nix#L134) [display](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/lightdm.nix#L190) [manager](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sddm.nix#L203)
- default desktopManager that depends on the order of [imports](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sddm.nix#L203)
- possibility to set multiple contradictory enable options to true at the same time. 

But yes, the approach of this PR is not the right one.

I wonder if something like _extended option types_ could be implemented in the module system for such cases.

For example, some pseudo-code in the window manager module:

```
services.xserver.windowManager.enabled = mkOption {
  type = with types; listOf WM;
  default = [];
  description = "Enabled window manager";
}

...

types.WM = mkExtendableType {
  baseType = with types; sum;
  values   = [ ];
}
```

And in other module we extend the type, eg awesome module definition:

```
types.WM.values = [ "awesome" ];
```

And the values get merged according to the `baseType` definition and become the type of `services.xserver.windowManager.enabled` (a sum of all the wm names).

This way we could have modularity without dozens of possibly conflicting `enable` options.

Do you think this could be added to the current module system?
