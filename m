From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/snapper: apply snapperd hardening to all services
Date: Sat, 19 Dec 2026 23:28:21 +0000
Message-ID: <604851.patch.0750538351d9@nixpkgs.nixlore.dev>
In-Reply-To: <604851@nixpkgs.nixlore.dev>
References: <604851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604851/commits/0750538351d94c4b1c5227944f711f3ba5275a76
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 33 ++++++++++++++++---------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 2dd908169a2f..c848122a3a65 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -249,6 +249,16 @@ in
         "man:snapper(8)"
         "man:snapper-configs(5)"
       ];
+
+      hardening = {
+        CapabilityBoundingSet = "CAP_DAC_OVERRIDE CAP_FOWNER CAP_CHOWN CAP_FSETID CAP_SETFCAP CAP_SYS_ADMIN CAP_SYS_MODULE CAP_IPC_LOCK CAP_SYS_NICE";
+        LockPersonality = true;
+        NoNewPrivileges = false;
+        PrivateNetwork = true;
+        ProtectHostname = true;
+        RestrictAddressFamilies = "AF_UNIX";
+        RestrictRealtime = true;
+      };
     in
     {
       environment = {
@@ -283,24 +293,19 @@ in
         # snapperd resolves ALLOW_USERS and ALLOW_GROUPS when it loads its configs.
         after = [ "nss-user-lookup.target" ];
 
-        serviceConfig = {
+        serviceConfig = hardening // {
           Type = "dbus";
           BusName = "org.opensuse.Snapper";
           ExecStart = "${pkgs.snapper}/bin/snapperd";
-          CapabilityBoundingSet = "CAP_DAC_OVERRIDE CAP_FOWNER CAP_CHOWN CAP_FSETID CAP_SETFCAP CAP_SYS_ADMIN CAP_SYS_MODULE CAP_IPC_LOCK CAP_SYS_NICE";
-          LockPersonality = true;
-          NoNewPrivileges = false;
-          PrivateNetwork = true;
-          ProtectHostname = true;
-          RestrictAddressFamilies = "AF_UNIX";
-          RestrictRealtime = true;
         };
       };
 
       systemd.services.snapper-timeline = {
         description = "Timeline of Snapper Snapshots";
         inherit documentation;
-        serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --timeline";
+        serviceConfig = hardening // {
+          ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --timeline";
+        };
       };
 
       systemd.timers.snapper-timeline = {
@@ -314,7 +319,9 @@ in
       systemd.services.snapper-cleanup = {
         description = "Cleanup of Snapper Snapshots";
         inherit documentation;
-        serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --cleanup";
+        serviceConfig = hardening // {
+          ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --cleanup";
+        };
       };
 
       systemd.timers.snapper-cleanup = {
@@ -328,8 +335,10 @@ in
       systemd.services.snapper-boot = lib.mkIf cfg.snapshotRootOnBoot {
         description = "Take snapper snapshot of root on boot";
         inherit documentation;
-        serviceConfig.ExecStart = "${pkgs.snapper}/bin/snapper --config root create --cleanup-algorithm number --description boot";
-        serviceConfig.Type = "oneshot";
+        serviceConfig = hardening // {
+          Type = "oneshot";
+          ExecStart = "${pkgs.snapper}/bin/snapper --config root create --cleanup-algorithm number --description boot";
+        };
         wantedBy = [ "multi-user.target" ];
         unitConfig.ConditionPathExists = "/etc/snapper/configs/root";
       };
