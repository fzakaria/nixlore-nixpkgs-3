From: "sbosnick" <sbosnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configure Global Cursor Theme - Breeze, Paper, etc...
Date: Sat, 25 Sep 2021 18:24:19 +0000
Message-ID: <22652.c927163685@nixpkgs.nixlore.dev>
In-Reply-To: <22652@nixpkgs.nixlore.dev>
References: <22652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22652#issuecomment-927163685
X-GitHub-Login: sbosnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The concern that I have with `xsettingsd` is that it is `X11` specific and will not work for Wayland (which is what I use). The solution that I propose is the one described in the ArchWiki [Cursor themes](https://wiki.archlinux.org/title/Cursor_themes) pages under [XDG specification](https://wiki.archlinux.org/title/Cursor_themes#XDG_specification). In broad stokes this consists of creating an `index.theme` file with specific content in one a few specific locations.

The `index.theme` file should contain an `Inherits` key whose value is the directory name of the cursor theme that should be the default. The file should be created in a directory named `default` that is in found in the search order for cursor themes (the ArchWiki page gives two specific directories that are generally found in that search order).

Calling this approach an "XDG specification" is not exactly accurate. I was unable to find an [XDG specification](https://www.freedesktop.org/wiki/Specifications/) that specifically references this approach, though the approach does draw on elements of the [Icon Theme Specification](https://specifications.freedesktop.org/icon-theme-spec/latest/) (specifically the format of the `index.theme` file and, to some extent, the search order).

There is, though, some cross-distribution support for this approach. In addition to the description on the ArchWiki, this appears to be supported by default in Debian distributions (through the `update-alternatives` system). I don't have a good way to check if any of the Red Hat derived distributions support this approach.

I have prepared a module for my local use which implements this strategy (and which does solve the problems I was having). This module relies on the `config/xdg/icons.nix` module setting `XCURSOR_PATH`.

```nix
# Module to set a default cursor theme

{ config, pkgs, lib, ... }:

with lib;
let
  cfg = config.environment.defaultCursor;

  indexThemeText = theme: generators.toINI {} {"icon theme" = { Inherits = "${theme}"; }; };

  mkDefaultCursorFile = theme: pkgs.writeTextDir
    "share/icons/default/index.theme"
    "${indexThemeText theme}";

  defaultCursorPkg = mkDefaultCursorFile cfg.theme;
in
{
  options = {
    environment.defaultCursor = {
      enable = mkOption {
        type = types.bool;
        default = false;
        description = ''
          Whether to set a default cursor theme for graphical environments.
        '';
      };

      theme = mkOption {
        type = types.str;
        default = "";
        example = "Adwaita";
        description = "The name of the defualt cursor theme.";
      };
    };
  };

  config = mkIf cfg.enable {
    environment.systemPackages = [
      defaultCursorPkg
    ];
  };
}
```

It may be possible to use some variation of this module to add this capability to NixOS generally.
