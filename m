From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Gnome 3.32
Date: Thu, 07 Mar 2019 15:11:11 +0000
Message-ID: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The branch should be viable to use (I'm running it on my own system. Note that mutter is now build without checks which means extensions are more likely to crash the system :/

See https://hydra.nixos.org/eval/1509880?filter=x86_64-linux&compare=1509196&full=#tabs-now-fail for failures compared to appropriate trunk.

Closes: #56966

### darwin

- [x] [`pango`](https://hydra.nixos.org/build/90663191) the new meson build fails the custom install script for the docs.
- [ ] [`dconf`](https://hydra.nixos.org/build/90676822) fails tests

### general:

- [x] trying to set a password in users-accounts panel of gnome-control-center is impossible because
the path to the cracklib dictionary is non-existent (libpwquality -> cracklib) [(error)](https://gist.github.com/worldofpeace/0b391db8304c34eb2198e09752f8e474)
- [x] we should probably mark extensions that are known to be broken in 3.32 as broken. Mutter is now built without checks which makes it fairly easy for a wrong code path to crash the shell.
- [x] fix launching `gnome-gweather` from desktop file again as I broke it.
- [x] `arc-theme` fails to build, we should probably pick [this patch](https://github.com/NicoHood/arc-theme/commit/6815e946dcbf5ad93bf98c9f49c2f30a38ebcb1f)
- [x] [`mate.libmatekbd`](https://hydra.nixos.org/build/90661039) fails
- [x] [`papirus-icon-theme`](https://hydra.nixos.org/build/90694788) fails due to a bad hash, not our fault, most of the deepin stuff is due to this
- [ ] [`deepin.dd-api`](https://hydra.nixos.org/build/90676346) actually fails the build (this happened last upgrade too)
- [x] [`handbrake`](https://hydra.nixos.org/build/90673760) required harfbuzz (no longer propagated by pango) 
- [x] [`pantheon.elementary-photos`](https://hydra.nixos.org/build/90676656) fails, same problem as shotwell with the gexiv vapi ([upstream issue](https://github.com/elementary/photos/issues/484))
- [x] [`perl528Packages.Glib`](https://hydra.nixos.org/build/90720265) fails tests
- [x] [`mikutter`](https://hydra.nixos.org/build/90704042) fails due to pango gem, similar to last time with gio I believe
- [x] [`ntrack`](https://hydra.nixos.org/build/90675024) fails due to `-Werror=pedantic` 
- [x] [`notary`](https://hydra.nixos.org/build/90672930) transient error, also fails on master with `--check`
- [x] [`uim`](https://hydra.nixos.org/build/90715929) fails to do some svg stuff, probably due librsvg upgrade
- [x] [`vips`](https://hydra.nixos.org/build/90689218) fails to find po/Makefile.in.in, which seems pretty strange, doesn't occur on master.
- [x] `gnome-todo` fails ([upstream issue](https://gitlab.gnome.org/GNOME/gnome-todo/issues/239))
- [x] `shotwell` fails
- [x] [`gnome-builder` is missing llvm-config](https://hydra.nixos.org/build/90681602/nixlog/4)
- [x] ~`dconf` fails a new integration tests~ (thought patchShebangs could take several arguments)
- [ ] gtksourceview3 fails tests
- [x] haven't updated `gnomeExtensions` so most are probably broken
- [x] update dash-to-dock when they do a new release
- [x] I'm hitting this bug (telepathy-idle uses 100% cpu):  https://gitlab.gnome.org/GNOME/polari/issues/74
- [x] rygel require packaging `gupnp-1.2` and `gssdp-1.2` and patching `gupnp-igd` if we're to continue having support in `libnice` (not sure if that's important tbh). According to [release news](https://download.gnome.org/core/3.31/3.31.92/NEWS) rygel shouldn't be upgrade, so I'm assuming 0.37 is a dev branch not targeted for 3.32
- [x] see if any packages have libhandy suppert (eg. gnome-contacts ships its own, but we should probably use the system package).

- I encountered a weird problem with vala-38 getting stuck in a loop parsing gir files, switching to 42 fixed the problem (`libdbusmenu` and `packagekit`), see a72b22519824620110d2d2cc05345c37d5aab194. I wouldn't be surprised if we'll see it a few more times
- [x] Remove `libsoup` from `gnome-contacts` next rebase

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57027
base-commit: cb1a20499a8438ea1f15140dc090256e7690035e
