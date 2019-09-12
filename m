From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Gnome 3.34
Date: Thu, 12 Sep 2019 19:07:23 +0000
Message-ID: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Jobset Evals](https://hydra.nixos.org/jobset/nixpkgs/gnome#tabs-evaluations)

**as of 2019-09-20**
https://hydra.nixos.org/eval/1543560?compare=1542887

###### Blocking issues
- [x] update dash to dock (no release yet...)
- [x] `totem` and `gnome-music` crashes on startup with `grilo-plugins-0.3.10`
https://gitlab.gnome.org/GNOME/tracker-miners/issues/81
- [x] ~wingpanel-indicator-datetime isn't ported to libecal-2.0~ workaround https://github.com/NixOS/nixpkgs/pull/68608/commits/9b061db3bf9a4002cddffee0c942c56f2f23cb0f
https://github.com/elementary/wingpanel-indicator-datetime/issues/122
  Without this Pantheon test will fail and block the channel.

###### TODO

- [x] webkitgtk now require gcc >= 7, which means we now hit this: https://github.com/NixOS/nixpkgs/pull/47949#discussion_r223853101 ([build log](https://gist.github.com/hedning/e3611ffbd9bf4a928c5c6d52afde9eca))
- [x] systemd session: just needed to manually specify that gnome-session wants gsd services (as `systemd.packages` don't pick .wants directories for some reason)
- [x] GDM is a bit buggy, in particular we hit this when starting on vt7: https://gitlab.gnome.org/GNOME/gdm/issues/515 (when starting on vt1 it seems like gdm gets killed quickly and I need to go to another vt and back to vt1 for it to be spawned again). Fixed by making sure gdm starts after tty1 (having gdm start on tty7 messes tty switching for some reason though). ~Edit: breaks [nixos-rebuild test/switch](https://github.com/NixOS/nixpkgs/issues/21439)~
  ~Pretty sure that starting gdm on tty1 isn't what's causing nixos-rebuild switch to restart gdm (see eg. https://github.com/NixOS/nixpkgs/issues/44344)~
- [x] make it possible to run mutter using realtime scheduling: https://github.com/NixOS/nixpkgs/issues/68318#issuecomment-530878341
- [x] enable new gnome-shell `extension_tool`: https://gitlab.gnome.org/GNOME/gnome-shell/blob/master/meson.build#L135
- [x] enable mutter's new profiler: https://gitlab.gnome.org/GNOME/mutter/blob/master/meson.build#L273
- [x] seahorse fails to build with new libsecret: https://gitlab.gnome.org/GNOME/seahorse/issues/242
- [x] elementary-calendar isn't ported completely to libecal-2.0 https://github.com/elementary/calendar/pull/431 https://github.com/elementary/calendar/issues/404
- [x] build webkitgtk with clang
- [x] gnome-initial-setup shows up in gdm (note in lightdm it doesn't happen)
- [ ] disable gnome-initial-setup in tests or adapt to include it
- [x] update extensions
- [ ] fix libpeas .pc upstream https://gitlab.gnome.org/GNOME/libpeas/merge_requests/16

###### Nice to have

- [ ] enable mutter's installed tests
- [ ] seahorse should use meson's gpgme-config detection https://github.com/mesonbuild/meson/pull/5213
- [x] correct upstream atk .pc file https://gitlab.gnome.org/GNOME/atk/merge_requests/30
- [x] gnome-session systemd always has debug output https://gitlab.gnome.org/GNOME/gnome-session/merge_requests/23

###### Things done

I've gotten my own system up and running without any major issues :)

closes https://github.com/NixOS/nixpkgs/issues/68318

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68608
base-commit: d33e497b1b450e1c1140376903e82ce07b526178
