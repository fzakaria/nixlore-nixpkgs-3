From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/60] nixos/taskserver: Improve service dependencies
Date: Tue, 05 Apr 2016 17:20:55 +0000
Message-ID: <14476.patch.cf46256bbbf5@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/cf46256bbbf559f8cc0c8c9c8a6dd7fdb0af82fd
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using requiredBy is a bad idea for the initialisation units, because
whenever the Taskserver service is restarted the initialisation units
get restarted as well.

Also, make sure taskserver-init.service will be ordered *before*
taskserver.service.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/misc/taskserver/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver/default.nix b/nixos/modules/services/misc/taskserver/default.nix
index e0e94dac48f1..261d4d4d4b0d 100644
--- a/nixos/modules/services/misc/taskserver/default.nix
+++ b/nixos/modules/services/misc/taskserver/default.nix
@@ -395,7 +395,8 @@ in {
       };
 
       systemd.services.taskserver-init = {
-        requiredBy = [ "taskserver.service" ];
+        wantedBy = [ "taskserver.service" ];
+        before = [ "taskserver.service" ];
         description = "Initialize Taskserver Data Directory";
 
         preStart = ''
@@ -449,7 +450,7 @@ in {
     })
     (mkIf needToCreateCA {
       systemd.services.taskserver-ca = {
-        requiredBy = [ "taskserver.service" ];
+        wantedBy = [ "taskserver.service" ];
         after = [ "taskserver-init.service" ];
         before = [ "taskserver.service" ];
         description = "Initialize CA for TaskServer";
