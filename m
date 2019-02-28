From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Thu, 28 Feb 2019 22:48:57 +0000
Message-ID: <47764.c468470572@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-468470572
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I tried this PR out myself, with the following config:
```nix
{
  services.xserver = {
    exportConfiguration = true;
    extraLayouts.cdvp = {
      description = "Custom Programmer Dvorak";
      languages = [ "eng" ];
      layoutFile = builtins.toFile "layout.xkb" ''
        xkb_keymap {
	      xkb_keycodes  { include "evdev+aliases(qwerty)"  };
	      xkb_types     { include "complete"	};
	      xkb_compat    { include "complete"	};
	      xkb_symbols   {
		    include "pc+us(dvp)+inet(evdev)+capslock(backspace)"
		    key <LSGT> { [ Control_L ] };
		    key <RWIN> { [ Break ] };
		    modifier_map Control { <LSGT> };
	      };
	      xkb_geometry  { include "pc(pc105)"	};
       };
     '';
   };
 };
```
But no luck, after a bunch of compilations (and even restarting my display manager), it's as if nothing changed, there's no `cdvp` file in `/etc/X11/xkb/symbols`, as I'd have expected it (`exportConfiguration` should make that work), and `setxkbsymbols cdvp` says `Error loading new keyboard description` (which it says for all layouts that aren't known).

What am I missing here?
