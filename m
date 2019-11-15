From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add introspection files to the libpulseaudio package
Date: Fri, 15 Nov 2019 16:17:56 +0000
Message-ID: <73463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73463
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I am trying to port the budgie desktop form the abandoned PR https://github.com/NixOS/nixpkgs/pull/12150. 

A `nix-build` of my port results in the error:

```
error: Package `libpulse-mainloop-glib' not found in specified Vala API directories or GObject-Introspection GIR directories
error: Package `libpulse' not found in specified Vala API directories or GObject-Introspection GIR directories
```

@jtojnar mentioned this may be due to missing introspection files in the libpulseaudio package.

The relevant part of the derivation is:
```
{ stdenv, meson, ninja, fetchurl, makeWrapper, pkgconfig, libuuid, clutter,
  glib, gobjectIntrospection, gnome3, libpulseaudio, alsaLib, libwnck3, vala,
  intltool, libxml2, gettext, librsvg, gdk_pixbuf, polkit, gtk-doc, upower, sassc, ibus, libnotify, accountsservice }:

stdenv.mkDerivation rec {
  pname = "budgie-desktop";
  version = "10.5.1";

  src = fetchurl {
    url = "https://github.com/solus-project/budgie-desktop/releases/download/v10.5.1/${pname}-${version}.tar.xz";
    sha256 = "0rg5ma2rrc85n9ls0zljbncw15m2mfvaw494hcm754q09rvfqdfh";
  };

  buildInputs = [ meson ninja makeWrapper pkgconfig clutter libuuid glib
                  gtk-doc upower sassc ibus libnotify
                  gobjectIntrospection gnome3.gtk gnome3.defaultIconTheme gnome3.gnome-settings-daemon
                  gnome3.libpeas gnome3.mutter gnome3.gnome_desktop
                  gnome3.gnome-menus gnome3.gnome_session gnome3.gnome-bluetooth librsvg gdk_pixbuf
                  libpulseaudio libwnck3 vala intltool libxml2
                  gettext polkit accountsservice alsaLib];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73463
