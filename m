From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] taiga service: start taiga-events-service after taiga-back-service
Date: Fri, 12 May 2017 19:03:17 +0000
Message-ID: <25744.patch.445563d6575d@nixpkgs.nixlore.dev>
In-Reply-To: <25744@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744/commits/445563d6575d7e8cb21768570b837ea3d816dee8
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/taiga.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/taiga.nix b/nixos/modules/services/web-apps/taiga.nix
index 9d935d684879..2e73078668b9 100644
--- a/nixos/modules/services/web-apps/taiga.nix
+++ b/nixos/modules/services/web-apps/taiga.nix
@@ -286,7 +286,7 @@ in
         mkdir -p ${cfg.statePath}
       '';
 
-      systemd.services.taiga = {
+      systemd.services.taiga-back = {
         description = "Taiga Platform Server (Backend)";
 
         wantedBy = [ "multi-user.target" ];
@@ -372,8 +372,8 @@ in
         description = "Taiga Platform Server (Events)";
 
         wantedBy = [ "multi-user.target" ];
-        requires = [ "network-online.target" "rabbitmq.service" ];
-        after = [ "network-online.target" "rabbitmq.service" ];
+        requires = [ "network-online.target" "rabbitmq.service" "taiga-back.service" ];
+        after = [ "network-online.target" "rabbitmq.service" "taiga-back.service" ];
 
         environment.NODE_PATH = "${taiga-events}/lib/node_modules/TaigaIO-Events/";
         serviceConfig = {
