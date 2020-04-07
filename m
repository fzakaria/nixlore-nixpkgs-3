From: "Maxine E. Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault: disable_mlock option
Date: Tue, 07 Apr 2020 12:54:35 +0000
Message-ID: <84601.patch.caf8206b5003@nixpkgs.nixlore.dev>
In-Reply-To: <84601@nixpkgs.nixlore.dev>
References: <84601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84601/commits/caf8206b5003aa48488dc469a0da66f0d1abfb4d
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since setcap is only necessary if disable_mlock is not enabled, now
we're only setting it with that option set to false.
See https://www.vaultproject.io/docs/configuration/#disable_mlock
---
 nixos/modules/services/security/vault.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
index 6a8a3a93327e..d237bb0fc5f7 100644
--- a/nixos/modules/services/security/vault.nix
+++ b/nixos/modules/services/security/vault.nix
@@ -25,6 +25,9 @@ let
           ${cfg.telemetryConfig}
         }
       ''}
+    ${optionalString (cfg.disableMlock == true) ''
+    disable_mlock = true
+      ''}
     ${cfg.extraConfig}
   '';
 in
@@ -93,6 +96,12 @@ in
         description = "Telemetry configuration";
       };
 
+      disableMlock = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Disables the server from executing the mlock syscall.";
+      };
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
@@ -140,7 +149,11 @@ in
         PrivateTmp = true;
         ProtectSystem = "full";
         ProtectHome = "read-only";
-        AmbientCapabilities = "cap_ipc_lock";
+        AmbientCapabilities =
+          if cfg.disableMlock == false then
+            "cap_ipc_lock"
+          else 
+            "";
         NoNewPrivileges = true;
         KillSignal = "SIGINT";
         TimeoutStopSec = "30s";
@@ -151,6 +164,7 @@ in
 
       unitConfig.RequiresMountsFor = optional (cfg.storagePath != null) cfg.storagePath;
     };
+
   };
 
 }
