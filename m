From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Implement scsi-link-power-management as a systemd service
Date: Tue, 11 Nov 2014 22:16:48 +0000
Message-ID: <4951.patch.b268d8b5a9b5@nixpkgs.nixlore.dev>
In-Reply-To: <4951@nixpkgs.nixlore.dev>
References: <4951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4951/commits/b268d8b5a9b5cea81a009eb1f045064b625de2e3
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/scsi-link-power-management.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/tasks/scsi-link-power-management.nix b/nixos/modules/tasks/scsi-link-power-management.nix
index a74023dec21a..258a34899a98 100644
--- a/nixos/modules/tasks/scsi-link-power-management.nix
+++ b/nixos/modules/tasks/scsi-link-power-management.nix
@@ -24,14 +24,11 @@ with lib;
 
   config = mkIf (config.powerManagement.scsiLinkPolicy != "") {
 
-    jobs."scsi-link-pm" =
+    systemd.services."scsi-link-pm" =
       { description = "SCSI Link Power Management Policy";
 
-        startOn = "stopped udevtrigger";
-
-        task = true;
-
-        unitConfig.ConditionPathIsReadWrite = "/sys/class/scsi_host";
+        requires = [ "systemd-udev-trigger.service" ];
+        wantedBy = [ "multi-user.target" ];
 
         script = ''
           shopt -s nullglob
@@ -39,6 +36,11 @@ with lib;
             echo ${config.powerManagement.scsiLinkPolicy} > $x
           done
         '';
+
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = "yes";
+        };
       };
 
   };
