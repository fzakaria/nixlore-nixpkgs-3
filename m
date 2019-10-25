From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: Refactor to use phpFpm settings instead of extraConfig
Date: Fri, 25 Oct 2019 18:32:11 +0000
Message-ID: <71997.patch.dc8b40a5a071@nixpkgs.nixlore.dev>
In-Reply-To: <71997@nixpkgs.nixlore.dev>
References: <71997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71997/commits/dc8b40a5a071ba46cec0ae848675859edcbe2b57
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/matomo.nix | 40 ++++++++++------------
 1 file changed, 18 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 1e34aff8d171..6408c7556775 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -72,19 +72,16 @@ in {
       };
 
       phpfpmProcessManagerConfig = mkOption {
-        type = types.str;
-        default = ''
-          ; default phpfpm process manager settings
-          pm = dynamic
-          pm.max_children = 75
-          pm.start_servers = 10
-          pm.min_spare_servers = 5
-          pm.max_spare_servers = 20
-          pm.max_requests = 500
-
-          ; log worker's stdout, but this has a performance hit
-          catch_workers_output = yes
-        '';
+        type = with types; attrsOf (oneOf [ str int bool ]);
+        default = {
+          "pm" = "dynamic";
+          "pm.max_children" = 75;
+          "pm.start_servers" = 10;
+          "pm.min_spare_servers" = 5;
+          "pm.max_spare_servers" = 20;
+          "pm.max_requests" = 500;
+          "catch_workers_output" = "yes";
+        };
         description = ''
           Settings for phpfpm's process manager. You might need to change this depending on the load for Matomo.
         '';
@@ -233,15 +230,14 @@ in {
       else if (cfg.webServerUser != null) then cfg.webServerUser else "";
     in {
       ${pool} = {
-        listen = phpSocket;
-        extraConfig = ''
-          listen.owner = ${socketOwner}
-          listen.group = root
-          listen.mode = 0600
-          user = ${user}
-          env[PIWIK_USER_PATH] = ${dataDir}
-          ${cfg.phpfpmProcessManagerConfig}
-        '';
+        settings = {
+          "listen" = "phpSocket;";
+          "listen.owner" = "${socketOwner}";
+          "listen.group" = "root";
+          "listen.mode" = "0600";
+          "user" = "${user}";
+          "env[PIWIK_USER_PATH]" = "${dataDir}";
+        } // cfg.phpfpmProcessManagerConfig;
       };
     };
 
