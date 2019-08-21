From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Wed, 21 Aug 2019 09:03:44 +0000
Message-ID: <47764.c523367723@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-523367723
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried... It looks like it uses the US layout ...

This is what i have in configuration.nix:
```
  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "esrodk";
  services.xserver.xkbModel = "esrodk";
  services.xserver.extraLayouts.esrodk = {
    description = "Spanish layout with romanian and danish diacritics";
    languages = ["spa"];
    symbolsFile = /etc/nixos/esrodk;
  };

  # Select internationalisation properties.
  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleUseXkbConfig = true;
    defaultLocale = "ro_RO.UTF-8";
    supportedLocales = [ "en_US.UTF-8/UTF-8" "ro_RO.UTF-8/UTF-8" "da_DK.UTF-8/UTF-8" "es_ES.UTF-8/UTF-8" ];
  };
```

After rebooting GDM uses US layout, same as the rest of Gnome, while TTY uses "esrodk".

Some more info:
Output of `setxkbmap -print -verbose 10`
```
Setting verbose level to 10
locale is C
Trying to load rules file ./rules/evdev...
Trying to load rules file /nix/store/lx0czczcaribbiiy6frsrv4g70vb6ic7-setxkbmap-1.3.1/share/X11/xkb/rules/evdev...
Success.
Applied rules from evdev:
rules:      evdev
model:      esrodk
layout:     us,us
variant:    ,
options:    terminate:ctrl_alt_bksp
Trying to build keymap using the following components:
keycodes:   evdev+aliases(qwerty)
types:      complete
compat:     complete
symbols:    pc+us+us:2+inet(evdev)+terminate(ctrl_alt_bksp)
geometry:   pc(pc104)
xkb_keymap {
	xkb_keycodes  { include "evdev+aliases(qwerty)"	};
	xkb_types     { include "complete"	};
	xkb_compat    { include "complete"	};
	xkb_symbols   { include "pc+us+us:2+inet(evdev)+terminate(ctrl_alt_bksp)"	};
	xkb_geometry  { include "pc(pc104)"	};
};
```

Output of localectl:
```
   System Locale: LANG=ro_RO.UTF-8
       VC Keymap: /nix/store/phd5cpzk3rrbn6px97pj89nn46i4yign-xkb-console-keymap
      X11 Layout: esrodk
       X11 Model: esrodk
     X11 Options: terminate:ctrl_alt_bksp
```

Next thing I'll try is to remove `"en_US.UTF-8/UTF-8"`  from `i18n.supportedLocales`
Update: Removing  `"en_US.UTF-8/UTF-8"` did not made any difference to the situation.
