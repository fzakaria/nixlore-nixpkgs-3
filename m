From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs (gtk?) crashes on `master`
Date: Fri, 23 Mar 2018 13:08:07 +0000
Message-ID: <37696.c375659319@nixpkgs.nixlore.dev>
In-Reply-To: <37696@nixpkgs.nixlore.dev>
References: <37696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37696#issuecomment-375659319
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep running into more and more issues. `pavucontrol` is broken, too. It crashes right after being started:

~~~
(pavucontrol:9253): Gtk-WARNING **: 14:06:50.775: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/cc0ws3mz8ap3a60nib5n5cgxfd6laz6y-adwaita-icon-theme-3.28.0/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
~~~

@jtojnar, can we please revert this commit in `master` and commit an update once a fixed version is available?
