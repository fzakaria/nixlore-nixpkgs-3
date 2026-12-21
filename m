From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] linux/kernel: guard obsolete settings and enable POWER_RESET for GPIO
Date: Mon, 21 Dec 2026 23:11:57 +0000
Message-ID: <605757.patch.4cad783bb0e0@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/4cad783bb0e0c09b587c4bf1e9b9ed5a038b48dc
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stop requesting seven removed symbols on kernels that no longer provide
them. Enable POWER_RESET so the existing GPIO power-off and restart
requests take effect.

Assisted-by: Codex with GPT-6.3-astra
---
 pkgs/os-specific/linux/kernel/common-config.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index b35879bc400f..a0d6d435e9f9 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -170,6 +170,7 @@ let
       SATA_MOBILE_LPM_POLICY = freeform "3";
 
       # GPIO power management
+      POWER_RESET = option yes;
       POWER_RESET_GPIO = option yes;
       POWER_RESET_GPIO_RESTART = option yes;
 
@@ -713,8 +714,8 @@ let
       EXT2_FS_POSIX_ACL = yes;
       EXT2_FS_SECURITY = yes;
 
-      EXT3_FS_POSIX_ACL = option yes;
-      EXT3_FS_SECURITY = option yes;
+      EXT3_FS_POSIX_ACL = whenOlder "6.18" (option yes);
+      EXT3_FS_SECURITY = whenOlder "6.18" (option yes);
 
       EXT4_FS_POSIX_ACL = yes;
       EXT4_FS_SECURITY = yes;
@@ -1057,8 +1058,8 @@ let
       XEN_HAVE_PVMMU = option yes;
       XEN_MCE_LOG = option yes;
       XEN_PVH = option yes;
-      XEN_PVHVM = option yes;
-      XEN_SAVE_RESTORE = option yes;
+      XEN_PVHVM = whenOlder "7.3" (option yes);
+      XEN_SAVE_RESTORE = whenOlder "6.18" (option yes);
 
       # Disabled by default on POWER
       VIRTIO_MENU = yes;
@@ -1134,10 +1135,10 @@ let
       RUNTIME_TESTING_MENU = option no;
     }
     // {
-      CRC32_SELFTEST = option no;
-      CRYPTO_TEST = option no;
+      CRC32_SELFTEST = whenOlder "6.14" (option no);
+      CRYPTO_TEST = whenOlder "6.16" (option no);
       EFI_TEST = option no;
-      GLOB_SELFTEST = option no;
+      GLOB_SELFTEST = whenOlder "7.0" (option no);
       LOCK_TORTURE_TEST = option no;
       MTD_TESTS = option no;
       NOTIFIER_ERROR_INJECTION = option no;
