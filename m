From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Wed, 26 Apr 2017 02:33:11 +0000
Message-ID: <24986.c297220287@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-297220287
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like some typelibs are missing.
> [marmuta (marmuta) said 16 hours ago:](https://answers.launchpad.net/onboard/+question/625302)
> Great, getting closer.
> Is Gtk-3.0.typelib installed? On Ubuntu this is a separate package gir1.2-gtk-3.0 that contains
> /usr/lib/x86_64-linux-gnu/girepository-1.0/Gdk-3.0.typelib
> /usr/lib/x86_64-linux-gnu/girepository-1.0/GdkX11-3.0.typelib
> /usr/lib/x86_64-linux-gnu/girepository-1.0/Gtk-3.0.typelib
>
> Onboard uses all of these and a couple other typelibs:
> grep gir debian/control
> Depends: gir1.2-gdkpixbuf-2.0,
>          gir1.2-glib-2.0,
>          gir1.2-gtk-3.0,
>          gir1.2-pango-1.0 (>= 1.29.3),
> Recommends: gir1.2-appindicator3-0.1,
>             gir1.2-atspi-2.0,
>
> appindicator3 is for the status icon - optional if the desktop environment is fine with the old GtkStatusIcon. I believe KDE Plasma needs it.
> Atspi is for auto-show, word suggestions and others, but not strictly required for a plain keyboard.

I have found the typelibs in `<nix store>/lib/girepository-1.0`
I can't seem to find a package that provides this but I [have seen](https://github.com/peti/nixpkgs/blob/61977a38216021edd814e34ca1da6874afb59622/pkgs/applications/misc/redshift/default.nix) other people set a variable `$GI_TYPELIB_PATH` with wrapProgram. Is this the proper way to set the typelibs?
