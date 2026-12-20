From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-boot: don't write the entry token to /etc
Date: Sun, 20 Dec 2026 20:32:11 +0000
Message-ID: <605193.patch.5df6a8465f9d@nixpkgs.nixlore.dev>
In-Reply-To: <605193@nixpkgs.nixlore.dev>
References: <605193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605193/commits/5df6a8465f9d51e667317423560b24f9da02271c
X-GitHub-Login: pranav-sivaraman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without a machine-id, bootctl install saves an entry token in /etc/kernel,
which fails with an immutable /etc.
---
 .../systemd-boot/systemd-boot-builder.py      | 15 +++++++----
 nixos/tests/systemd-boot.nix                  | 27 +++++++++++++++++++
 2 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index a7d361157aeb..33672de0a822 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -507,11 +507,16 @@ def install_bootloader(args: argparse.Namespace) -> None:
         # bootctl uses fopen() with modes "wxe" and fails if the file exists.
         LOADER_CONF.unlink(missing_ok=True)
 
-        run(
-            [f"{SYSTEMD}/bin/bootctl", f"--esp-path={EFI_SYS_MOUNT_POINT}"]
-            + bootctl_flags
-            + ["install"]
-        )
+        with tempfile.TemporaryDirectory() as unused_conf_root:
+            if machine_id is None:
+                # Without a machine-id, bootctl saves an entry token in /etc/kernel,
+                # which fails if /etc is read-only. NixOS does not use the token.
+                os.environ["KERNEL_INSTALL_CONF_ROOT"] = unused_conf_root
+            run(
+                [f"{SYSTEMD}/bin/bootctl", f"--esp-path={EFI_SYS_MOUNT_POINT}"]
+                + bootctl_flags
+                + ["install"]
+            )
     else:
         # Let bootctl compare versions itself. Over Varlink, an already
         # current binary comes back as an io.systemd.System error carrying
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 133f11cf3dae..7d3bd6e41c20 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -359,6 +359,33 @@ in
     }
   );
 
+  # With an immutable /etc, machine-id is empty during the installation.
+  emptyMachineId = runTest (
+    { lib, ... }:
+    {
+      name = "systemd-boot-empty-machine-id";
+      meta.maintainers = with lib.maintainers; [ rvdp ];
+
+      nodes.machine = common;
+
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed("grep '^machine-id ' /boot/loader/entries/nixos-*.conf")
+
+        machine.succeed("touch /tmp/machine-id")
+        machine.succeed("mount --bind /etc /etc")
+        machine.succeed("mount -o remount,bind,ro /etc")
+        machine.succeed("mount --bind /tmp/machine-id /etc/machine-id")
+        machine.succeed("NIXOS_INSTALL_BOOTLOADER=1 /run/current-system/bin/switch-to-configuration boot")
+
+        machine.succeed("grep '^linux ' /boot/loader/entries/nixos-*.conf")
+        machine.fail("grep '^machine-id' /boot/loader/entries/nixos-*.conf")
+      '';
+    }
+  );
+
   # Check that specialisations create corresponding boot entries.
   specialisation = runTest (
     { pkgs, lib, ... }:
