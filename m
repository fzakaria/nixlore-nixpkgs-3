From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/tests/btrfs-autoscrub: rename to btrfs
Date: Sun, 11 Oct 2026 00:17:30 +0000
Message-ID: <572642.patch.1f60a46a350a@nixpkgs.nixlore.dev>
In-Reply-To: <572642@nixpkgs.nixlore.dev>
References: <572642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572642/commits/1f60a46a350a12f3b89d78632a5016db94c970e8
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is kept separate to allow git to record the renaming operation.
---
 nixos/tests/all-tests.nix       |  2 +-
 nixos/tests/btrfs-autoscrub.nix | 69 --------------------------------
 nixos/tests/btrfs.nix           | 71 +++++++++++++++++++++++++++++++++
 3 files changed, 72 insertions(+), 70 deletions(-)
 delete mode 100644 nixos/tests/btrfs-autoscrub.nix
 create mode 100644 nixos/tests/btrfs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 048bac7fe2ec..5b52fa306344 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -384,7 +384,7 @@ in
   btrbk-doas = runTest ./btrbk-doas.nix;
   btrbk-no-timer = runTest ./btrbk-no-timer.nix;
   btrbk-section-order = runTest ./btrbk-section-order.nix;
-  btrfs-autoscrub = runTest ./btrfs-autoscrub.nix;
+  btrfs = import ./btrfs.nix { inherit pkgs runTest; };
   budgie = runTest ./budgie.nix;
   buildbot = runTest ./buildbot.nix;
   buildkite-agents = runTest ./buildkite-agents.nix;
diff --git a/nixos/tests/btrfs-autoscrub.nix b/nixos/tests/btrfs-autoscrub.nix
deleted file mode 100644
index e7cebda09815..000000000000
--- a/nixos/tests/btrfs-autoscrub.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{ ... }:
-{
-  name = "btrfs-autoscrub";
-
-  nodes.machine =
-    { ... }:
-    {
-      virtualisation.emptyDiskImages = [ 128 ];
-      # test sandbox permissiveness and command line escaping
-      virtualisation.fileSystems."/home/test/btrfs autoscrub test" = {
-        fsType = "btrfs";
-        device = "/dev/vdb";
-        autoFormat = true;
-        options = [ "X-mount.mkdir" ];
-      };
-      services.btrfs.autoScrub = {
-        enable = true;
-        # test that setting the limit works
-        limit = "1G";
-      };
-    };
-
-  testScript = ''
-    def run_scrub(fs):
-      machine.start_job(f"'btrfs-scrub@{fs}.service'")
-      machine.wait_until_fails(f"systemctl --quiet is-active 'btrfs-scrub@{fs}.service'")
-      machine.fail(f"systemctl is-failed 'btrfs-scrub@{fs}.service'")
-      invocation_id = machine.succeed(
-        f"systemctl show --value -p InvocationID 'btrfs-scrub@{fs}.service'"
-      )
-      output = machine.succeed(
-        f"journalctl --no-pager _SYSTEMD_INVOCATION_ID={invocation_id}"
-      )
-      t.assertNotRegex(output, "(?i)warning:|error:")
-
-    start_all()
-    machine.wait_for_unit("multi-user.target")
-
-    fs = "/home/test/btrfs autoscrub test"
-    escaped = r"home-test-btrfs\x20autoscrub\x20test"
-
-    with subtest("Verify that the configured timers and file systems are active"):
-      machine.require_unit_state(f"{escaped}.mount", "active")
-      machine.require_unit_state(f"btrfs-scrub@{escaped}.timer", "active")
-
-    # disable timers (and possible triggered services) to prevent them
-    # from interfering with the tests
-    machine.stop_job(f"'btrfs-scrub@{escaped}.timer'")
-    machine.stop_job(f"'btrfs-scrub@{escaped}.service'")
-
-    with subtest("Verify that scrubbing works"):
-      run_scrub(escaped)
-      result = machine.succeed(f"btrfs scrub status '{fs}'")
-      t.assertRegex(result, r"Status:\s*finished")
-
-    with subtest("Verify that scrubbing causes filesystems to be mounted"):
-      machine.stop_job(f"'{escaped}.mount'")
-      run_scrub(escaped)
-      machine.require_unit_state(f"{escaped}.mount", "active")
-
-    with subtest("Verify that the service can scrub private mountpoints"):
-      machine.succeed(f"chmod 000 '{fs}'")
-      machine.succeed("chmod 000 /home/test")
-      run_scrub(escaped)
-
-    with subtest("Verify that the service can scrub device files directly"):
-      run_scrub("dev-vdb")
-  '';
-}
diff --git a/nixos/tests/btrfs.nix b/nixos/tests/btrfs.nix
new file mode 100644
index 000000000000..74dfb12d5bc1
--- /dev/null
+++ b/nixos/tests/btrfs.nix
@@ -0,0 +1,71 @@
+{ pkgs, runTest }:
+{
+  autoscrub = runTest {
+  name = "btrfs-autoscrub";
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.emptyDiskImages = [ 128 ];
+      # test sandbox permissiveness and command line escaping
+      virtualisation.fileSystems."/home/test/btrfs autoscrub test" = {
+        fsType = "btrfs";
+        device = "/dev/vdb";
+        autoFormat = true;
+        options = [ "X-mount.mkdir" ];
+      };
+      services.btrfs.autoScrub = {
+        enable = true;
+        # test that setting the limit works
+        limit = "1G";
+      };
+    };
+
+  testScript = ''
+    def run_scrub(fs):
+      machine.start_job(f"'btrfs-scrub@{fs}.service'")
+      machine.wait_until_fails(f"systemctl --quiet is-active 'btrfs-scrub@{fs}.service'")
+      machine.fail(f"systemctl is-failed 'btrfs-scrub@{fs}.service'")
+      invocation_id = machine.succeed(
+        f"systemctl show --value -p InvocationID 'btrfs-scrub@{fs}.service'"
+      )
+      output = machine.succeed(
+        f"journalctl --no-pager _SYSTEMD_INVOCATION_ID={invocation_id}"
+      )
+      t.assertNotRegex(output, "(?i)warning:|error:")
+
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+
+    fs = "/home/test/btrfs autoscrub test"
+    escaped = r"home-test-btrfs\x20autoscrub\x20test"
+
+    with subtest("Verify that the configured timers and file systems are active"):
+      machine.require_unit_state(f"{escaped}.mount", "active")
+      machine.require_unit_state(f"btrfs-scrub@{escaped}.timer", "active")
+
+    # disable timers (and possible triggered services) to prevent them
+    # from interfering with the tests
+    machine.stop_job(f"'btrfs-scrub@{escaped}.timer'")
+    machine.stop_job(f"'btrfs-scrub@{escaped}.service'")
+
+    with subtest("Verify that scrubbing works"):
+      run_scrub(escaped)
+      result = machine.succeed(f"btrfs scrub status '{fs}'")
+      t.assertRegex(result, r"Status:\s*finished")
+
+    with subtest("Verify that scrubbing causes filesystems to be mounted"):
+      machine.stop_job(f"'{escaped}.mount'")
+      run_scrub(escaped)
+      machine.require_unit_state(f"{escaped}.mount", "active")
+
+    with subtest("Verify that the service can scrub private mountpoints"):
+      machine.succeed(f"chmod 000 '{fs}'")
+      machine.succeed("chmod 000 /home/test")
+      run_scrub(escaped)
+
+    with subtest("Verify that the service can scrub device files directly"):
+      run_scrub("dev-vdb")
+  '';
+  };
+}
