From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: okular crashes when opening file, because of SVG icon and librsvg-2 has undefined symbol cairo_tag_end
Date: Fri, 19 Oct 2018 12:17:50 +0000
Message-ID: <48707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48707
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to click on the open menu Okular crashes. I presume the file opening dialog then searches for icons, and if one is missing image-missing.svg is loaded. But the image-missing.svg cannot be loaded because of an undefined symbol (see log below)

I packaged the Griffin Ghost icon theme for myself: https://github.com/LordShenron/Griffin-Icons

```
stdenv.mkDerivation rec {
    name = "${pname}-${version}";
    pname = "griffin-ghost-icon-theme";
    version = "v${releasedate}";
    releasedate = "20180126";
    src =  pkgs.fetchFromGitHub {
      owner = "LordShenron";
      repo = "Griffin-Icons";
      rev = "4edbd4cb24eb28d38b3c458ff07f6aba2b6c2712";
      sha256 = "05i37bv3fw3dsw9323cq4pnbrd03p364f67iif2yg775n3ixrzzg";
    };
    installPhase = ''
      mkdir -p $out/share/icons/Griffin-Ghost
      cp -R ./* $out/share/icons/Griffin-Ghost
    '';
  };
```

### Steps to reproduce

 * Run `okular`
 * Select in the menu "File" -> "Open"
 * svg icon gets loaded? -> crash

Output in terminal: 
```
(process:30810): Gtk-WARNING **: Locale not supported by C library.
	Using the fallback 'C' locale.
Invalid Context= "Panel" line for icon theme:  "/home/mogria/.nix-profile/share/icons/Griffin-Ghost/16/panel/"
Invalid Context= "Panel" line for icon theme:  "/home/mogria/.nix-profile/share/icons/Griffin-Ghost/22/panel/"
Invalid Context= "Panel" line for icon theme:  "/home/mogria/.nix-profile/share/icons/Griffin-Ghost/24/panel/"
Invalid Context= "Panel" line for icon theme:  "/home/mogria/.nix-profile/share/icons/Griffin-Ghost/scalable/panel/"
Icon theme "Sardi" not found.
Icon theme "Numix-Circle" not found.
Icon theme "Numix" not found.
Icon theme "Papirus" not found.
Icon theme "Moka" not found.
Icon theme "Surfn" not found.
Icon theme "breeze" not found.
Icon theme "gnome" not found.
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
Invalid Context= "Panel" line for icon theme:  "/home/mogria/.nix-profile/share/icons/Griffin-Ghost/16/panel/"
Invalid Context= "Panel" line for icon theme:  "/home/mogria/.nix-profile/share/icons/Griffin-Ghost/22/panel/"
Invalid Context= "Panel" line for icon theme:  "/home/mogria/.nix-profile/share/icons/Griffin-Ghost/24/panel/"
Invalid Context= "Panel" line for icon theme:  "/home/mogria/.nix-profile/share/icons/Griffin-Ghost/scalable/panel/"
Icon theme "Sardi" not found.
Icon theme "Numix-Circle" not found.
Icon theme "Numix" not found.
Icon theme "Papirus" not found.
Icon theme "Moka" not found.
Icon theme "Surfn" not found.
Icon theme "breeze" not found.
Icon theme "gnome" not found.

(okular:30810): Gtk-WARNING **: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /home/mogria/.nix-profile/share/icons/Griffin-Ghost/scalable/status/image-missing.svg: Unable to load image-loading module: /nix/store/9vn330wwxgbdn5cximwv5ax7vfzm07nn-librsvg-2.42.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/9vn330wwxgbdn5cximwv5ax7vfzm07nn-librsvg-2.42.4/lib/librsvg-2.so.2: undefined symbol: cairo_tag_end (gdk-pixbuf-error-quark, 5)
```
the image-missing.svg file exists and it's this one: https://github.com/LordShenron/Griffin-Icons/blob/Griffin-Mono/scalable/status/image-missing.svg

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.14, NixOS, 18.09.892.c06f5302f63 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.892.c06f5302f63"`
 - channels(mogria): `"nixpkgs-19.03pre155263.20c4986c4dd"`
 - nixpkgs: `/home/mogria/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48707
