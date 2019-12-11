From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PyGTK deprecation tracking issue
Date: Wed, 11 Dec 2019 04:23:50 +0000
Message-ID: <75478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75478
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Description
PyGTK is by all means a dead project.
It's unmaintained upstream and even the Gnome team for debian is aiming to have it completely gone in their distribution. It hasn't had a release since Gnome 3 in 2011. It uses python 2, soon to be EOL.

For PyGTK using projects, the migration process is to use GObject Introspection bindings and PyGObject. This usually entails a port to GTK 3 too.

This issue is to investigate what packages have been ported, have ports in progress, or are abandoned.

##### Requests to package maintainers
Please don't merge an expressions using PyGTK, it would be a disservice to this ongoing effort.
I expect to keep PyGTK around as long as we can try to patch it so it doesn't fail to build, and the most popular applications make their move as planned.
For background see https://github.com/NixOS/nixpkgs/pull/74282 and https://github.com/NixOS/nixpkgs/pull/74295.

##### Involving yourself
Please link a PR here, or provide information about a specific package/s.

##### Packages using pygtk

- [x] [ocropus](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/ocropus/default.nix)

- [x] [screenkey](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/screenkey/default.nix)
https://gitlab.com/wavexx/screenkey/issues/3

- [x] [gpsd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/gpsd/default.nix)
https://github.com/NixOS/nixpkgs/issues/35604

- [x] [solfege](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/solfege/default.nix) (fixed in f4264028ad35cf226417cccc9a432095ba9669f1)

- [x] [nicotine-plus](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/soulseek/nicotine-plus/default.nix)
https://github.com/Nicotine-Plus/nicotine-plus/issues/99

- [ ] [gimp](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/gimp/default.nix)

- [x] [cherrytree](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/cherrytree/default.nix)

- [ ] [neap](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/neap/default.nix)

- [ ] [phwmon](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/phwmon/default.nix)

- [ ] [planner](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/planner/default.nix)

- [ ] [chirp](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/radio/chirp/default.nix)

- [ ] [gnuradio](https://github.com/NixOS/nixpkgs/master/blob/pkgs/applications/radio/gnuradio/default.nix)

- [x] [rabbitvcs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/rabbitvcs/default.nix)

- [x] [gnome_python_desktop](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-2/bindings/gnome-python-desktop/default.nix)

- [x] [gnome_python](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-2/bindings/gnome-python/default.nix)

- [x] [gnome2.vte](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-2/desktop/vte/default.nix)

- [ ] [keybinder](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/keybinder/default.nix)
Possible obsolete to keybinder3

- [ ] [pythonPackages.notify](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/notify/default.nix)

- [ ] [pythonPackages.pygtksourceview](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pygtksourceview/default.nix)

- [ ] [pythonPackages.pyspread](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyspread/default.nix)

- [ ] [neard](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/neard/default.nix)

- [ ] [escrotum](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/graphics/escrotum/default.nix)

- [ ] [nmap](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/nmap/default.nix) (optional)

- [ ] [claws-mail](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/mailreaders/claws-mail/default.nix) (optional)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75478
