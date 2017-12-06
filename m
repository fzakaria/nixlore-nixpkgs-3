From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: use it for some more packages
Date: Wed, 06 Dec 2017 08:00:00 +0000
Message-ID: <32210.c349563561@nixpkgs.nixlore.dev>
In-Reply-To: <32210@nixpkgs.nixlore.dev>
References: <32210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32210#issuecomment-349563561
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys, I'm confused >_>

@jtojnar
> I was more worried about wrapGAppsHook introducing unnecessary things into the libreoffice closure.

But you said before that programs using `wrapProgram --prefix XDG_DATA_DIRS $GSETTINGS_SCHEMAS_PATH`
> are most likely broken outside of GNOME (usually missing icon theme) anyway and should be changed to wrapGAppsHook.

I use LibreOffice but not that often and extensively to notice if something will become "subtly broken"

This is how everything behaves after https://github.com/NixOS/nixpkgs/pull/31891 under wayland compositors (except Gnome of course):
- program with or without GSETTINGS_SCHEMAS_PATH and without wrapGAppsHook that launched via menu doesn't inherit settings, though it inherits settings when launched from terminal
- program with wrapGAppsHook inherits settings when launched both ways

@7c6f434c 
> It looks like there is now dconf in the
closure, but I am not even sure if something is subtly broken without
it.

Where? Dconf is not required, but gsettings_desktop_schemas is required for one particular case: Gtk3 programs working under wayland compositors (except Gnome which prepares proper environment). Though Gnome guys switched from old settings formats to dconf settings far ago, they just not broke things for X11 backend, but haven't added similar legacy stuff to Wayland backend, so things appear to be broken only under Wayland. If you're interested see https://github.com/NixOS/nixpkgs/issues/31293
