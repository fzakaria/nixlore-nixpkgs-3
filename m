From: "shatsky" <shatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt plugin paths handling in nixpkgs causes problems, software picking wrong plugins
Date: Thu, 30 Apr 2020 01:10:36 +0000
Message-ID: <86369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86369
X-GitHub-Login: shatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Nix patches Qt to implicitly, unconditionally add plugin search paths based on PATH (replacing '/bin' with '/lib/qt-${ver}/plugins' in each one) to the beginning of the list. This causes Qt apps to pick plugins which are collected in /run/current-system/sw/lib/qt-${ver}/plugins/ which can (and does) break things. E. g. I've built custom kwin but it doesn't work as expected because it picks plugins from other instance of kwin which got collected there. I see this was added to `pkgs/development/libraries/qt-5/5.12/qtbase.patch.d/0009-qtbase-qtpluginpath.patch` by commit ec9e7e4a0c9d9fb1cad6f7875ed2f29854213764 , merged in pull request https://github.com/NixOS/nixpkgs/pull/69086 by @ttuegel , but I don't see any explanation about the need for this in the commit msg nor PR text nor in source comments. Why at all allow Qt apps to discover plugins which don't belong to its deps? If it's because of theme engines I think this should be handled separately.
2. ~~Maybe not an issue, but~~ I see that wrappers created for qt binaries build enormous QT_PLUGIN_PATH vars, causing a lot of directory scanning on each plugin loading. Why don't we just collect for each Qt app package symlinks to all plugins of its qt deps in its /nix/store/${out-path}/lib/qt-${ver}/plugins?

Another example: I can't run pcmanfm-qt from user's outdated profile within KDE/Plasma session unless I unset QT_PLUGIN_PATH because otherwise pcmanfm-qt picks plugins both from paths derived from PATH (in qt-5.12/ subdirs, set at buildtime, as it was built against qt-5.12) and paths of Qt deps of parent KDE/Plasma process added to env by its wrapper (in qt-5.12.7/ subdirs) and crashes with `Cannot mix incompatible Qt library (version 0x50c07) with this library (version 0x50c00)` error. I had also seen whole KDE/Plasma breaking for user before, though I didn't know what to check at that time unfortunately, now I'm almost sure it was because of its processes similarly picking some plugins from user's outdated profile dir.

My current idea is that for every Qt app we should collect all plugins of its dep closure in lib/ subdir of its nix store dir so that it can use it as QTDIR, as described in https://doc.qt.io/qt-5/deployment-plugins.html . Paths to global plugins like styles and input methods may be managed by wrappers which can both add and remove QT_PLUGIN_PATH components, but should print warnings about these changes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86369
