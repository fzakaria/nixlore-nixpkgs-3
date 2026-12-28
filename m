From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ddccontrol: only grant access to the i2c buses of displays
Date: Mon, 28 Dec 2026 22:33:12 +0000
Message-ID: <608695.patch.7a92d40fcdea@nixpkgs.nixlore.dev>
In-Reply-To: <608695@nixpkgs.nixlore.dev>
References: <608695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608695/commits/7a92d40fcdea33604494cdc1456f4dfa1b6b41ce
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ddccontrol and ddcutil-service only control monitors, so they do not
need access to every i2c bus.

Drop the advice to join the i2c group. The module no longer creates it,
and users who are logged in locally get access without it.
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 ++--
 nixos/modules/services/hardware/ddccontrol.nix    | 9 ++-------
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 53a73febfe01..6f284c648b14 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -62,8 +62,8 @@
 
 - [`services.userborn`](#opt-services.userborn.enable) now stores `previous-userborn.json` in [`services.userborn.passwordFilesLocation`](#opt-services.userborn.passwordFilesLocation) instead of `/var/lib/userborn`. This avoids a shutdown ordering cycle when `/var` or `/var/lib` is a separate mount. With [`users.mutableUsers`](#opt-users.mutableUsers) enabled, move the file to the new location before switching, otherwise users removed from the configuration in that same switch are not disabled. `/var/lib/userborn` can be deleted afterwards. On systems that migrated from `update-users-groups.pl`, the legacy state import runs once more unless `/var/lib/nixos/uid-map` is removed first.
 
-- `programs.dux-shell` no longer opens every i2c bus, which can include the SMBus of the memory modules.
-  It now only opens the buses of PCI graphics cards through [](#opt-hardware.i2c.displays.enable).
+- `programs.dux-shell` and `services.ddccontrol` no longer open every i2c bus, which can include the SMBus of the memory modules.
+  They now only open the buses of PCI graphics cards through [](#opt-hardware.i2c.displays.enable).
   If you need access through the `i2c` group, for example over SSH, or use a DisplayLink adapter, set `hardware.i2c.enable = true`.
   If you previously set `hardware.i2c.enable = false` to stop `programs.dux-shell` from opening the buses, set `hardware.i2c.displays.enable = false` instead.
 
diff --git a/nixos/modules/services/hardware/ddccontrol.nix b/nixos/modules/services/hardware/ddccontrol.nix
index 36070bb92477..b16925bb96db 100644
--- a/nixos/modules/services/hardware/ddccontrol.nix
+++ b/nixos/modules/services/hardware/ddccontrol.nix
@@ -19,9 +19,7 @@ in
       enable = lib.mkEnableOption ''
         ddccontrol for controlling displays.
 
-        This [enables `hardware.i2c`](#opt-hardware.i2c.enable), so note to add
-        yourself to [`hardware.i2c.group`](#opt-hardware.i2c.group).
-      '';
+        This enables [](#opt-hardware.i2c.displays.enable)'';
       package =
         lib.mkPackageOption pkgs
           "package with which to control brightness; added also to [services.dbus.packages](#opt-services.dbus.packages)."
@@ -41,10 +39,7 @@ in
     boot.extraModulePackages = [
       config.boot.kernelPackages.ddcci-driver
     ];
-    # Load the i2c-dev module
-    hardware.i2c = {
-      enable = true;
-    };
+    hardware.i2c.displays.enable = true;
 
     environment.systemPackages = [
       cfg.package
