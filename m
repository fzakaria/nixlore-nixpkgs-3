From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] default module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:07 +0000
Message-ID: <18526.patch.407be5bf49f8@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/407be5bf49f871245f93c63f005878155231e096
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/amqp/activemq/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
index 261f97617664..e2834038984f 100644
--- a/nixos/modules/services/amqp/activemq/default.nix
+++ b/nixos/modules/services/amqp/activemq/default.nix
@@ -24,13 +24,7 @@ in {
 
   options = {
     services.activemq = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable the Apache ActiveMQ message broker service.
-        '';
-      };
+      enable = mkEnableOption "the Apache ActiveMQ message broker service";
       configurationDir = mkOption {
         default = "${activemq}/conf";
         description = ''
