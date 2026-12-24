From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] nixos/tests/systemd-validatefs: init
Date: Thu, 24 Dec 2026 09:06:14 +0000
Message-ID: <606823.patch.cf6ac675406d@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/cf6ac675406d1a16bd9b7fe3d952282e66eae321
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090614.VuNeZZcmk3EHRHkWGEbdG05EFxn0gJkNxFC9L24RcEw@z>

Adds a test that checks that validatefs works both in the initrd and in
the stage 2 boot.

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/systemd-validatefs.nix | 84 ++++++++++++++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 nixos/tests/systemd-validatefs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..aea0962225dc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1903,6 +1903,7 @@ in
   systemd-user-settings = runTest ./systemd-user-settings.nix;
   systemd-user-tmpfiles-rules = runTest ./systemd-user-tmpfiles-rules.nix;
   systemd-userdbd = runTest ./systemd-userdbd.nix;
+  systemd-validatefs = runTest ./systemd-validatefs.nix;
   systemd-varlink = runTest ./systemd-varlink.nix;
   systemtap = handleTest ./systemtap.nix { };
   szurubooru = handleTest ./szurubooru.nix { };
diff --git a/nixos/tests/systemd-validatefs.nix b/nixos/tests/systemd-validatefs.nix
new file mode 100644
index 000000000000..b838057ea1c4
--- /dev/null
+++ b/nixos/tests/systemd-validatefs.nix
@@ -0,0 +1,84 @@
+{ ... }:
+let
+  common =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.attr ];
+
+      virtualisation.emptyDiskImages = [ 64 ];
+      virtualisation.fileSystems = {
+        # Validated in the initrd
+        "/".options = [ "x-systemd.validatefs" ];
+        # Validated in stage 2
+        "/data" = {
+          device = "/dev/vdb";
+          fsType = "ext4";
+          autoFormat = true;
+          options = [ "x-systemd.validatefs" ];
+        };
+      };
+    };
+in
+{
+  name = "systemd-validatefs";
+
+  nodes = {
+    machine = common;
+    initrd_mount_point = common;
+    initrd_gpt = common;
+  };
+
+  testScript = ''
+    def set_constraint(machine, name, value, path):
+        machine.succeed(f"setfattr -n user.validatefs.{name} -v '{value}' {path}")
+
+    def reboot(machine):
+        machine.succeed("sync")
+        machine.shutdown()
+        machine.start()
+
+    def passed(path):
+        machine.wait_for_unit("multi-user.target")
+        machine.succeed(
+            f"journalctl -b -t systemd-validatefs --grep \"File system '{path}' passed validation constraints\""
+        )
+
+    with subtest("file systems without constraints are accepted"):
+        machine.wait_for_unit("multi-user.target")
+        for path in ["/sysroot", "/data"]:
+            machine.succeed(
+                f"journalctl -b -t systemd-validatefs --grep \"File system '{path}' has no validation constraints set\""
+            )
+
+    with subtest("file systems with matching constraints are accepted"):
+        set_constraint(machine, "mount_point", "/", "/")
+        set_constraint(machine, "mount_point", "/data", "/data")
+        reboot(machine)
+        passed("/sysroot")
+        passed("/data")
+
+    # Validation failure triggers FailureAction=reboot-immediate, so each test
+    # needs its own machine.
+
+    with subtest("mismatch is rejected in stage 2"):
+        set_constraint(machine, "mount_point", "/elsewhere", "/data")
+        reboot(machine)
+        machine.wait_for_console_text("supposed to be mounted on one of /elsewhere only, but is mounted on /data")
+        machine.wait_for_shutdown()
+
+    with subtest("mismatch is rejected in the initrd"):
+        initrd_mount_point.wait_for_unit("multi-user.target")
+        set_constraint(initrd_mount_point, "mount_point", "/elsewhere", "/")
+        reboot(initrd_mount_point)
+        initrd_mount_point.wait_for_console_text("supposed to be mounted on one of /elsewhere only, but is mounted on /sysroot")
+        initrd_mount_point.wait_for_shutdown()
+
+    # The disk has no partition table, so any GPT constraint has to fail.
+    with subtest("GPT constraints are checked in the initrd"):
+        initrd_gpt.wait_for_unit("multi-user.target")
+        set_constraint(initrd_gpt, "gpt_label", "root", "/")
+        reboot(initrd_gpt)
+        initrd_gpt.wait_for_console_text("supposed to be on a GPT partition table, but is not")
+        initrd_gpt.wait_for_shutdown()
+  '';
+}
