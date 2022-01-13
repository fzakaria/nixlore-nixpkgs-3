From: "blm768" <blm768@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't open links from Dino in Chromium
Date: Thu, 13 Jan 2022 06:01:59 +0000
Message-ID: <82722.c1011822684@nixpkgs.nixlore.dev>
In-Reply-To: <82722@nixpkgs.nixlore.dev>
References: <82722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82722#issuecomment-1011822684
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a similar error message with GNUCash 4.5 (installed via `nix-env`, if that's relevant) on NixOS 11 (KDE Plasma, `nixpkgs` revision b2168f22fd68bb01345dcd374dae266da51d479b).

```
(gnucash:71084): Gtk-WARNING **: 21:56:15.436: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/breeze/status/64/image-missing.svg: Unable to load image-loading module: /nix/store/7ywc6c8rxnglpmvgqmqmz7z4z7chspfz-librsvg-2.52.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/nprym6lf8lzhp1irb42lb4vp8069l5rj-glibc-2.32-54/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/7ywc6c8rxnglpmvgqmqmz7z4z7chspfz-librsvg-2.52.4/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/breeze/status/64/image-missing.svg: Unable to load image-loading module: /nix/store/7ywc6c8rxnglpmvgqmqmz7z4z7chspfz-librsvg-2.52.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/nprym6lf8lzhp1irb42lb4vp8069l5rj-glibc-2.32-54/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/7ywc6c8rxnglpmvgqmqmz7z4z7chspfz-librsvg-2.52.4/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)

```
