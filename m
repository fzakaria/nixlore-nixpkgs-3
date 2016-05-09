From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Mon, 09 May 2016 11:32:43 +0000
Message-ID: <15096.c217840884@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-217840884
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit "meh" about this PR, which introduces a fair bit of incompatibility for little gain (i.e. saving one line in configuration.nix). And arguably the choice of whether to enable the X server and which desktop managers to enable _should_ be independent options.

Another problem is that enums are not modular. For example, how can I extend the enumeration in `nixos/modules/services/x11/window-managers/default.nix` from an external module to add a new desktop manager?

An alternative is to have the desktop managers enable X11 and preferred display managers by default, e.g. KDE could do:

```
  config = mkIf config.services.xserver.desktopManager.kde4.enable {
    services.xserver.enable = mkDefault true;
    services.xserver.displayManager.kdm.enable = mkDefault true;
  };
```
