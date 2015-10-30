From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] plasma_stable: plasma-5.3.2 -> plasma-5.4.2
Date: Fri, 30 Oct 2015 21:48:05 +0000
Message-ID: <10731.patch.db408a8cebef@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/db408a8cebefec419a28c728bc92abf543dda502
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-qalculate-filename-string-type.patch |   28 -
 pkgs/applications/kde-apps-15.04/default.nix  |  540 --
 ...guard-0001-disable-signalplottertest.patch |   36 -
 .../kdelibs/polkit-install.patch              |   12 -
 .../kde-apps-15.04/kf5-renames.json           |   70 -
 .../applications/kde-apps-15.04/packages.json | 5693 -----------------
 pkgs/applications/kde-apps-15.04/packages.sh  |   22 -
 .../kde-apps-15.04/plasma5-renames.json       |   20 -
 pkgs/applications/kde-apps-15.04/renames.json |   31 -
 .../applications/kde-apps-15.04/setup-hook.sh |   12 -
 pkgs/desktops/plasma-5.3/default.nix          |  258 -
 pkgs/desktops/plasma-5.3/kf5-renames.json     |   70 -
 .../kwin-import-plugin-follow-symlinks.patch  |   13 -
 .../plasma-5.3/kwin/libinput-0.8.patch        |   25 -
 .../libkscreen/libkscreen-backend-path.patch  |  130 -
 pkgs/desktops/plasma-5.3/manifest.sh          |   10 -
 pkgs/desktops/plasma-5.3/packages.json        | 1358 ----
 pkgs/desktops/plasma-5.3/packages.sh          |   22 -
 .../plasma-desktop-hwclock.patch              |   24 -
 .../plasma-desktop-xkb-rules.patch            |   47 -
 .../plasma-desktop-zoneinfo.patch             |   18 -
 .../0001-startkde-NixOS-patches.patch         |  411 --
 pkgs/desktops/plasma-5.3/renames.json         |   20 -
 pkgs/desktops/plasma-5.3/setup-hook.sh        |    1 -
 .../libraries/kde-frameworks-5.10/default.nix |  217 -
 .../kde-frameworks-5.10/dependencies.sh       |   22 -
 .../0001-extra-cmake-modules-paths.patch      |   74 -
 .../kauth/kauth-policy-install.patch          |   13 -
 ...utils-pluginselector-follow-symlinks.patch |   13 -
 ...igwidgets-helpclient-follow-symlinks.patch |   13 -
 .../kdoctools-no-find-docbook-xml.patch       |   12 -
 .../kinit/0001-kinit-libpath.patch            |   42 -
 .../kpackage/0001-allow-external-paths.patch  |   25 -
 ...service-kbuildsycoca-follow-symlinks.patch |   13 -
 ...ce-kbuildsycoca-no-canonicalize-path.patch |   13 -
 .../0001-no-qcoreapplication.patch            |   48 -
 .../kde-frameworks-5.10/packages.json         | 2090 ------
 .../libraries/kde-frameworks-5.10/packages.sh |   22 -
 .../plasma-framework-external-paths.patch     |   13 -
 .../kde-frameworks-5.10/renames.json          |   70 -
 .../kde-frameworks-5.10/setup-hook.sh         |    1 -
 pkgs/top-level/all-packages.nix               |    9 +-
 42 files changed, 3 insertions(+), 11578 deletions(-)
 delete mode 100644 pkgs/applications/kde-apps-15.04/cantor/0001-qalculate-filename-string-type.patch
 delete mode 100644 pkgs/applications/kde-apps-15.04/default.nix
 delete mode 100644 pkgs/applications/kde-apps-15.04/kde-workspace/ksysguard-0001-disable-signalplottertest.patch
 delete mode 100644 pkgs/applications/kde-apps-15.04/kdelibs/polkit-install.patch
 delete mode 100644 pkgs/applications/kde-apps-15.04/kf5-renames.json
 delete mode 100644 pkgs/applications/kde-apps-15.04/packages.json
 delete mode 100755 pkgs/applications/kde-apps-15.04/packages.sh
 delete mode 100644 pkgs/applications/kde-apps-15.04/plasma5-renames.json
 delete mode 100644 pkgs/applications/kde-apps-15.04/renames.json
 delete mode 100644 pkgs/applications/kde-apps-15.04/setup-hook.sh
 delete mode 100644 pkgs/desktops/plasma-5.3/default.nix
 delete mode 100644 pkgs/desktops/plasma-5.3/kf5-renames.json
 delete mode 100644 pkgs/desktops/plasma-5.3/kwin/kwin-import-plugin-follow-symlinks.patch
 delete mode 100644 pkgs/desktops/plasma-5.3/kwin/libinput-0.8.patch
 delete mode 100644 pkgs/desktops/plasma-5.3/libkscreen/libkscreen-backend-path.patch
 delete mode 100755 pkgs/desktops/plasma-5.3/manifest.sh
 delete mode 100644 pkgs/desktops/plasma-5.3/packages.json
 delete mode 100755 pkgs/desktops/plasma-5.3/packages.sh
 delete mode 100644 pkgs/desktops/plasma-5.3/plasma-desktop/plasma-desktop-hwclock.patch
 delete mode 100644 pkgs/desktops/plasma-5.3/plasma-desktop/plasma-desktop-xkb-rules.patch
 delete mode 100644 pkgs/desktops/plasma-5.3/plasma-desktop/plasma-desktop-zoneinfo.patch
 delete mode 100644 pkgs/desktops/plasma-5.3/plasma-workspace/0001-startkde-NixOS-patches.patch
 delete mode 100644 pkgs/desktops/plasma-5.3/renames.json
 delete mode 100644 pkgs/desktops/plasma-5.3/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/default.nix
 delete mode 100755 pkgs/development/libraries/kde-frameworks-5.10/dependencies.sh
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/extra-cmake-modules/0001-extra-cmake-modules-paths.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/kauth/kauth-policy-install.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/kcmutils/kcmutils-pluginselector-follow-symlinks.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/kconfigwidgets/kconfigwidgets-helpclient-follow-symlinks.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/kdoctools/kdoctools-no-find-docbook-xml.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/kinit/0001-kinit-libpath.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/kpackage/0001-allow-external-paths.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/kservice/kservice-kbuildsycoca-follow-symlinks.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/kservice/kservice-kbuildsycoca-no-canonicalize-path.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/ktexteditor/0001-no-qcoreapplication.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/packages.json
 delete mode 100755 pkgs/development/libraries/kde-frameworks-5.10/packages.sh
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/plasma-framework/plasma-framework-external-paths.patch
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/renames.json
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.10/setup-hook.sh

[nixlore: this patch is 379501 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/kde-apps-15.04/cantor/0001-qalculate-filename-string-type.patch b/pkgs/applications/kde-apps-15.04/cantor/0001-qalculate-filename-string-type.patch
diff --git a/pkgs/applications/kde-apps-15.04/default.nix b/pkgs/applications/kde-apps-15.04/default.nix
diff --git a/pkgs/applications/kde-apps-15.04/kde-workspace/ksysguard-0001-disable-signalplottertest.patch b/pkgs/applications/kde-apps-15.04/kde-workspace/ksysguard-0001-disable-signalplottertest.patch
diff --git a/pkgs/applications/kde-apps-15.04/kdelibs/polkit-install.patch b/pkgs/applications/kde-apps-15.04/kdelibs/polkit-install.patch
diff --git a/pkgs/applications/kde-apps-15.04/kf5-renames.json b/pkgs/applications/kde-apps-15.04/kf5-renames.json
diff --git a/pkgs/applications/kde-apps-15.04/packages.json b/pkgs/applications/kde-apps-15.04/packages.json
diff --git a/pkgs/applications/kde-apps-15.04/packages.sh b/pkgs/applications/kde-apps-15.04/packages.sh
diff --git a/pkgs/applications/kde-apps-15.04/plasma5-renames.json b/pkgs/applications/kde-apps-15.04/plasma5-renames.json
diff --git a/pkgs/applications/kde-apps-15.04/renames.json b/pkgs/applications/kde-apps-15.04/renames.json
diff --git a/pkgs/applications/kde-apps-15.04/setup-hook.sh b/pkgs/applications/kde-apps-15.04/setup-hook.sh
diff --git a/pkgs/desktops/plasma-5.3/default.nix b/pkgs/desktops/plasma-5.3/default.nix
diff --git a/pkgs/desktops/plasma-5.3/kf5-renames.json b/pkgs/desktops/plasma-5.3/kf5-renames.json
diff --git a/pkgs/desktops/plasma-5.3/kwin/kwin-import-plugin-follow-symlinks.patch b/pkgs/desktops/plasma-5.3/kwin/kwin-import-plugin-follow-symlinks.patch
diff --git a/pkgs/desktops/plasma-5.3/kwin/libinput-0.8.patch b/pkgs/desktops/plasma-5.3/kwin/libinput-0.8.patch
diff --git a/pkgs/desktops/plasma-5.3/libkscreen/libkscreen-backend-path.patch b/pkgs/desktops/plasma-5.3/libkscreen/libkscreen-backend-path.patch
diff --git a/pkgs/desktops/plasma-5.3/manifest.sh b/pkgs/desktops/plasma-5.3/manifest.sh
diff --git a/pkgs/desktops/plasma-5.3/packages.json b/pkgs/desktops/plasma-5.3/packages.json
diff --git a/pkgs/desktops/plasma-5.3/packages.sh b/pkgs/desktops/plasma-5.3/packages.sh
diff --git a/pkgs/desktops/plasma-5.3/plasma-desktop/plasma-desktop-hwclock.patch b/pkgs/desktops/plasma-5.3/plasma-desktop/plasma-desktop-hwclock.patch
diff --git a/pkgs/desktops/plasma-5.3/plasma-desktop/plasma-desktop-xkb-rules.patch b/pkgs/desktops/plasma-5.3/plasma-desktop/plasma-desktop-xkb-rules.patch
diff --git a/pkgs/desktops/plasma-5.3/plasma-desktop/plasma-desktop-zoneinfo.patch b/pkgs/desktops/plasma-5.3/plasma-desktop/plasma-desktop-zoneinfo.patch
diff --git a/pkgs/desktops/plasma-5.3/plasma-workspace/0001-startkde-NixOS-patches.patch b/pkgs/desktops/plasma-5.3/plasma-workspace/0001-startkde-NixOS-patches.patch
diff --git a/pkgs/desktops/plasma-5.3/renames.json b/pkgs/desktops/plasma-5.3/renames.json
diff --git a/pkgs/desktops/plasma-5.3/setup-hook.sh b/pkgs/desktops/plasma-5.3/setup-hook.sh
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/default.nix b/pkgs/development/libraries/kde-frameworks-5.10/default.nix
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/dependencies.sh b/pkgs/development/libraries/kde-frameworks-5.10/dependencies.sh
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/extra-cmake-modules/0001-extra-cmake-modules-paths.patch b/pkgs/development/libraries/kde-frameworks-5.10/extra-cmake-modules/0001-extra-cmake-modules-paths.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/kauth/kauth-policy-install.patch b/pkgs/development/libraries/kde-frameworks-5.10/kauth/kauth-policy-install.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/kcmutils/kcmutils-pluginselector-follow-symlinks.patch b/pkgs/development/libraries/kde-frameworks-5.10/kcmutils/kcmutils-pluginselector-follow-symlinks.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/kconfigwidgets/kconfigwidgets-helpclient-follow-symlinks.patch b/pkgs/development/libraries/kde-frameworks-5.10/kconfigwidgets/kconfigwidgets-helpclient-follow-symlinks.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/kdoctools/kdoctools-no-find-docbook-xml.patch b/pkgs/development/libraries/kde-frameworks-5.10/kdoctools/kdoctools-no-find-docbook-xml.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/kinit/0001-kinit-libpath.patch b/pkgs/development/libraries/kde-frameworks-5.10/kinit/0001-kinit-libpath.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/kpackage/0001-allow-external-paths.patch b/pkgs/development/libraries/kde-frameworks-5.10/kpackage/0001-allow-external-paths.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/kservice/kservice-kbuildsycoca-follow-symlinks.patch b/pkgs/development/libraries/kde-frameworks-5.10/kservice/kservice-kbuildsycoca-follow-symlinks.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/kservice/kservice-kbuildsycoca-no-canonicalize-path.patch b/pkgs/development/libraries/kde-frameworks-5.10/kservice/kservice-kbuildsycoca-no-canonicalize-path.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/ktexteditor/0001-no-qcoreapplication.patch b/pkgs/development/libraries/kde-frameworks-5.10/ktexteditor/0001-no-qcoreapplication.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/packages.json b/pkgs/development/libraries/kde-frameworks-5.10/packages.json
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/packages.sh b/pkgs/development/libraries/kde-frameworks-5.10/packages.sh
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/plasma-framework/plasma-framework-external-paths.patch b/pkgs/development/libraries/kde-frameworks-5.10/plasma-framework/plasma-framework-external-paths.patch
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/renames.json b/pkgs/development/libraries/kde-frameworks-5.10/renames.json
diff --git a/pkgs/development/libraries/kde-frameworks-5.10/setup-hook.sh b/pkgs/development/libraries/kde-frameworks-5.10/setup-hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/db408a8cebefec419a28c728bc92abf543dda502.patch
