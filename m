From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem setting typelibs
Date: Thu, 04 May 2017 06:35:03 +0000
Message-ID: <25493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25493
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to package the application onboard, and I had opened a pull  request #24986  that I think I should have opened as an issue first.

I tried getting help on IRC but it didn't really go anywhere so I was hoping I could get some help here.

I'm having trouble setting  typelibs.

> It looks like some typelibs are missing.
> > [marmuta (marmuta) said 16 hours ago:](https://answers.launchpad.net/onboard/+question/625302)
> > Great, getting closer.
> > Is Gtk-3.0.typelib installed? On Ubuntu this is a separate package gir1.2-gtk-3.0 that contains
> > /usr/lib/x86_64-linux-gnu/girepository-1.0/Gdk-3.0.typelib
> > /usr/lib/x86_64-linux-gnu/girepository-1.0/GdkX11-3.0.typelib
> > /usr/lib/x86_64-linux-gnu/girepository-1.0/Gtk-3.0.typelib
> >
> > Onboard uses all of these and a couple other typelibs:
> > grep gir debian/control
> > Depends: gir1.2-gdkpixbuf-2.0,
> >          gir1.2-glib-2.0,
> >          gir1.2-gtk-3.0,
> >          gir1.2-pango-1.0 (>= 1.29.3),
> > Recommends: gir1.2-appindicator3-0.1,
> >             gir1.2-atspi-2.0,
> >
> > appindicator3 is for the status icon - optional if the desktop environment is fine with the old GtkStatusIcon. I believe KDE Plasma needs it.
> > Atspi is for auto-show, word suggestions and others, but not strictly required for a plain keyboard.
>
> I have found the typelibs in `<nix store>/lib/girepository-1.0`
> I can't seem to find a package that provides this but I [have seen](https://github.com/peti/nixpkgs/blob/61977a38216021edd814e34ca1da6874afb59622/pkgs/applications/misc/redshift/default.nix) other people set a variable `$GI_TYPELIB_PATH` with wrapProgram. Is this the proper way to set the typelibs?

I tried wrapping the package but it didn't help.
```
wrapProgram "$out/usr/bin/nylas-mail" \
     --prefix PYTHONPATH : "$PYTHONPATH" \
     --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
```
Is there a better way to set the typelibs?

# Technical details

System: (NixOS: 17.03.1019.dc7dc77cde (Gorilla))
Nix version: (nix-env (Nix) 1.11.8)
Nixpkgs version: ("17.03.1019.dc7dc77cde")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25493
