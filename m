From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move to explicit gtk2 and gtk3 choice
Date: Sun, 11 Sep 2016 22:00:07 +0000
Message-ID: <18498.c246207556@nixpkgs.nixlore.dev>
In-Reply-To: <18498@nixpkgs.nixlore.dev>
References: <18498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18498#issuecomment-246207556
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've decided to remove aliases and move to explicit versioning; will rename PR to reflect it now.

Updated with explicitly specified uses of `gtk{2,3}`, `pygobject{2,3}`, `gtk-sharp-{2_0,3_0}`, `gtkmm{2,3}`, `gtkspell{2,3}`, `gnome{2,3}`, `libcanberra_gtk{2,3}` packages and removed top-level `gtk-sharp`, `gnome`, `gtk`, `gtkmm`, `libcanberra` which defaulted to gtk2-stuff.

It would be great to have the initial patch cherry-picked as soon as possible to prevent fast decay. I've also tried to keep as much hashes intact as possible.

There are a number of packages which either do something strange (like using `libcanberra_gtk2` with `gtk3`, using both gtk versions at the same time, etc) or may (or, well, may not) benefit from moving to `gtk3`; those packages require a second look as I've chosen the most conservative option when there was a choice.

Here's a list (feel free to fill in checkboxes if you make any changes): 
- [ ] `gegl`
- [ ] `gksu`
- [ ] `gvfs`
- [ ] `geary`
- [ ] `pomodoro`
- [ ] `kazam`
- [ ] `keybinder`
- [ ] `libgksu`
- [ ] `libreoffice`
- [ ] `nvidia-x11`
- [ ] smth in `top-level/lua-packages.nix`
- [ ] `lxappearance`
- [ ] `mkcast`
- [ ] `mysql-workbench`
- [ ] `oneteam`
- [ ] `planetaryannihilation`
- [ ] `scilab`
- [ ] `slurm`
- [ ] `spice-gtk`
- [ ] `tango-icon-theme`
- [ ] `vivaldi`
- [ ] `workrave`
- [ ] `atom/env.nix`
- [ ] `celestia`
- [ ] `chromedriver`
- [ ] `bluez5`
- [ ] `java/classpath.nix`
- [ ] `python-notify` (?)
- [ ] `desmume`
- [ ] `dia`
- [ ] `pango` from haskell
- [ ] `factor-lang`
- [ ] `firefox-bin`
- [ ] `gnome-shell`
- [ ] `guake`
- [ ] `guileGnome` in toplevel
- [ ] `MonoAddins`
- [ ] `node-webkit`
- [ ] `tangogps`
- [ ] `terminator`
- [ ] `thrust`
- [ ] `thunderbird-bin`
- [ ] `totem`
- [ ] `wicd`
- [ ] `wine`
- [ ] `libcanberra_kde`
