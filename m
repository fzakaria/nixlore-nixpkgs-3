From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/greetd: start text greeters without waiting for other units
Date: Thu, 31 Dec 2026 13:57:05 +0000
Message-ID: <609838.patch.66dcf57d1db0@nixpkgs.nixlore.dev>
In-Reply-To: <609838@nixpkgs.nixlore.dev>
References: <609838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609838/commits/66dcf57d1db02ebfb56398c69d1bfd5f97da5829
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Type=idle` keeps systemd from printing over a text greeter by delaying
greetd until all start jobs finish, for up to 5 seconds. Hide the status
messages while greetd runs instead, so that the greeter can start right
away.

A graphical greeter or session can crash if it starts before the GPU
driver has replaced simpledrm. So graphical greeters and automatic login
keep the delay, as it makes the crash less likely.
---
 .../services/display-managers/greetd.nix      | 17 ++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/greetd-tuigreet.nix               | 54 +++++++++++++++++++
 pkgs/by-name/gr/greetd/package.nix            |  6 ++-
 4 files changed, 77 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/greetd-tuigreet.nix

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index 89f3ec243fc6..ad09220c9a2e 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -9,6 +9,15 @@ let
   cfg = config.services.greetd;
   tty = "tty1";
   settingsFormat = pkgs.formats.toml { };
+
+  # A graphical greeter or session can crash if it starts before the GPU driver
+  # has replaced simpledrm. The delay of `Type=idle` does not rule that out but
+  # makes it less likely. Automatic login may start a graphical session.
+  startsTextGreeter = cfg.useTextGreeter && !(cfg.settings ? initial_session);
+
+  setShowStatus =
+    mode:
+    ''-${config.systemd.package}/bin/busctl call org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager SetShowStatus s "${mode}"'';
 in
 {
   imports = [
@@ -163,6 +172,14 @@ in
         TTYReset = true;
         TTYVHangup = true;
         TTYVTDisallocate = true;
+      })
+      // (lib.optionalAttrs startsTextGreeter {
+        # Hide systemd's status messages while greetd runs. `Type=idle` would also
+        # keep them off the screen, but it delays the start by up to 5 seconds.
+        Type = "simple";
+        ExecStartPre = [ (setShowStatus "no") ];
+        # Restores the configured mode
+        ExecStopPost = [ (setShowStatus "") ];
       });
 
       # Don't kill a user session when using nixos-rebuild
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e2249d8211a6..5777f5ddcc6a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -819,6 +819,7 @@ in
   graylog = runTest ./graylog.nix;
   greenlight = runTest ./greenlight.nix;
   greetd-no-shadow = runTest ./greetd-no-shadow.nix;
+  greetd-tuigreet = runTest ./greetd-tuigreet.nix;
   grimmory = runTest ./grimmory.nix;
   grist = runTest ./grist.nix;
   grocy = runTest ./grocy.nix;
diff --git a/nixos/tests/greetd-tuigreet.nix b/nixos/tests/greetd-tuigreet.nix
new file mode 100644
index 000000000000..e533ddb9696f
--- /dev/null
+++ b/nixos/tests/greetd-tuigreet.nix
@@ -0,0 +1,54 @@
+{ lib, ... }:
+{
+  name = "greetd-tuigreet";
+  meta.maintainers = with lib.maintainers; [ ilkecan ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.greetd = {
+        enable = true;
+        useTextGreeter = true;
+        settings.default_session.command = lib.getExe pkgs.tuigreet;
+      };
+
+      # The test instrumentation turns status messages off
+      systemd.settings.Manager.ShowStatus = lib.mkForce true;
+
+      # Keeps the boot from finishing until the greeter is on screen
+      systemd.services.slow = {
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig.Type = "oneshot";
+        script = ''
+          until [[ -e /run/finish-boot ]]; do
+            sleep 0.1
+          done
+        '';
+      };
+    };
+
+  testScript = ''
+    def show_status() -> str:
+        return machine.succeed("systemctl show --property ShowStatus --value").strip()
+
+    with subtest("The greeter starts before the boot finishes"):
+        machine.wait_until_tty_matches("1", "Username:")
+        t.assertEqual(machine.get_unit_property("slow.service", "ActiveState"), "activating")
+
+    with subtest("Boot messages do not cover the greeter"):
+        machine.succeed("touch /run/finish-boot")
+        machine.wait_for_unit("graphical.target")
+        tty = machine.get_tty_text("1")
+        t.assertIn("Username:", tty)
+        t.assertNotIn("slow.service", tty)
+        t.assertNotIn("Reached target", tty)
+
+    with subtest("Boot messages are still logged"):
+        machine.succeed("journalctl --boot --grep 'Finished slow.service'")
+
+    with subtest("Status messages are restored when greetd stops"):
+        t.assertEqual(show_status(), "no")
+        machine.succeed("systemctl stop greetd.service")
+        t.assertEqual(show_status(), "yes")
+  '';
+}
diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
index c2dfaf7ac8de..44da48fe9ce9 100644
--- a/pkgs/by-name/gr/greetd/package.nix
+++ b/pkgs/by-name/gr/greetd/package.nix
@@ -6,6 +6,7 @@
   scdoc,
   installShellFiles,
   nix-update-script,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -38,7 +39,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage man/*
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = { inherit (nixosTests) greetd-no-shadow greetd-tuigreet; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Minimal and flexible login manager daemon";
