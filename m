From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: fix installation with an immutable /etc
Date: Tue, 29 Dec 2026 11:41:01 +0000
Message-ID: <608894.patch.f1cfc8ee8c60@nixpkgs.nixlore.dev>
In-Reply-To: <608894@nixpkgs.nixlore.dev>
References: <608894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608894/commits/f1cfc8ee8c60b1cf961c51e1ae25cc2fb31867a3
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/etc/machine-id is an empty placeholder until boot, which crashed the
installation. Without a machine-id, bootctl also tries to write an entry
token to the read-only /etc.
---
 .../systemd-boot/systemd-boot-builder.py      | 17 +++++++-----
 nixos/tests/systemd-boot.nix                  | 27 +++++++++++++++++++
 2 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 8b6fb5414265..33672de0a822 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -478,7 +478,7 @@ def get_profiles() -> list[str]:
 def install_bootloader(args: argparse.Namespace) -> None:
     try:
         with open("/etc/machine-id") as machine_file:
-            machine_id = machine_file.readlines()[0].strip()
+            machine_id = machine_file.readline().strip() or None
     except IOError as e:
         if e.errno != errno.ENOENT:
             raise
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
index 24605b6b7eea..e4575272cfd6 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -352,6 +352,33 @@ in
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
