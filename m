From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/userborn: keep previous-userborn.json in passwordFilesLocation
Date: Sat, 21 Nov 2026 12:05:35 +0000
Message-ID: <591255.patch.06b673ffc4b7@nixpkgs.nixlore.dev>
In-Reply-To: <591255@nixpkgs.nixlore.dev>
References: <591255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591255/commits/06b673ffc4b79e617ea839200989d88d321e8c90
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

userborn is ordered before systemd-tmpfiles-setup-dev.service, which
is ordered before local-fs-pre.target. StateDirectory=userborn implies
RequiresMountsFor=/var/lib/userborn, so with /var or /var/lib on a
separate mount, userborn is also ordered after that mount. Mounts are
ordered after local-fs-pre.target, so this creates a loop:

  var.mount
    after local-fs-pre.target
    after systemd-tmpfiles-setup-dev.service
    after userborn.service
    after var.mount

Instead, store the previous config next to the password files, and use
it as the marker for the one-time legacy import.
---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/services/system/userborn.nix    |  5 ++---
 nixos/tests/userborn-migration.nix            |  6 +++---
 .../us/userborn-import-legacy/src/main.rs     | 19 ++++++++-----------
 4 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index ef7f58096dcb..845ac5b53f7f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -54,6 +54,8 @@
 
 - `bootvine` was updated to 0.5.0. It now draws with the colours of the terminal it runs on: the keys under `colors` in [](#opt-services.bootvine.settings) take terminal palette indices such as `11`, and `console-palette` was removed. Set the colours themselves with [](#opt-console.colors) or [](#opt-services.kmscon.config). The settings are now written to {file}`/etc/bootvine.toml`, and the units come from the package. `nix run nixpkgs#bootvine -- defaults --format nix` prints every key with its default.
 
+- [`services.userborn`](#opt-services.userborn.enable) now stores `previous-userborn.json` in [`services.userborn.passwordFilesLocation`](#opt-services.userborn.passwordFilesLocation) instead of `/var/lib/userborn`. This avoids a shutdown ordering cycle when `/var` or `/var/lib` is a separate mount. With [`users.mutableUsers`](#opt-users.mutableUsers) enabled, move the file to the new location before switching, otherwise users removed from the configuration in that same switch are not disabled. `/var/lib/userborn` can be deleted afterwards. On systems that migrated from `update-users-groups.pl`, the legacy state import runs once more unless `/var/lib/nixos/uid-map` is removed first.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 74ea7ea3c79b..507da302a01d 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -53,7 +53,7 @@ let
         mkdir -p $out
         userborn ${userbornConfigJson} $out
       '';
-  previousConfigPath = "/var/lib/userborn/previous-userborn.json";
+  previousConfigPath = "${cfg.passwordFilesLocation}/previous-userborn.json";
 
   immutableEtc = config.system.etc.overlay.enable && !config.system.etc.overlay.mutable;
   # The files live outside /etc and need to be linked or bind-mounted there.
@@ -191,7 +191,7 @@ in
           DefaultDependencies = false;
           ConditionPathExists = [
             "/var/lib/nixos/uid-map"
-            "!/var/lib/userborn"
+            "!${previousConfigPath}"
           ];
         };
         serviceConfig = {
@@ -236,7 +236,6 @@ in
           Type = "oneshot";
           RemainAfterExit = true;
           TimeoutSec = "90s";
-          StateDirectory = "userborn";
 
           ExecStart = "${lib.getExe cfg.package} ${userbornConfigJson} ${cfg.passwordFilesLocation}";
 
diff --git a/nixos/tests/userborn-migration.nix b/nixos/tests/userborn-migration.nix
index af41e561f33a..ff90d20d3cbc 100644
--- a/nixos/tests/userborn-migration.nix
+++ b/nixos/tests/userborn-migration.nix
@@ -95,10 +95,10 @@
           )
 
       with subtest("userborn: legacy state is imported"):
-          # The import only runs while userborn's state directory is absent.
-          machine.fail("test -e /var/lib/userborn")
+          # The import only runs while the previous config is absent.
+          machine.fail("test -e /etc/previous-userborn.json")
           switch("userborn")
-          machine.succeed("test -d /var/lib/userborn")
+          machine.succeed("test -e /etc/previous-userborn.json")
 
           # ghost must be a locked stub with its original uid.
           ghost_passwd = machine.succeed("getent passwd ghost").strip()
diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
index b06cda770c14..7dbf3f427264 100644
--- a/pkgs/by-name/us/userborn-import-legacy/src/main.rs
+++ b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
@@ -6,9 +6,9 @@
 //! locked stub for every recorded name without a live entry, so the id is
 //! neither reassigned nor lost if the name is later re-added.
 //!
-//! Runs once: the unit is skipped when `/var/lib/userborn` already exists,
-//! which userborn creates on its first run. Will be removed once the perl
-//! implementation is gone.
+//! Runs once: on success it writes `previous-userborn.json` into the target
+//! directory, also with immutable users, and the unit is skipped while that
+//! file exists. Will be removed once the perl implementation is gone.
 
 use std::collections::{BTreeMap, HashMap, HashSet};
 use std::fs::{self, File, OpenOptions};
@@ -20,7 +20,6 @@ use std::process::ExitCode;
 use anyhow::{Context, Result, bail};
 
 const LEGACY: &str = "/var/lib/nixos";
-const USERBORN_STATE: &str = "/var/lib/userborn";
 const PREVIOUS_NAME: &str = "previous-userborn.json";
 
 fn main() -> ExitCode {
@@ -87,11 +86,9 @@ fn run() -> Result<()> {
     import_ids(&args)?;
     import_subids(&args)?;
 
-    // Creating userborn's state directory marks the import as done. Only
-    // create it after a successful import so failed runs are retried on
-    // the next boot.
-    create_dir_recursive(Path::new(USERBORN_STATE), 0o755)?;
-    synthesise_previous_config()?;
+    // The previous config marks the import as done. Only write it after a
+    // successful import so failed runs are retried on the next boot.
+    synthesise_previous_config(&args.directory)?;
     Ok(())
 }
 
@@ -329,8 +326,8 @@ fn seed_subid_file(path: &Path, auto_map: &BTreeMap<String, u32>) -> Result<()>
 /// dropped in the same switch would be treated as imperative and left
 /// enabled. Translate the perl script's declarative-{users,groups} into
 /// the minimal JSON userborn expects so its first run behaves correctly.
-fn synthesise_previous_config() -> Result<()> {
-    let previous = Path::new(USERBORN_STATE).join(PREVIOUS_NAME);
+fn synthesise_previous_config(directory: &Path) -> Result<()> {
+    let previous = directory.join(PREVIOUS_NAME);
     if previous.exists() {
         // Unreachable via the unit's ConditionPathExists, but never clobber
         // a real previous config.
