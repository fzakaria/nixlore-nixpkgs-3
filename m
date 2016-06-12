From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: there is about 80 gnome packages that use the wrong executable wrapper generator
Date: Sun, 12 Jun 2016 23:41:16 +0000
Message-ID: <16201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16201
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

a lot of the gnome packages use custom loops with custom shell vars instead instead of the `wrapGAppsHook`

that handles correct setup
## a list based on the unstable branch
- [ ] pkgs/desktops/gnome-3/3.18/apps/evolution/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/apps/gedit/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/apps/glade/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/apps/gnome-boxes/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/apps/gnome-documents/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/apps/seahorse/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/apps/vinagre/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/baobab/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/empathy/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/evince/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/evolution-data-server/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gcr/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-contacts/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-control-center/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-dictionary/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-font-viewer/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-online-miners/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-screenshot/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-session/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-settings-daemon/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-shell/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-system-log/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-system-monitor/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gnome-user-share/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/gucharmap/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/libgnomekbd/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/mutter/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/sushi/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/totem/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/core/vino/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/devtools/anjuta/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/misc/california/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/misc/geary/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/misc/gitg/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/misc/gnome-tweak-tool/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/misc/gpaste/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/misc/pomodoro/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/apps/bijiben/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/apps/evolution/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/apps/gedit/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/apps/glade/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/apps/gnome-boxes/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/apps/gnome-documents/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/apps/seahorse/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/apps/vinagre/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/baobab/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/empathy/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/evince/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/evolution-data-server/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gcr/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-bluetooth/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-contacts/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-control-center/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-dictionary/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-disk-utility/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-font-viewer/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-keyring/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-online-accounts/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-online-miners/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-screenshot/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-session/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-settings-daemon/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-shell/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-system-log/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-system-monitor/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gnome-user-share/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/gucharmap/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/libgnomekbd/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/mutter/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/sushi/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/totem/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/tracker/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/core/vino/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/devtools/anjuta/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/misc/california/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/misc/geary/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/misc/gitg/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/misc/gnome-tweak-tool/default.nix
- [ ] pkgs/desktops/gnome-3/3.18/apps/bijiben/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/misc/gpaste/default.nix
- [ ] pkgs/desktops/gnome-3/3.20/misc/pomodoro/default.nix

i started to fix some in #16196 (which gets me a working gnome online accounts in gnome 3.18, more to follow )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16201
