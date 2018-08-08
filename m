From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamviewer service: fix PID file warning
Date: Wed, 08 Aug 2018 21:07:13 +0000
Message-ID: <44764.patch.bc059a1111f4@nixpkgs.nixlore.dev>
In-Reply-To: <44764@nixpkgs.nixlore.dev>
References: <44764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44764/commits/bc059a1111f49e370840535d4b2161e8ccbffe7d
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teamviewer startup script doesn't support changing of PIDFile, it manages it's PIDFile in `/var/run/teamviewerd.pid`. This confuses systemd (services claims to be started but it haven't created `/run/teamviewerd.pid`). Systemd fixes this on it's own by creating second PID file in `/run/teamviewerd.pid`.

If someone wants to patch teamviewer startup scripts instead - we warned, it's a mess not worth bothering...

Fixes https://github.com/NixOS/nixpkgs/issues/44307
---
 nixos/modules/services/monitoring/teamviewer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/teamviewer.nix b/nixos/modules/services/monitoring/teamviewer.nix
index dd98ecab828d..98977cbed123 100644
--- a/nixos/modules/services/monitoring/teamviewer.nix
+++ b/nixos/modules/services/monitoring/teamviewer.nix
@@ -33,8 +33,8 @@ in
 
       serviceConfig = {
         Type = "forking";
-        ExecStart = "${pkgs.teamviewer}/bin/teamviewerd -d";
-        PIDFile = "/run/teamviewerd.pid";
+        ExecStart = "${pkgs.teamviewer}/bin/teamviewerd daemon start";
+        GuessMainPID = true;
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "on-abort";
         StartLimitInterval = "60";
