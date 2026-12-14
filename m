From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(switch-to-configuration-ng): switch user units after system units
Date: Mon, 14 Dec 2026 06:12:47 +0000
Message-ID: <602204.patch.409380ac27f7@nixpkgs.nixlore.dev>
In-Reply-To: <602204@nixpkgs.nixlore.dev>
References: <602204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602204/commits/409380ac27f71c68c50ca95aa56a4a84ecaa888e
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User units were restarted before `sysinit-reactivation.target`, so a user service that runs a program from `/run/wrappers` started while the old wrappers were still in place.

Now we switch user units after the system units are reloaded, restarted and started.

Fixes #597643 as `gamemoded` no longer keeps the old helper paths.

Assisted-By: Claude Code Opus 5.5
---
 ...-happens-during-a-system-switch.chapter.md |   2 +-
 nixos/tests/switch-test.nix                   |  31 +++++
 .../sw/switch-to-configuration-ng/src/main.rs | 127 +++++++++---------
 3 files changed, 97 insertions(+), 63 deletions(-)

diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
index 2aedb08e2a97..7a35d1e9b51a 100644
--- a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
+++ b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
@@ -36,11 +36,11 @@ of actions is always the same:
 - Restart systemd if needed (`systemd daemon-reexec`)
 - Forget about the failed state of units (`systemctl reset-failed`)
 - Reload systemd (`systemctl daemon-reload`)
-- Reload systemd user instances (`systemctl --user daemon-reload`)
 - Reactivate sysinit (`systemctl restart sysinit-reactivation.target`)
 - Reload units (`systemctl reload`)
 - Restart units (`systemctl restart`)
 - Start units (`systemctl start`)
+- Switch systemd user instances (stop, reload, restart and start the changed user units of each logged-in user)
 - Inspect what changed during these actions and print units that failed and
   that were newly started
 
diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 0b3888ef779c..885849d4f201 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -73,6 +73,26 @@ let
     exec ${lib.getExe' pkgs.coreutils "cat"} <&3 >/dev/null
   '';
 
+  userServiceReadingSystemServiceAt = generation: {
+    systemd.services.publish-generation = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+      script = "echo ${generation} > /run/published-generation";
+    };
+    systemd.user.services.read-generation = {
+      wantedBy = [ "default.target" ];
+      restartTriggers = [ generation ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        ExecStart = "${lib.getExe' pkgs.coreutils "cp"} /run/published-generation %t/read-generation";
+      };
+    };
+  };
+
 in
 {
   name = "switch-test-${part}";
@@ -758,6 +778,9 @@ in
               systemd.user.services.usertest.serviceConfig.ExecStart = lib.mkForce "${pkgs.coreutils}/bin/false";
             };
 
+            userServiceReadingFirstGeneration.configuration = userServiceReadingSystemServiceAt "first";
+            userServiceReadingSecondGeneration.configuration = userServiceReadingSystemServiceAt "second";
+
             # A unit that NixOS defines while a copy already exists in
             # ~/.config/systemd/user (e.g. home-manager). The home copy shadows
             # /etc, so switch-to-configuration must leave it alone.
@@ -1931,6 +1954,14 @@ in
           assert_contains(out, "stopping the following user units: usertest.service")
           machine.fail(f"sudo -u usertest {user_env} systemctl --user is-active usertest.service")
 
+          switch_to_specialisation("${machine}", "userServiceReadingFirstGeneration")
+          out = machine.succeed("cat /run/user/1001/read-generation")
+          assert_contains(out, "first")
+          switch_to_specialisation("${machine}", "userServiceReadingSecondGeneration")
+          out = machine.succeed("cat /run/user/1001/read-generation")
+          assert_contains(out, "second")
+          switch_to_specialisation("${machine}", "")
+
           # Migration from a home-directory manager to NixOS: pre-seed a unit
           # in ~/.config/systemd/user and start it, then switch to a config
           # that defines the same unit in /etc/systemd/user and whose user
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index e242ee56c796..3f6212a924c6 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -2378,68 +2378,6 @@ won't take effect until you reboot the system.
         .remove_match(reloading_token)
         .context("Failed to cleanup systemd Reloading match")?;
 
-    // Reload user units
-    match logind.list_users() {
-        Err(err) => {
-            eprintln!("Unable to list users with logind: {err}");
-            exit_code = 4;
-        }
-        Ok(users) => {
-            for (uid, name, _user_dbus_path) in users {
-                // Derive GID and runtime path from the filesystem instead of querying
-                // logind via D-Bus, which races against logind's async GC of user
-                // objects (list_users snapshot → Properties::get hits UnknownObject).
-                // /run/user/<uid> exists iff the user manager is active (BindsTo= on
-                // user@.service), so stat() is an atomic, race-free liveness check.
-                let runtime_path = PathBuf::from(format!("/run/user/{uid}"));
-                let metadata = match std::fs::metadata(&runtime_path) {
-                    Ok(m) => m,
-                    Err(err) if err.kind() == std::io::ErrorKind::NotFound => {
-                        eprintln!(
-                            "skipping user {name}: {} not found \
-                             (user manager not running)",
-                            runtime_path.display()
-                        );
-                        continue;
-                    }
-                    Err(err) => {
-                        eprintln!(
-                            "warning: failed to stat {} for user {name}; \
-                             skipping: {err}",
-                            runtime_path.display()
-                        );
-                        exit_code = 4;
-                        continue;
-                    }
-                };
-
-                eprintln!("reloading user units for {name}...");
-                let myself = Path::new("/proc/self/exe")
-                    .canonicalize()
-                    .context("Failed to get full path to /proc/self/exe")?;
-
-                log::debug!("Performing user switch for {name}");
-                let status = std::process::Command::new(&myself)
-                    .uid(uid)
-                    .gid(metadata.gid())
-                    .env_clear()
-                    .env("XDG_RUNTIME_DIR", runtime_path)
-                    .env("__NIXOS_SWITCH_TO_CONFIGURATION_PARENT_EXE", &myself)
-                    .env("TOPLEVEL", &toplevel)
-                    .env("OLD_TOPLEVEL", &old_toplevel)
-                    .env("NIXOS_ACTION", Into::<&'static str>::into(action))
-                    .spawn()
-                    .with_context(|| format!("Failed to spawn user activation for {name}"))?
-                    .wait()
-                    .with_context(|| format!("Failed to run user activation for {name}"))?;
-                if !status.success() {
-                    eprintln!("warning: user activation for {name} failed");
-                    exit_code = 4;
-                }
-            }
-        }
-    }
-
     // Restart sysinit-reactivation.target. This target only exists to restart services ordered
     // before sysinit.target. We cannot use X-StopOnReconfiguration to restart sysinit.target
     // because then ALL services of the system would be restarted since all normal services have a
@@ -2594,6 +2532,71 @@ won't take effect until you reboot the system.
         .remove_match(job_removed_token)
         .context("Failed to cleanup systemd job match")?;
 
+    // Switch user units only after all system units are up to date. User units may run
+    // programs provided by system units, such as the security wrappers in /run/wrappers that
+    // suid-sgid-wrappers.service replaces during the sysinit-reactivation.target restart.
+    // See https://github.com/NixOS/nixpkgs/issues/597643
+    match logind.list_users() {
+        Err(err) => {
+            eprintln!("Unable to list users with logind: {err}");
+            exit_code = 4;
+        }
+        Ok(users) => {
+            for (uid, name, _user_dbus_path) in users {
+                // Derive GID and runtime path from the filesystem instead of querying
+                // logind via D-Bus, which races against logind's async GC of user
+                // objects (list_users snapshot → Properties::get hits UnknownObject).
+                // /run/user/<uid> exists iff the user manager is active (BindsTo= on
+                // user@.service), so stat() is an atomic, race-free liveness check.
+                let runtime_path = PathBuf::from(format!("/run/user/{uid}"));
+                let metadata = match std::fs::metadata(&runtime_path) {
+                    Ok(m) => m,
+                    Err(err) if err.kind() == std::io::ErrorKind::NotFound => {
+                        eprintln!(
+                            "skipping user {name}: {} not found \
+                             (user manager not running)",
+                            runtime_path.display()
+                        );
+                        continue;
+                    }
+                    Err(err) => {
+                        eprintln!(
+                            "warning: failed to stat {} for user {name}; \
+                             skipping: {err}",
+                            runtime_path.display()
+                        );
+                        exit_code = 4;
+                        continue;
+                    }
+                };
+
+                eprintln!("reloading user units for {name}...");
+                let myself = Path::new("/proc/self/exe")
+                    .canonicalize()
+                    .context("Failed to get full path to /proc/self/exe")?;
+
+                log::debug!("Performing user switch for {name}");
+                let status = std::process::Command::new(&myself)
+                    .uid(uid)
+                    .gid(metadata.gid())
+                    .env_clear()
+                    .env("XDG_RUNTIME_DIR", runtime_path)
+                    .env("__NIXOS_SWITCH_TO_CONFIGURATION_PARENT_EXE", &myself)
+                    .env("TOPLEVEL", &toplevel)
+                    .env("OLD_TOPLEVEL", &old_toplevel)
+                    .env("NIXOS_ACTION", Into::<&'static str>::into(action))
+                    .spawn()
+                    .with_context(|| format!("Failed to spawn user activation for {name}"))?
+                    .wait()
+                    .with_context(|| format!("Failed to run user activation for {name}"))?;
+                if !status.success() {
+                    eprintln!("warning: user activation for {name} failed");
+                    exit_code = 4;
+                }
+            }
+        }
+    }
+
     // Print failed and new units.
     let mut failed_units = Vec::new();
     let mut new_units = Vec::new();
