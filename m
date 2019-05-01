From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error setting facl: Operation not permitted returned trying to USB redirect in GNOME Boxes
Date: Wed, 01 May 2019 12:15:26 +0000
Message-ID: <60594.c488268394@nixpkgs.nixlore.dev>
In-Reply-To: <60594@nixpkgs.nixlore.dev>
References: <60594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60594#issuecomment-488268394
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem sounds to be in `spice-gtk`.

There's this comment in the expression that sounds relevant
```
# If this package is built with polkit support (withPolkit=true),
# usb redirection reqires spice-client-glib-usb-acl-helper to run setuid root.
# The helper confirms via polkit that the user has an active session,
# then adds a device acl entry for that user.
# Example NixOS config to create a setuid wrapper for the helper:
# security.wrappers.spice-client-glib-usb-acl-helper.source =
#   "${pkgs.spice-gtk}/bin/spice-client-glib-usb-acl-helper";
# On non-NixOS installations, make a setuid copy of the helper
# outside the store and adjust PATH to find the setuid version.
```

So I guess you need an `setuid` wrapper, though I don't see where in the expression it's ensured to use this (guess we just hope that one's in PATH)

#39618 is relevant so maybe try adding
```
security.wrappers.spice-client-glib-usb-acl-helper.source = "${pkgs.spice-gtk}/bin/spice-client-glib-usb-acl-helper";
```

Looks like fedora uses `setuid` https://src.fedoraproject.org/rpms/spice-gtk/blob/master/f/spice-gtk.spec#_160
also a meson flag for the helper directory https://src.fedoraproject.org/rpms/spice-gtk/blob/master/f/spice-gtk.spec#_128.

###### Next [todo](https://gitlab.freedesktop.org/spice/spice-gtk/blob/v0.36/NEWS#L4)
