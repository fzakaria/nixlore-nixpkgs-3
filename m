From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Wed, 21 Aug 2019 07:52:00 +0000
Message-ID: <47764.c523341275@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-523341275
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some developments...
1. I opened the above PR
2. I asked over at gnome about a related issue which seems to be a side-effect : https://gitlab.gnome.org/GNOME/libgnomekbd/issues/3
3. I noticed that I can use my new keyboard layout in gnome if I do `setxkbmap esrodk`, but this is kind of a hardcode because the interface does not show that the 'esrodk' layout is in use.
4. The output of `setxkbmap -print -verbose 10` is:
```
Setting verbose level to 10
locale is C
Trying to load rules file ./rules/evdev...
Trying to load rules file /nix/store/l246g9yz3y85qaiqh3y510qc0yq77j3v-setxkbmap-1.3.2/share/X11/xkb/rules/evdev...
Success.
Applied rules from evdev:
rules:      evdev
model:      es
layout:     es,dk,ro,us
variant:    ,,,
options:    terminate:ctrl_alt_bksp
Trying to build keymap using the following components:
keycodes:   evdev+aliases(qwerty)
types:      complete
compat:     complete
symbols:    pc+es+dk:2+ro:3+us:4+inet(evdev)+terminate(ctrl_alt_bksp)
geometry:   pc(pc104)
xkb_keymap {
	xkb_keycodes  { include "evdev+aliases(qwerty)"	};
	xkb_types     { include "complete"	};
	xkb_compat    { include "complete"	};
	xkb_symbols   { include "pc+es+dk:2+ro:3+us:4+inet(evdev)+terminate(ctrl_alt_bksp)"	};
	xkb_geometry  { include "pc(pc104)"	};
};
```
and after `setxkbmap esrodk`
```
Setting verbose level to 10
locale is C
Trying to load rules file ./rules/evdev...
Trying to load rules file /nix/store/l246g9yz3y85qaiqh3y510qc0yq77j3v-setxkbmap-1.3.2/share/X11/xkb/rules/evdev...
Success.
Applied rules from evdev:
rules:      evdev
model:      es
layout:     esrodk
options:    terminate:ctrl_alt_bksp
Trying to build keymap using the following components:
keycodes:   evdev+aliases(qwerty)
types:      complete
compat:     complete
symbols:    pc+esrodk+inet(evdev)+terminate(ctrl_alt_bksp)
geometry:   pc(pc104)
xkb_keymap {
	xkb_keycodes  { include "evdev+aliases(qwerty)"	};
	xkb_types     { include "complete"	};
	xkb_compat    { include "complete"	};
	xkb_symbols   { include "pc+esrodk+inet(evdev)+terminate(ctrl_alt_bksp)"};
	xkb_geometry  { include "pc(pc104)"	};
};
```
Note: the layout part of the 2 outputs.
I do not know if my findings are of any help... but I guess they are a step in the right direction
