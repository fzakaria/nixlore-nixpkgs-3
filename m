From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/snapper: drop explicit local-fs.target requirements
Date: Sat, 19 Dec 2026 23:28:20 +0000
Message-ID: <604851.patch.4884500928d9@nixpkgs.nixlore.dev>
In-Reply-To: <604851@nixpkgs.nixlore.dev>
References: <604851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604851/commits/4884500928d981099ef7bdfdc1dbc78577bbfcba
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd orders services and timers after sysinit.target, which pulls in
local-fs.target.
---
 nixos/modules/services/misc/snapper.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 0f0ba0077c3f..2dd908169a2f 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -300,7 +300,6 @@ in
       systemd.services.snapper-timeline = {
         description = "Timeline of Snapper Snapshots";
         inherit documentation;
-        requires = [ "local-fs.target" ];
         serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --timeline";
       };
 
@@ -322,7 +321,6 @@ in
         description = "Cleanup of Snapper Snapshots";
         inherit documentation;
         wantedBy = [ "timers.target" ];
-        requires = [ "local-fs.target" ];
         timerConfig.OnBootSec = "10m";
         timerConfig.OnUnitActiveSec = cfg.cleanupInterval;
       };
@@ -332,7 +330,6 @@ in
         inherit documentation;
         serviceConfig.ExecStart = "${pkgs.snapper}/bin/snapper --config root create --cleanup-algorithm number --description boot";
         serviceConfig.Type = "oneshot";
-        requires = [ "local-fs.target" ];
         wantedBy = [ "multi-user.target" ];
         unitConfig.ConditionPathExists = "/etc/snapper/configs/root";
       };
