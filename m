From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Convert remaining GNOME packages to meson
Date: Mon, 18 Dec 2017 12:45:13 +0000
Message-ID: <32803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32803
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://wiki.gnome.org/Initiatives/GnomeGoals/MesonPorting

Porting package usually consists of:
1. Adding `meson` and `ninja` to `nativeBuildInputs`
2. Removing old build system (for autotools, it would be `autoreconfHook`, `autoconf`, `automake`, `libtool`)
3. Convert `configureFlags` and `makeFlags` to `mesonFlags` (`--enable-foo` usually corresponds to `-Dfoo=true` but you should check `meson_options.txt` in the root of the project)
4. Meson discourages magic dependency detection (i.e. `--enable-foo=auto`), you might need to add some dependencies that were forgotten previously.
5. Some packages might need patching shebangs in install scripts ([example](https://github.com/NixOS/nixpkgs/blob/5de6ee22d1286b8b87b8dae56a1310f4b43af81e/pkgs/desktops/gnome-3/core/gnome-bluetooth/default.nix#L21-L24))

Taken from #29392

+ [x] ~~gnome-color-manager~~ (not packaged)
+ [x] ~~gnome-screenshot~~ (only unstable 3.25 available)
+ [x] ~~geocode-glib~~ (only unstable 3.25 available)
+ [ ] ~~gom~~ aka GObject Data Mapper (not packaged)
+ [ ] ~~graphene~~ (not packaged)
+ [x] ~~gnome-todo~~ (not packaged)
+ [ ] ~~gnome-multi-writer~~ (not packaged)
+ [x] ~~jsonrpc-glib~~ (not packaged)
+ [x] ~~libdazzle~~ (not packaged)
+ [x] ~~gnome-builder~~ (not packaged)
+ [ ] ~~gnome-recipes~~ (not packaged)
* [x] atk (still supports autotools)
* [ ] clutter-gtk (still supports autotools)
* [x] gdk-pixbuf (still supports autotools)
* [x] gstreamer (still supports autotools)
* [x] gst-plugins-bad (still supports autotools)
* [x] gst-plugins-base (still supports autotools)
* [x] gst-plugins-good (still supports autotools)
* [ ] gtk+ (still supports autotools)
* [ ] pango (still supports autotools)
* [x] gnome-backgrounds (still supports autotools)
* [x] shotwell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32803
