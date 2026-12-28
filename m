From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/dux-shell: only grant access to the i2c buses of displays
Date: Mon, 28 Dec 2026 22:33:11 +0000
Message-ID: <608695.patch.91e53cb9654a@nixpkgs.nixlore.dev>
In-Reply-To: <608695@nixpkgs.nixlore.dev>
References: <608695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608695/commits/91e53cb9654a06e4bdda967f101e58c1152cc110
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dux Shell uses i2c only to control the brightness of external monitors,
so it does not need access to every i2c bus.
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 5 +++++
 nixos/modules/programs/wayland/dux-shell.nix      | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 7fa59c511a97..53a73febfe01 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -62,6 +62,11 @@
 
 - [`services.userborn`](#opt-services.userborn.enable) now stores `previous-userborn.json` in [`services.userborn.passwordFilesLocation`](#opt-services.userborn.passwordFilesLocation) instead of `/var/lib/userborn`. This avoids a shutdown ordering cycle when `/var` or `/var/lib` is a separate mount. With [`users.mutableUsers`](#opt-users.mutableUsers) enabled, move the file to the new location before switching, otherwise users removed from the configuration in that same switch are not disabled. `/var/lib/userborn` can be deleted afterwards. On systems that migrated from `update-users-groups.pl`, the legacy state import runs once more unless `/var/lib/nixos/uid-map` is removed first.
 
+- `programs.dux-shell` no longer opens every i2c bus, which can include the SMBus of the memory modules.
+  It now only opens the buses of PCI graphics cards through [](#opt-hardware.i2c.displays.enable).
+  If you need access through the `i2c` group, for example over SSH, or use a DisplayLink adapter, set `hardware.i2c.enable = true`.
+  If you previously set `hardware.i2c.enable = false` to stop `programs.dux-shell` from opening the buses, set `hardware.i2c.displays.enable = false` instead.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `webdav` has updated to v6 with breaking configuration changes. Please view the [release notes](https://github.com/hacdias/webdav/releases/tag/v6.0.0).
diff --git a/nixos/modules/programs/wayland/dux-shell.nix b/nixos/modules/programs/wayland/dux-shell.nix
index 6b1f42242cea..5b4d7c011216 100644
--- a/nixos/modules/programs/wayland/dux-shell.nix
+++ b/nixos/modules/programs/wayland/dux-shell.nix
@@ -167,7 +167,7 @@ in
         );
 
     services.accounts-daemon.enable = lib.mkDefault true;
-    hardware.i2c.enable = lib.mkDefault true;
+    hardware.i2c.displays.enable = lib.mkDefault true;
     hardware.graphics.enable = lib.mkDefault true;
   };
 
