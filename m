From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/healthchecks: wrap `healthchecks-manage` with systemd-run
Date: Wed, 23 Dec 2026 01:04:26 +0000
Message-ID: <606231.patch.208322948483@nixpkgs.nixlore.dev>
In-Reply-To: <606231@nixpkgs.nixlore.dev>
References: <606231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606231/commits/20832294848374497d3e4df56ae51291478504bf
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `nixosTests.healthchecks` tests are broken since 2026-12-13 on
  unstable [1]:

  ```
  machine #   File "/nix/store/c0s93g6q0nbmnbc9lkpihfrjjv5h6625-healthchecks-5.0.3/opt/healthchecks/manage.py", line 9, in <module>
  machine #     from django.core.management import execute_from_command_line
  machine # ModuleNotFoundError: No module named 'django'
  ```

  Root cause due to changes introduced by #599597 which strip
  `PYTHONPATH` [2] from security wrappers. Discussed with security team
  and ultimately landed on migrating impl to use `systemd-run` and get
  rid of suid usage here.
* add `pkgs.healthchecks.meta.maintainers` to nixos test metadata

[1] Related: https://hydra.nixos.org/job/nixos/unstable/nixos.tests.healthchecks.x86_64-linux
[2] Related: https://github.com/NixOS/nixpkgs/pull/599597
---
 .../services/web-apps/healthchecks.nix        | 32 +++++++++++++------
 nixos/tests/web-apps/healthchecks.nix         | 19 ++++-------
 2 files changed, 30 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
index ca088ac0d5a1..cdf19bd4a958 100644
--- a/nixos/modules/services/web-apps/healthchecks.nix
+++ b/nixos/modules/services/web-apps/healthchecks.nix
@@ -25,15 +25,29 @@ let
     lib.generators.toKeyValue { } environment
   );
 
-  healthchecksManageScript = pkgs.writeShellScriptBin "healthchecks-manage" ''
-    sudo=exec
-    if [[ "$USER" != "${cfg.user}" ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env --preserve-env=PYTHONPATH'
-    fi
-    export $(cat ${environmentFile} | xargs)
-    ${lib.optionalString (cfg.settingsFile != null) "export $(cat ${cfg.settingsFile} | xargs)"}
-    $sudo ${pkg}/opt/healthchecks/manage.py "$@"
-  '';
+  healthchecksManageScript =
+    let
+      args = lib.escapeShellArgs (
+        [
+          "--uid=${cfg.user}"
+          "--gid=${cfg.group}"
+          "--property=EnvironmentFile=${environmentFile}"
+        ]
+        ++ lib.optional (cfg.settingsFile != null) "--property=EnvironmentFile=${cfg.settingsFile}"
+        ++ [
+          "--property=ReadWritePaths=${cfg.dataDir}"
+          "--pty"
+          "--wait"
+          "--collect"
+          "--service-type=exec"
+          "--"
+          "${lib.getBin pkg}/opt/healthchecks/manage.py"
+        ]
+      );
+    in
+    pkgs.writeShellScriptBin "healthchecks-manage" ''
+      exec ${lib.getExe' config.systemd.package "systemd-run"} ${args} "$@"
+    '';
 in
 {
   options.services.healthchecks = {
diff --git a/nixos/tests/web-apps/healthchecks.nix b/nixos/tests/web-apps/healthchecks.nix
index 2f91cbad4c00..6287aa9ff324 100644
--- a/nixos/tests/web-apps/healthchecks.nix
+++ b/nixos/tests/web-apps/healthchecks.nix
@@ -1,10 +1,7 @@
 { lib, pkgs, ... }:
 {
   name = "healthchecks";
-
-  meta = with lib.maintainers; {
-    maintainers = [ phaer ];
-  };
+  meta.maintainers = pkgs.healthchecks.meta.maintainers ++ [ lib.maintainers.phaer ];
 
   nodes.machine =
     { ... }:
@@ -34,16 +31,14 @@
             "curl -sSfL http://localhost:8000 | grep 'MyUniqueInstance</title>'"
         )
 
-    with subtest("Manage script works"):
-        # "shell" sucommand should succeed, needs python in PATH.
-        t.assertIn(
-          "\nfoo\n",
-          machine.succeed("echo 'print(\"foo\")' | sudo -u healthchecks healthchecks-manage shell")
+    with subtest("healthchecks-manage script subcommands"):
+        machine.succeed(
+            "healthchecks-manage version"
         )
-        # Shouldn't fail if not called by healthchecks user
+
         t.assertIn(
-          "\nfoo\n",
-          machine.succeed("echo 'print(\"foo\")' | healthchecks-manage shell")
+            "foo",
+            machine.succeed("healthchecks-manage shell --no-color --verbosity 0 --command 'print(\"foo\")'")
         )
   '';
 }
