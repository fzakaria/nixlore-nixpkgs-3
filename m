From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/73] feat: add new and old cinnamon port
Date: Tue, 26 Nov 2019 03:10:18 +0000
Message-ID: <74242.patch.b5801d5b2b7f@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/b5801d5b2b7f3c5385ccd1a7f018a917eb9a36e6
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon-old/automount-plugin.patch       |  448 ++
 .../cinnamon-old/cinnamon-control-center.nix  |   41 +
 .../cinnamon-old/cinnamon-desktop.nix         |   42 +
 .../cinnamon-old/cinnamon-session.nix         |   49 +
 .../cinnamon-old/cinnamon-settings-daemon.nix |   53 +
 .../cinnamon-old/cinnamon-translations.nix    |   28 +
 pkgs/desktops/cinnamon-old/cjs.nix            |   42 +
 pkgs/desktops/cinnamon-old/dpms.patch         |   30 +
 pkgs/desktops/cinnamon-old/gtkdoc.patch       |   41 +
 pkgs/desktops/cinnamon-old/keyboard.patch     | 4729 +++++++++++++++
 pkgs/desktops/cinnamon-old/muffin.nix         |   47 +
 pkgs/desktops/cinnamon-old/region.patch       | 5314 +++++++++++++++++
 .../remove-sessionmigration.patch             |   19 +
 .../cinnamon-old/systemd-support.patch        |  536 ++
 pkgs/desktops/cinnamon-old/timeout.patch      |   26 +
 .../cinnamon-desktop/default.nix              |   21 +
 .../nixos-cinnamon/cinnamon-menus/default.nix |   21 +
 .../cinnamon-session/default.nix              |   39 +
 .../cinnamon-settings-daemon/default.nix      |   24 +
 .../nixos-cinnamon/cinnamon/default.nix       |   30 +
 .../cinnamon/disable-docs.patch               |   48 +
 pkgs/desktops/nixos-cinnamon/cjs/default.nix  |   16 +
 pkgs/desktops/nixos-cinnamon/default.nix      |   12 +
 .../nixos-cinnamon/muffin/default.nix         |   18 +
 .../nixos-cinnamon/muffin/disable-docs.patch  |   51 +
 .../desktops/nixos-cinnamon/xapps/default.nix |   31 +
 .../nixos-cinnamon/xapps/py-override.patch    |   32 +
 27 files changed, 11788 insertions(+)
 create mode 100644 pkgs/desktops/cinnamon-old/automount-plugin.patch
 create mode 100644 pkgs/desktops/cinnamon-old/cinnamon-control-center.nix
 create mode 100644 pkgs/desktops/cinnamon-old/cinnamon-desktop.nix
 create mode 100644 pkgs/desktops/cinnamon-old/cinnamon-session.nix
 create mode 100644 pkgs/desktops/cinnamon-old/cinnamon-settings-daemon.nix
 create mode 100644 pkgs/desktops/cinnamon-old/cinnamon-translations.nix
 create mode 100644 pkgs/desktops/cinnamon-old/cjs.nix
 create mode 100644 pkgs/desktops/cinnamon-old/dpms.patch
 create mode 100644 pkgs/desktops/cinnamon-old/gtkdoc.patch
 create mode 100644 pkgs/desktops/cinnamon-old/keyboard.patch
 create mode 100644 pkgs/desktops/cinnamon-old/muffin.nix
 create mode 100644 pkgs/desktops/cinnamon-old/region.patch
 create mode 100644 pkgs/desktops/cinnamon-old/remove-sessionmigration.patch
 create mode 100644 pkgs/desktops/cinnamon-old/systemd-support.patch
 create mode 100644 pkgs/desktops/cinnamon-old/timeout.patch
 create mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon-desktop/default.nix
 create mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon-menus/default.nix
 create mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon-session/default.nix
 create mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon-settings-daemon/default.nix
 create mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon/default.nix
 create mode 100644 pkgs/desktops/nixos-cinnamon/cinnamon/disable-docs.patch
 create mode 100644 pkgs/desktops/nixos-cinnamon/cjs/default.nix
 create mode 100644 pkgs/desktops/nixos-cinnamon/default.nix
 create mode 100644 pkgs/desktops/nixos-cinnamon/muffin/default.nix
 create mode 100644 pkgs/desktops/nixos-cinnamon/muffin/disable-docs.patch
 create mode 100644 pkgs/desktops/nixos-cinnamon/xapps/default.nix
 create mode 100644 pkgs/desktops/nixos-cinnamon/xapps/py-override.patch

[nixlore: this patch is 439069 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/cinnamon-old/automount-plugin.patch b/pkgs/desktops/cinnamon-old/automount-plugin.patch
diff --git a/pkgs/desktops/cinnamon-old/cinnamon-control-center.nix b/pkgs/desktops/cinnamon-old/cinnamon-control-center.nix
diff --git a/pkgs/desktops/cinnamon-old/cinnamon-desktop.nix b/pkgs/desktops/cinnamon-old/cinnamon-desktop.nix
diff --git a/pkgs/desktops/cinnamon-old/cinnamon-session.nix b/pkgs/desktops/cinnamon-old/cinnamon-session.nix
diff --git a/pkgs/desktops/cinnamon-old/cinnamon-settings-daemon.nix b/pkgs/desktops/cinnamon-old/cinnamon-settings-daemon.nix
diff --git a/pkgs/desktops/cinnamon-old/cinnamon-translations.nix b/pkgs/desktops/cinnamon-old/cinnamon-translations.nix
diff --git a/pkgs/desktops/cinnamon-old/cjs.nix b/pkgs/desktops/cinnamon-old/cjs.nix
diff --git a/pkgs/desktops/cinnamon-old/dpms.patch b/pkgs/desktops/cinnamon-old/dpms.patch
diff --git a/pkgs/desktops/cinnamon-old/gtkdoc.patch b/pkgs/desktops/cinnamon-old/gtkdoc.patch
diff --git a/pkgs/desktops/cinnamon-old/keyboard.patch b/pkgs/desktops/cinnamon-old/keyboard.patch
diff --git a/pkgs/desktops/cinnamon-old/muffin.nix b/pkgs/desktops/cinnamon-old/muffin.nix
diff --git a/pkgs/desktops/cinnamon-old/region.patch b/pkgs/desktops/cinnamon-old/region.patch
diff --git a/pkgs/desktops/cinnamon-old/remove-sessionmigration.patch b/pkgs/desktops/cinnamon-old/remove-sessionmigration.patch
diff --git a/pkgs/desktops/cinnamon-old/systemd-support.patch b/pkgs/desktops/cinnamon-old/systemd-support.patch
diff --git a/pkgs/desktops/cinnamon-old/timeout.patch b/pkgs/desktops/cinnamon-old/timeout.patch
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon-desktop/default.nix
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon-menus/default.nix
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon-session/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon-session/default.nix
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon-settings-daemon/default.nix
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon/default.nix b/pkgs/desktops/nixos-cinnamon/cinnamon/default.nix
diff --git a/pkgs/desktops/nixos-cinnamon/cinnamon/disable-docs.patch b/pkgs/desktops/nixos-cinnamon/cinnamon/disable-docs.patch
diff --git a/pkgs/desktops/nixos-cinnamon/cjs/default.nix b/pkgs/desktops/nixos-cinnamon/cjs/default.nix
diff --git a/pkgs/desktops/nixos-cinnamon/default.nix b/pkgs/desktops/nixos-cinnamon/default.nix
diff --git a/pkgs/desktops/nixos-cinnamon/muffin/default.nix b/pkgs/desktops/nixos-cinnamon/muffin/default.nix
diff --git a/pkgs/desktops/nixos-cinnamon/muffin/disable-docs.patch b/pkgs/desktops/nixos-cinnamon/muffin/disable-docs.patch
diff --git a/pkgs/desktops/nixos-cinnamon/xapps/default.nix b/pkgs/desktops/nixos-cinnamon/xapps/default.nix
diff --git a/pkgs/desktops/nixos-cinnamon/xapps/py-override.patch b/pkgs/desktops/nixos-cinnamon/xapps/py-override.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/b5801d5b2b7f3c5385ccd1a7f018a917eb9a36e6.patch
