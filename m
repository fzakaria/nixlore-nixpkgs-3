From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reorganize gnome package set
Date: Sun, 25 Sep 2016 14:40:20 +0000
Message-ID: <18952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18952
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We have packages that are part of the gnome package-set spread out over `nixpkgs`.
For example:
- clutter
- gcab
- glib
- gtk
- networkmanager
- vala

Imo these should be part of the gnome package set and only have top-level aliases.
This would make the gnome set consistent with upstream and also make updating easier. Currently the maintainers script only picks up the stuff that is actually inside `pkgs/desktops/gnome-3/` and is limited to packages that follow the gnome release cycle versioning.
If we stick to the gnome package layout for all packages we can check the `cache.json` for the relevant gnome version und pick up all version changes from [there](http://ftp.acc.umu.se/pub/GNOME/core/3.22/3.22.0/cache.json) 

Just take a look at clutter and vala for examples of the problems this introduces into nixpkgs. 
There are old unused derivations and the current versions use overrides to pick up correct dependencies.
I'm working on cleaning up some of the cruft at the moment, but in the future I think this change will facilitate stuff greatly.

Most if not all of these packages should probably be moved:

```
ag --ignore 'gnome-*' mirror...gnome pkgs
95
```

CC
gnome maintainers @DamienCassou @lethalman 
glib maintainers @lovek323 raskin urkud
gtk+ maintainers urkud raskin @vcunat @lethalman 
vala maintainers @antono @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18952
