From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add installed tests
Date: Wed, 14 Feb 2018 23:10:38 +0000
Message-ID: <34987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34987
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to test that packages work on NixOS but writing tests manually is a chore so not many applications are covered. Fortunately, many packages (especially from GNOME or Freedesktop) ship so called [installed tests](https://wiki.gnome.org/Initiatives/GnomeGoals/InstalledTests) that already do what we want.

I already implemented them for [gjs](https://github.com/NixOS/nixpkgs/pull/34979) and [fwupd](https://github.com/NixOS/nixpkgs/pull/32751) and as you can see it is actually quite simple. We can even factor it out into something like:

```nix
import ./make-test.nix ({ pkgs, ... }:
  let
    makeInstalledTest = { tested, withX ? false }: {
      name = tested.name;

      meta = {
        maintainers = tested.meta.maintainers;
      };

      machine = { pkgs, ... }: {
        imports = stdenv.lib.optional withX ./common/x11.nix;
        environment.systemPackages = with pkgs; [ gnome-desktop-testing ];
        environment.variables.XDG_DATA_DIRS = [ "${tested.installedTests}/share" ];
      };

      testScript = ''
        ${stdenv.lib.optional withX "$machine->waitForX;"}
        $machine->succeed("gnome-desktop-testing-runner");
      '';
    };
  in makeInstalledTest { tested = pkgs.gjs; withX = true; }
)
```

Here is incomplete list of software that provides installed tests:

* [ ] clutter
* [ ] cogl
* [x] colord
* [ ] eog
* [ ] evolution
* [ ] evolution-data-server
* [ ] folks
* [x] fwupd
* [x] flatpak
* [x] flatpak-builder (https://github.com/NixOS/nixpkgs/pull/62413)
* [x] gdk-pixbuf
* [x] geocode-glib
* [x] gjs
* [ ] glib
* [x] glib-networking
* [ ] glib-openssl
* [ ] gnome-boxes
* [ ] gnome-calculator
* [ ] gnome-characters
* [ ] gnome-credentials
* [ ] gnome-desktop
* [ ] gnome-ostree
* [x] gnome-photos
* [ ] gnome-software
* [ ] gnome-weather
* [ ] gspell
* [ ] gtk+
* [ ] gtksourceview
* [ ] gvfs
* [ ] ibus-engines.hangul
* [x] json-glib
* [x] libgdata
* [ ] libgrss
* [ ] libgsystem
* [ ] libmediaart
* [x] librsvg
* [ ] libsoup
* [ ] mutter
* [x] ostree
* [ ] pango
* [ ] tepl
* [ ] tracker
* [ ] tracker-miners
* [x] xdg-desktop-portal

Finally, we should connect the tests to their respective packages, for example using https://github.com/NixOS/nixpkgs/issues/27604

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34987
