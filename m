From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Cleanup of sourceforge download links
Date: Fri, 15 Jul 2016 09:14:49 +0000
Message-ID: <16980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16980
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a work-in-progress clean up effort.
The commits will be broken down into one per derivation. Bulk of the effort has been automated with
```
sed -e '/.*url =/ {s=https\?://.*sourceforge.net/=mirror://sourceforge/=}' -i pkgs/**/*.nix
```
I'll mark the files below done once I'm done reviewing them. Help would be most welcome.

Edit: The substitution I used was very naive, and there are a lot of unwanted changes. Broadly,
- svn, cvs links. I had no idea people were still using svn and cvs.
- Links that were on `<project>.sourceforge.net`. I'll have to spend time figuring out the equivalents on downloads.sourceforge.net, or leave them be if that isn't possible.
- [x] pkgs/applications/backup/areca/default.nix
- [ ] pkgs/applications/editors/emacs-modes/bbdb/default.nix
- [ ] pkgs/applications/editors/emacs-modes/jdee/default.nix
- [x] pkgs/applications/editors/ht/default.nix
- [ ] pkgs/applications/graphics/potrace/default.nix
- [ ] pkgs/applications/misc/abook/default.nix
- [x] pkgs/applications/misc/gammu/default.nix
- [x] pkgs/applications/misc/mlterm/default.nix
- [ ] pkgs/applications/misc/sweethome3d/default.nix
- [x] pkgs/applications/misc/xautoclick/default.nix
- [ ] pkgs/applications/office/mmex/default.nix
- [ ] pkgs/applications/science/math/yacas/default.nix
- [ ] pkgs/applications/video/recordmydesktop/default.nix
- [ ] pkgs/applications/video/recordmydesktop/gtk.nix
- [ ] pkgs/applications/video/recordmydesktop/qt.nix
- [x] pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix
- [ ] pkgs/data/fonts/corefonts/default.nix
- [x] pkgs/desktops/lxde/core/lxmenu-data.nix
- [x] pkgs/development/compilers/fpc/binary.nix
- [x] pkgs/development/compilers/mlton/default.nix
- [x] pkgs/development/compilers/mozart/binary.nix
- [ ] pkgs/development/libraries/armadillo/default.nix
- [ ] pkgs/development/libraries/irrlicht/irrlicht3843.nix
- [ ] pkgs/development/libraries/libgringotts/default.nix
- [ ] pkgs/development/libraries/libmpeg2/default.nix
- [ ] pkgs/development/libraries/plib/default.nix
- [ ] pkgs/development/tools/misc/ctags/default.nix
- [ ] pkgs/development/tools/misc/dfu-util/default.nix
- [x] pkgs/development/tools/omniorb/default.nix
- [ ] pkgs/development/tools/sqsh/default.nix
- [ ] pkgs/games/blobby/default.nix
- [ ] pkgs/games/privateer/default.nix
- [ ] pkgs/games/typespeed/default.nix
- [ ] pkgs/os-specific/linux/procps/watch.nix
- [ ] pkgs/servers/dict/dictd-db.nix
- [x] pkgs/tools/filesystems/fuseiso/default.nix
- [ ] pkgs/tools/filesystems/jfsutils/default.nix
- [ ] pkgs/tools/filesystems/nilfs-utils/default.nix
- [ ] pkgs/tools/misc/cutecom/default.nix
- [ ] pkgs/tools/misc/fondu/default.nix
- [x] pkgs/tools/networking/srelay/default.nix
- [ ] pkgs/tools/system/foremost/default.nix
- [ ] pkgs/tools/system/smartmontools/default.nix
- [ ] pkgs/tools/text/poedit/default.nix
- [ ] pkgs/top-level/python-packages.nix

Ref: #16900

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16980
base-commit: 8e8a89d8a8f9d801f9e17d48325d06f20743b364
