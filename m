From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] way-cooler: Remove
Date: Tue, 14 Jan 2020 17:32:50 +0000
Message-ID: <77690.patch.29bb16a9cd00@nixpkgs.nixlore.dev>
In-Reply-To: <77690@nixpkgs.nixlore.dev>
References: <77690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77690/commits/29bb16a9cd00d48949e5a4eec5029c9bb2544d1f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 2020-01-09, way-cooler is officially dead:

    http://way-cooler.org/blog/2020/01/09/way-cooler-post-mortem.html

hence, remove the package and the module.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>

docs/release-notes: remove way-cooler

way-cooler: show warnings about removal

Apply suggestions from code review

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>

way-cooler: add suggestion by @Infinisil
---
 nixos/doc/manual/release-notes/rl-2003.xml    |    6 +
 nixos/modules/hardware/opengl.nix             |    6 +-
 nixos/modules/module-list.nix                 |    1 -
 nixos/modules/programs/way-cooler.nix         |   78 -
 nixos/modules/rename.nix                      |    2 +
 .../window-managers/way-cooler/bar.diff       |   37 -
 .../window-managers/way-cooler/crates-io.nix  | 3004 -----------------
 .../window-managers/way-cooler/default.nix    |  113 -
 .../window-managers/way-cooler/way-cooler.nix |  314 --
 .../window-managers/way-cooler/wc-bg.nix      | 1372 --------
 .../window-managers/way-cooler/wc-grab.nix    |  794 -----
 .../window-managers/way-cooler/wc-lock.nix    | 1479 --------
 .../window-managers/way-cooler/wlc.nix        |   39 -
 pkgs/top-level/all-packages.nix               |    3 +-
 14 files changed, 13 insertions(+), 7235 deletions(-)
 delete mode 100644 nixos/modules/programs/way-cooler.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/bar.diff
 delete mode 100644 pkgs/applications/window-managers/way-cooler/crates-io.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/default.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/way-cooler.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/wc-bg.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/wc-grab.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/wc-lock.nix
 delete mode 100644 pkgs/applications/window-managers/way-cooler/wlc.nix

[nixlore: this patch is 338996 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/programs/way-cooler.nix b/nixos/modules/programs/way-cooler.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
diff --git a/pkgs/applications/window-managers/way-cooler/bar.diff b/pkgs/applications/window-managers/way-cooler/bar.diff
diff --git a/pkgs/applications/window-managers/way-cooler/crates-io.nix b/pkgs/applications/window-managers/way-cooler/crates-io.nix
diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
diff --git a/pkgs/applications/window-managers/way-cooler/way-cooler.nix b/pkgs/applications/window-managers/way-cooler/way-cooler.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wc-bg.nix b/pkgs/applications/window-managers/way-cooler/wc-bg.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wc-grab.nix b/pkgs/applications/window-managers/way-cooler/wc-grab.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wc-lock.nix b/pkgs/applications/window-managers/way-cooler/wc-lock.nix
diff --git a/pkgs/applications/window-managers/way-cooler/wlc.nix b/pkgs/applications/window-managers/way-cooler/wlc.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/29bb16a9cd00d48949e5a4eec5029c9bb2544d1f.patch
