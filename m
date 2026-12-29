From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-boot: write EFI boot entries with the real partition
Date: Tue, 29 Dec 2026 21:01:21 +0000
Message-ID: <609109.patch.e1f483dc7c48@nixpkgs.nixlore.dev>
In-Reply-To: <609109@nixpkgs.nixlore.dev>
References: <609109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609109/commits/e1f483dc7c48b33a4dfd489aa865c3587a74c5d4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
(cherry picked from commit 739034ab22c0a081f719875810bbab05f10f692f)
---
 .../systemd-boot/systemd-boot-builder.py      | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 8b6fb5414265..0dacb92d9a4e 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -247,15 +247,9 @@ def bootctl_varlink_call(method: str, parameters: dict[str, Any]) -> dict[str, A
     # Spawn bootctl as a Varlink server on stdio, mirroring what varlinkctl
     # does when given an executable path. We cannot talk to a running
     # systemd-bootctl.socket because that would use bootctl from the booted
-    # system rather than the closure we are switching to, does not let us set
-    # SYSTEMD_ESP_PATH/SYSTEMD_XBOOTLDR_PATH, and is unavailable inside
-    # nixos-enter anyway.
-    env = os.environ | {
-        "SYSTEMD_VARLINK_LISTEN": "-",
-        "SYSTEMD_ESP_PATH": str(EFI_SYS_MOUNT_POINT),
-    }
-    if BOOT_MOUNT_POINT != EFI_SYS_MOUNT_POINT:
-        env["SYSTEMD_XBOOTLDR_PATH"] = str(BOOT_MOUNT_POINT)
+    # system rather than the closure we are switching to, and is unavailable
+    # inside nixos-enter anyway.
+    env = os.environ | {"SYSTEMD_VARLINK_LISTEN": "-"}
 
     proc = subprocess.Popen(
         [f"{SYSTEMD}/bin/bootctl"],
@@ -516,7 +510,12 @@ def install_bootloader(args: argparse.Namespace) -> None:
         # Let bootctl compare versions itself. Over Varlink, an already
         # current binary comes back as an io.systemd.System error carrying
         # ESTALE, which we can tell apart from real failures.
-        params: dict[str, Any] = {"operation": "update"}
+        params: dict[str, Any] = {
+            "operation": "update",
+            "espPath": str(EFI_SYS_MOUNT_POINT),
+        }
+        if BOOT_MOUNT_POINT != EFI_SYS_MOUNT_POINT:
+            params["xbootldrPath"] = str(BOOT_MOUNT_POINT)
         if not CAN_TOUCH_EFI_VARIABLES:
             params["touchVariables"] = False
         if GRACEFUL:
