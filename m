From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Thu, 14 Sep 2017 19:56:48 +0000
Message-ID: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Current state
~~It does not build yet, I am creating a PR to avoid duplicated work. Help and patches encouraged.~~

~~GDM only shows a black screen.~~

**Ready for testing, please report any issues.**

* [x] Move gnome3 directory (Merge #29397)
* [x] Review `dleyna` (#28826)
* [x] Review `meson-absolute-gir` (#31453)
* [x] Review `schema-override-variable` (#31683)
* [x] Fix `libgda` to work with GLib (for anjuta)
* [ ] ~~Figure out how to prevent conflicts between meson setup hooks and `./configure` (see `gnome-software`)~~ Cannot reproduce at the moment.
* [ ] ~~Package flatpak~~ (for now building gnome-software without it)
* [x] Switch to meson
	+ [x] epiphany
	+ [x] gnome-bluetooth
	+ [x] gnome-calendar
	+ [ ] ~~gnome-color-manager~~ (not packaged)
	+ [x] gnome-disk-utility
	+ [x] gnome-font-viewer
	+ [ ] ~~gnome-screenshot~~ (only unstable 3.25 available)
	+ [x] gnome-shell
	+ [x] gnome-tweak-tool
	+ [x] libgxps
	+ [x] nautilus
	+ [x] nautilus-sendto
	+ [x] polari
	+ [x] simple-scan
	+ [x] totem
	+ [x] totem-pl-parser
	+ [x] colord
	+ [x] gnome-clocks
	+ [x] gnome-dictionary
	+ [x] gnome-software
	+ [x] json-glib
	+ [ ] ~~geocode-glib~~ (only unstable 3.25 available)
	+ [ ] ~~gom~~ aka GObject Data Mapper (not packaged)
	+ [ ] ~~graphene~~ (not packaged)
	+ [ ] ~~gnome-todo~~ (not packaged)
	+ [ ] ~~gnome-multi-writer~~ (not packaged)
	+ [ ] ~~jsonrpc-glib~~ (not packaged)
	+ [ ] ~~libdazzle~~ (not packaged)
	+ [ ] ~~gnome-builder~~ (not packaged)
	+ [ ] ~~gnome-recipes~~ (not packaged)
	* [ ] atk (still supports autotools)
	* [ ] clutter-gtk (still supports autotools)
	* [x] fwupd (still supports autotools)
	* [ ] gdk-pixbuf (still supports autotools)
	* [ ] gstreamer (still supports autotools)
	* [ ] gst-plugins-bad (still supports autotools)
	* [ ] gst-plugins-base (still supports autotools)
	* [ ] gst-plugins-good (still supports autotools)
	* [ ] gtk+ (still supports autotools)
	* [x] libgepub (still supports autotools)
	* [x] libinput (still supports autotools)
	* [ ] pango (still supports autotools)
	* [ ] gnome-backgrounds (still supports autotools)
* [x] Bump vala dependencies
* [x] Fix libhttpseverywhere
* [x] Move simple-scan from top-level to gnome3 package set
* [ ] Check if mutter builds on x86 (https://bugzilla.gnome.org/show_bug.cgi?id=749876) – we had a patch (4053dcdacea8e18aa6403a8c8bccbaf3f09edd51) but it no longer applies
* [x] Figure out why intltool does not play with spice-gtk (they migrated to gettext without mentioning it in the changelog)
* [ ] ~~Clean-up webkitgtk `postConfigure` and patches~~ (this will take ages, maybe leave it for someone with more performant PC)
* [x] Extract my lazy `substituteInPlace` into patches
* [ ] Upgrade
    * [x] GStreamer
    * [x] gobject-introspection
    * [x] ModemManager (will fix https://bugzilla.redhat.com/show_bug.cgi?id=1373009)
    * [x] NetworkManager (#29375)
* [x] **Figure out why setting rpath does not work for polari**
* [x] **Figure out why gdm [does not start](https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-330532988)**
* [ ] ~~Figure out why does not json_glib generate introspection files~~ (it does now, no idea what I’ve seen)
* [x] Rebase onto #30371 (the libraries excepting gjs libgepub)
* [x] Remove `gitg` update in favour of #31119
* [ ] ~~Figure out why toggling natural scrolling does not work~~ (not a GNOME regression, see #31670)
* [ ] Figure out why `extraGSettingsOverrides` do not work
* [ ] **Testing**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29392
base-commit: 88df1a6374f221d0b7ebed1a9b011c11343ac758
