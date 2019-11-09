From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] wxGTK: use GTK 3 by default
Date: Sat, 09 Nov 2019 23:19:21 +0000
Message-ID: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

wxGTK should switch to using GTK 3 where possible. Currently this PR implements the basic change for `wxGTK30` and wxPython 3.0. There are a lot of packages that may be affected by this change, as shown in the following `nix-review` report:

  24 packages failed to build:
- audacity
  - boinc
  - dolphinEmu (refuses to add GTK3 support: https://bugs.dolphin-emu.org/issues/9414)
  - ~~electricsheep~~ (previously broken)
  - filezilla
  - fityk (Debian uses patch: https://salsa.debian.org/science-team/fityk/blob/master/debian/patches/permit-gtk3.patch)
  - golly-beta (old version, latest is fine; can this be removed?)
  - grass (intermittent failure, built fine when retried, GUI seems to be broken on master)
  - opencpn
  - pcsx2 (1.4 doesn't officially support GTK3, master does, see: https://github.com/PCSX2/pcsx2/issues/2312)
  - perl528Packages.Wx
  - perl528Packages.WxGLCanvas
  - perl530Packages.Wx
  - perl530Packages.WxGLCanvas
  - poedit
  - prusa-slicer
  - rigsofrods
  - salut_a_toi
  - sasview
  - slade
  - sladeUnstable
  - slic3r
  - wxsqliteplus
  - xchm

  89 packages were built:
- aegisub
  - bossa
  - cl
  - couchdb
  - couchdb2
  - cubicsdr
  - curaByDagoma
  - cura_stable
  - cuter
  - digikam
  - displaycal
  - dvdstyler
  - ejabberd
  - elixir
  - elixir_1_5
  - elixir_1_6
  - elixir_1_7
  - elixir_1_8
  - erlang
  - erlangR18
  - erlangR19
  - erlangR20
  - erlangR21
  - erlang_javac
  - erlang_odbc
  - erlang_odbc_javac
  - far2l
  - flamerobin
  - gnss-sdr
  - gnuradio
  - gr-ais
  - gr-gsm
  - gr-limesdr
  - gr-nacl
  - gr-osmosdr
  - gr-rds
  - gnuradio-with-packages
  - golly
  - gqrx
  - hex2nix
  - hugin
  - inspectrum
  - kicad
  - kicad-with-packages3d
  - lenmus
  - limesuite
  - loxodo
  - lutris
  - lutris-free
  - mercury
  - metamorphose2
  - mmex
  - notmuch-bower
  - odamex
  - perl528Packages.AlienWxWidgets
  - perl530Packages.AlienWxWidgets
  - playonlinux
  - plover.stable
  - printrun
  - python27Packages.pyspread
  - python27Packages.robotframework-ride
  - python27Packages.runsnakerun
  - python27Packages.wxPython
  - qradiolink
  - rabbitmq-server
  - radiotray-ng
  - rebar
  - rebar3
  - relxExe
  - rtl_433
  - saga
  - scyther
  - sdrangel
  - soapysdr-with-plugins
  - torchat
  - truecrypt
  - tsung
  - urh
  - welle-io
  - wings
  - winpdb
  - winusb
  - wxGTK30
  - wxSVG
  - wxmaxima
  - wxsqlite3
  - xylib
  - yaws
  - zeroad

Some of these failures may be prexisting, but many are caused by the switch to GTK 3.

I would like to drop support for GTK 2 altogether in wxGTK, but I'm not sure if this will be possible. I also need to test wxGTK 3.1 with GTK 3.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73145
base-commit: 1ae55b884d2187d59c1c9fe14cec0d130ab3315b
