From: "jrvidal" <jrvidal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't open links from Dino in Chromium
Date: Tue, 31 Oct 2023 08:42:47 +0000
Message-ID: <82722.c1786754811@nixpkgs.nixlore.dev>
In-Reply-To: <82722@nixpkgs.nixlore.dev>
References: <82722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82722#issuecomment-1786754811
X-GitHub-Login: jrvidal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue when I try to open the help menu in Meld:
```
$ meld
Couldn't set the locale: unsupported locale setting; falling back to 'C' locale

(.meld-wrapped:1776298): Gtk-WARNING **: 08:44:58.325: Locale not supported by C library.
	Using the fallback 'C' locale.

(yelp:1776323): Gtk-WARNING **: 08:45:02.017: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../../../../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /usr/share/icons/Pop/16x16/status/image-missing.svg: Unable to load image-loading module: /nix/store/090fi55giyisb0glc2lmng7wrz01jr6w-librsvg-2.56.3/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /lib/x86_64-linux-gnu/libm.so.6: version `GLIBC_2.38' not found (required by /nix/store/090fi55giyisb0glc2lmng7wrz01jr6w-librsvg-2.56.3/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
Bail out! Gtk:ERROR:../../../../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /usr/share/icons/Pop/16x16/status/image-missing.svg: Unable to load image-loading module: /nix/store/090fi55giyisb0glc2lmng7wrz01jr6w-librsvg-2.56.3/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /lib/x86_64-linux-gnu/libm.so.6: version `GLIBC_2.38' not found (required by /nix/store/090fi55giyisb0glc2lmng7wrz01jr6w-librsvg-2.56.3/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
```
## Nix info
```
 $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.4-76060504-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/kii30vrsz832yg94v9w2imlwn8pp69xq-source`
```
(I'm pinging some GNOME maintainers, hope I'm not missing the mark too much)

@bobby285271 @jtojnar

(My issue is different, more related to https://github.com/NixOS/nixpkgs/issues/137269)
