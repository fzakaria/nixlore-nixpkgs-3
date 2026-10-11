From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/btrfs: harden `btrfs-balance@` systemd service
Date: Sun, 11 Oct 2026 00:17:33 +0000
Message-ID: <572642.patch.69c07b086b30@nixpkgs.nixlore.dev>
In-Reply-To: <572642@nixpkgs.nixlore.dev>
References: <572642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572642/commits/69c07b086b30cfcfa0128045e6bccf97eef18e92
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit also sets `SystemCallErrorNumber` for the `btrfs-scrub@`
service to ease debugging should the sandbox prove to be too strict.
---
 nixos/modules/tasks/filesystems/btrfs.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index f8345773e0de..9ff97971da35 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -331,6 +331,9 @@ in
           "sleep.target"
         ];
 
+        # prevent problems with MemoryDenyWriteExecute
+        environment.PYTHON_JIT = "0";
+
         unitConfig.RequiresMountsFor = "%f";
 
         serviceConfig =
@@ -395,6 +398,37 @@ in
             } %f";
             # if the service is stopped before balance end, cancel it
             ExecStop = "${utils.escapeSystemdExecArg btrfsCancelCmd} %f";
+            # hardening
+            # required for starting/cancelling the balance operation
+            CapabilityBoundingSet = [
+              "CAP_SYS_ADMIN"
+              "CAP_DAC_READ_SEARCH"
+            ];
+            NoNewPrivileges = true;
+            ProtectSystem = "strict";
+            ProtectHome = "tmpfs";
+            # file system to balance needs to be mounted read-write
+            BindPaths = [ "%f" ];
+            PrivateNetwork = true;
+            ProtectHostname = true;
+            ProtectClock = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectKernelLogs = true;
+            ProtectControlGroups = true;
+            RestrictAddressFamilies = "none";
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            PrivateMounts = true;
+            SystemCallFilter = [
+              "@system-service"
+              "~@mount"
+            ];
+            SystemCallArchitectures = "native";
+            SystemCallErrorNumber = "EPERM";
+            # no User= since the balance operation fails when started by a user different from root
           };
       };
 
@@ -527,6 +561,7 @@ in
               "~@mount"
             ];
             SystemCallArchitectures = "native";
+            SystemCallErrorNumber = "EPERM";
             # no ProtectKernelTunables since /sys/fs/btrfs access is required
             # no User= since written files have to be accessible by scrub commands run manually
           };
