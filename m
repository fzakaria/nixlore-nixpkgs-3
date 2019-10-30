From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add "linter" warning for common unstable fetchpatch URLs
Date: Wed, 30 Oct 2019 11:26:51 +0000
Message-ID: <72294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72294
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing `git grep -E 'url = .*archlinux.*.patch' | grep -v 'id='` shows that many packages use unstable URLs in `fetchpatch` whose contents will change as the upstream changes their patches, and break builds and reproducibility then.

Example from current nixpkgs `master`:
```
% git grep -E 'url = .*archlinux.*.patch' | grep -v 'id='
pkgs/applications/graphics/hugin/default.nix:      url = "https://git.archlinux.org/svntogit/community.git/plain/trunk/hugin-exiv2-0.27.1.patch?h=packages/hugin";
pkgs/applications/misc/abook/default.nix:       url = "https://projects.archlinux.org/svntogit/packages.git/plain/trunk/gcc5.patch?h=packages/abook";
pkgs/applications/misc/qlandkartegt/default.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-gps_read.patch?h=qlandkartegt";
pkgs/applications/misc/qlandkartegt/default.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-incomplete-type.patch?h=qlandkartegt";
pkgs/applications/misc/qlandkartegt/default.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-proj_api.patch?h=qlandkartegt";
pkgs/applications/misc/qlandkartegt/default.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-qt5-build.patch?h=qlandkartegt";
pkgs/applications/misc/qlandkartegt/default.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-qtgui-include.patch?h=qlandkartegt";
pkgs/applications/misc/qlandkartegt/default.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-ver_str.patch?h=qlandkartegt";
pkgs/applications/misc/qlandkartegt/default.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/improve-gpx-creator.patch?h=qlandkartegt";
pkgs/applications/misc/qlandkartegt/default.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/improve-gpx-name.patch?h=qlandkartegt";
pkgs/applications/networking/browsers/firefox/common.nix:      url = "https://raw.githubusercontent.com/archlinuxarm/PKGBUILDs/09c7fa0dc1d87922e3b464c0fa084df1227fca79/extra/firefox/arm.patch";
pkgs/applications/networking/browsers/firefox/common.nix:      url = "https://raw.githubusercontent.com/archlinuxarm/PKGBUILDs/09c7fa0dc1d87922e3b464c0fa084df1227fca79/extra/firefox/build-arm-libopus.patch";
pkgs/applications/networking/browsers/firefox/packages.nix:    url = "https://aur.archlinux.org/cgit/aur.git/plain/deny_missing_docs.patch"
pkgs/applications/science/astronomy/celestia/default.nix:    url = "https://projects.archlinux.org/svntogit/packages.git/plain/trunk/celestia-1.6.1-gcc46.patch?h=packages/celestia";
pkgs/applications/science/astronomy/celestia/default.nix:    url = "https://projects.archlinux.org/svntogit/packages.git/plain/trunk/celestia-1.6.1-libpng15.patch?h=packages/celestia";
pkgs/applications/science/astronomy/celestia/default.nix:    url = "https://projects.archlinux.org/svntogit/packages.git/plain/trunk/celestia-1.6.1-libpng16.patch?h=packages/celestia";
pkgs/applications/science/astronomy/celestia/default.nix:    url = "https://projects.archlinux.org/svntogit/packages.git/plain/trunk/celestia-1.6.1-linking.patch?h=packages/celestia";
pkgs/applications/science/electronics/fritzing/default.nix:    url = "https://aur.archlinux.org/cgit/aur.git/plain/0001-Squashed-commit-of-the-following.patch?h=fritzing";
pkgs/development/interpreters/hugs/default.nix:        url = https://aur.archlinux.org/cgit/aur.git/plain/hsbase_inline.patch?h=hugs;
pkgs/development/interpreters/lua-5/default.nix:    url = "https://projects.archlinux.org/svntogit/packages.git/plain/trunk/lua-arch.patch?h=packages/lua51";
pkgs/development/interpreters/lua-5/default.nix:    url = "https://projects.archlinux.org/svntogit/packages.git/plain/trunk/liblua.so.patch?h=packages/lua52";
pkgs/development/mobile/webos/novacomd.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/0001-Use-usb_bulk_-read-write-instead-of-homemade-handler.patch?h=palm-novacom-git";
pkgs/games/btanks/default.nix:      url = "https://aur.archlinux.org/cgit/aur.git/plain/lua52.patch?h=btanks";
pkgs/servers/nosql/mongodb/default.nix:        url = https://projects.archlinux.org/svntogit/community.git/plain/trunk/boost160.patch?h=packages/mongodb;
pkgs/shells/rssh/default.nix:      url = https://aur.archlinux.org/cgit/aur.git/plain/0001-fail-logging.patch?h=rssh;
pkgs/shells/rssh/default.nix:      url = https://aur.archlinux.org/cgit/aur.git/plain/0002-info-to-debug.patch?h=rssh;
pkgs/shells/rssh/default.nix:      url = https://aur.archlinux.org/cgit/aur.git/plain/0003-man-page-spelling.patch?h=rssh;
pkgs/shells/rssh/default.nix:      url = https://aur.archlinux.org/cgit/aur.git/plain/0004-mkchroot.patch?h=rssh;
pkgs/shells/rssh/default.nix:      url = https://aur.archlinux.org/cgit/aur.git/plain/0005-mkchroot-arch.patch?h=rssh;
pkgs/shells/rssh/default.nix:      url = https://aur.archlinux.org/cgit/aur.git/plain/0006-mkchroot-symlink.patch?h=rssh;
pkgs/shells/rssh/default.nix:      url = https://aur.archlinux.org/cgit/aur.git/plain/0007-destdir.patch?h=rssh;
pkgs/shells/rssh/default.nix:      url = https://aur.archlinux.org/cgit/aur.git/plain/0008-rsync-protocol.patch?h=rssh;
pkgs/tools/networking/cadaver/default.nix:      url = https://projects.archlinux.org/svntogit/community.git/plain/trunk/disable-sslv2.patch?h=packages/cadaver;
pkgs/tools/typesetting/biber/default.nix:      url = "https://git.archlinux.org/svntogit/community.git/plain/trunk/biber-fix-tests.patch?h=5d0fffd493550e28b2fb81ad114d62a7c9403812";
pkgs/tools/typesetting/biber/default.nix:      url = "https://git.archlinux.org/svntogit/community.git/plain/trunk/biber-fix-tests-2.patch?h=5d0fffd493550e28b2fb81ad114d62a7c9403812";
```
It would be cool to have some form of regex-list based warning shown to the user and in PRs that detects e.g. use of common locations like `archlinux.org` and probably Gentoo and Alpine, when they are used in `fetchpatch` URLs with.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72294
