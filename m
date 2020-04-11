From: "Pavel Goran" <me@pvgoran.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/redmine: add "server" option
Date: Sat, 11 Apr 2020 15:38:21 +0000
Message-ID: <85003.patch.08c2f247b541@nixpkgs.nixlore.dev>
In-Reply-To: <85003@nixpkgs.nixlore.dev>
References: <85003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85003/commits/08c2f247b541f9e05a2e9efddd07168b5e42994c
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option allows to choose which Ruby HTTP server runs Redmine: WEBrick or Puma.
---
 nixos/modules/services/misc/redmine.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 9f1438effa6a..630d96a72f53 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -44,7 +44,7 @@ let
 
     require '${cfg.stateDir}/config/environment'
     Redmine::Utils::relative_url_root = '${cfg.prefix}'
-    ${optionalString (!cfg.serverAccessLog) ''
+    ${optionalString (cfg.server == "webrick" && !cfg.serverAccessLog) ''
       WEBrick::Config::HTTP[:AccessLog] = [ ]
     ''}
     map '${cfg.prefix}' do
@@ -98,6 +98,12 @@ in
         description = "Group under which Redmine is ran.";
       };
 
+      server = mkOption {
+        type = types.enum [ "webrick" "puma" ];
+        default = "webrick";
+        description = "Ruby HTTP server which runs Redmine.";
+      };
+
       listen = {
         address = mkOption {
           type = types.str;
@@ -401,9 +407,15 @@ in
         SyslogIdentifier = "redmine";
         TimeoutSec = "300";
         WorkingDirectory = "${cfg.package}/share/redmine";
+      } // optionalAttrs (cfg.server == "webrick") {
         ExecStart="${bundle} exec rails server webrick -e production"
                   + " -b '${cfg.listen.address}' -p ${toString cfg.listen.port}"
                   + " -c '${configRu}' -P '${cfg.stateDir}/redmine.pid'";
+      } // optionalAttrs (cfg.server == "puma") {
+        ExecStart="${bundle} exec puma -e production"
+                  + " -b 'tcp://${cfg.listen.address}:${toString cfg.listen.port}'"
+                  + (optionalString cfg.serverAccessLog " -v")
+                  + " '${configRu}'";
       };
 
     };
