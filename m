From: "Pavel Goran" <me@pvgoran.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/redmine: add "listen.address" option, rename "port" to "listen.port"
Date: Sat, 11 Apr 2020 15:38:20 +0000
Message-ID: <85003.patch.fc3542dd7662@nixpkgs.nixlore.dev>
In-Reply-To: <85003@nixpkgs.nixlore.dev>
References: <85003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85003/commits/fc3542dd76620711427941ad6c89f59cec0ff79a
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redmine.nix | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 24bc5e6fd9a3..9f1438effa6a 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -71,6 +71,10 @@ let
 in
 
 {
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "redmine" "port" ] [ "services" "redmine" "listen" "port" ])
+  ];
+
   options = {
     services.redmine = {
       enable = mkEnableOption "Redmine";
@@ -94,10 +98,19 @@ in
         description = "Group under which Redmine is ran.";
       };
 
-      port = mkOption {
-        type = types.int;
-        default = 3000;
-        description = "Port on which Redmine is ran.";
+      listen = {
+        address = mkOption {
+          type = types.str;
+          default = "0.0.0.0";
+          example = "127.0.0.1";
+          description = "Address on which the Redmine HTTP server listens.";
+        };
+
+        port = mkOption {
+          type = types.int;
+          default = 3000;
+          description = "Port on which the Redmine HTTP server listens.";
+        };
       };
 
       prefix = mkOption {
@@ -388,7 +401,8 @@ in
         SyslogIdentifier = "redmine";
         TimeoutSec = "300";
         WorkingDirectory = "${cfg.package}/share/redmine";
-        ExecStart="${bundle} exec rails server webrick -e production -p ${toString cfg.port}"
+        ExecStart="${bundle} exec rails server webrick -e production"
+                  + " -b '${cfg.listen.address}' -p ${toString cfg.listen.port}"
                   + " -c '${configRu}' -P '${cfg.stateDir}/redmine.pid'";
       };
 
