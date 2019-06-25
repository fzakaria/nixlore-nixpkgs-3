From: "zfnmxt" <37446532+zfnmxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/undervolt: fixes ExecStart formatting
Date: Tue, 25 Jun 2019 16:38:16 +0000
Message-ID: <63777.patch.728233bb7061@nixpkgs.nixlore.dev>
In-Reply-To: <63777@nixpkgs.nixlore.dev>
References: <63777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63777/commits/728233bb706135e251e14a52bbd29b13adb00765
X-GitHub-Login: zfnmxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current ExecStart string results in systemd parsing the "Restart=no" option
as part of the ExecStart string, causing the service to fail.
---
 nixos/modules/services/hardware/undervolt.nix | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
index e5ef0601de3c..c39d52faee25 100644
--- a/nixos/modules/services/hardware/undervolt.nix
+++ b/nixos/modules/services/hardware/undervolt.nix
@@ -106,18 +106,19 @@ in {
         #     Core or Cache offsets have no effect. It is not possible to set different offsets for
         #     CPU Core and Cache. The CPU will take the smaller of the two offsets, and apply that to
         #     both CPU and Cache. A warning message will be displayed if you attempt to set different offsets.
-        ExecStart = ''
-          ${pkgs.undervolt}/bin/undervolt \
-            ${optionalString cfg.verbose "--verbose"} \
-            ${optionalString (cfg.coreOffset != null) "--core ${cfg.coreOffset}"} \
-            ${optionalString (cfg.coreOffset != null) "--cache ${cfg.coreOffset}"} \
-            ${optionalString (cfg.gpuOffset != null) "--gpu ${cfg.gpuOffset}"} \
-            ${optionalString (cfg.uncoreOffset != null) "--uncore ${cfg.uncoreOffset}"} \
-            ${optionalString (cfg.analogioOffset != null) "--analogio ${cfg.analogioOffset}"} \
-            ${optionalString (cfg.temp != null) "--temp ${cfg.temp}"} \
-            ${optionalString (cfg.tempAc != null) "--temp-ac ${cfg.tempAc}"} \
-            ${optionalString (cfg.tempBat != null) "--temp-bat ${cfg.tempBat}"}
-        '';
+        ExecStart = concatStringsSep " "
+          [
+            "${pkgs.undervolt}/bin/undervolt"
+            (optionalString cfg.verbose "--verbose")
+            (optionalString (cfg.coreOffset != null) "--core ${cfg.coreOffset}")
+            (optionalString (cfg.coreOffset != null) "--cache ${cfg.coreOffset}")
+            (optionalString (cfg.gpuOffset != null) "--gpu ${cfg.gpuOffset}")
+            (optionalString (cfg.uncoreOffset != null) "--uncore ${cfg.uncoreOffset}")
+            (optionalString (cfg.analogioOffset != null) "--analogio ${cfg.analogioOffset}")
+            (optionalString (cfg.temp != null) "--temp ${cfg.temp}")
+            (optionalString (cfg.tempAc != null) "--temp-ac ${cfg.tempAc}")
+            (optionalString (cfg.tempBat != null) "--temp-bat ${cfg.tempBat}")
+          ];
       };
     };
 
