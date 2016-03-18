From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-daemon: allow setting sshPublicHostKey
Date: Fri, 18 Mar 2016 14:16:09 +0000
Message-ID: <14017.patch.bcdf80cb0b3f@nixpkgs.nixlore.dev>
In-Reply-To: <14017@nixpkgs.nixlore.dev>
References: <14017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14017/commits/bcdf80cb0b3fa355de37ae26b586a23cbe3a0664
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 78f0cd18040d..6bd978622ae4 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -341,14 +341,20 @@ in
       { enable = cfg.buildMachines != [];
         text =
           concatMapStrings (machine:
+            let
+              machineSupportedFeatures = concatStringsSep "," (machine.mandatoryFeatures or [] ++ machine.supportedFeatures or []);
+              machineMandatoryFeatures = concatStringsSep "," machine.mandatoryFeatures or [];
+            in
             "${if machine ? sshUser then "${machine.sshUser}@" else ""}${machine.hostName} "
             + machine.system or (concatStringsSep "," machine.systems)
             + " ${machine.sshKey or "-"} ${toString machine.maxJobs or 1} "
             + toString (machine.speedFactor or 1)
             + " "
-            + concatStringsSep "," (machine.mandatoryFeatures or [] ++ machine.supportedFeatures or [])
+            + (if machineSupportedFeatures != "" then machineSupportedFeatures else "-")
             + " "
-            + concatStringsSep "," machine.mandatoryFeatures or []
+            + (if machineMandatoryFeatures != "" then machineMandatoryFeatures else "-")
+            + " "
+            + machine.sshPublicHostKey or "-"
             + "\n"
           ) cfg.buildMachines;
       };
