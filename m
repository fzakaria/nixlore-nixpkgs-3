From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apache-kafka.service: add `autoStart` option
Date: Mon, 05 Feb 2018 08:37:25 +0000
Message-ID: <34613.patch.9b5ba50e62b7@nixpkgs.nixlore.dev>
In-Reply-To: <34613@nixpkgs.nixlore.dev>
References: <34613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34613/commits/9b5ba50e62b71fd32194a73cd9aaaf26f4e3eb21
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/apache-kafka.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
index 82fa1cc2e7e5..7a20f5c4a783 100644
--- a/nixos/modules/services/misc/apache-kafka.nix
+++ b/nixos/modules/services/misc/apache-kafka.nix
@@ -54,13 +54,13 @@ in {
       default = [ "/tmp/kafka-logs" ];
       type = types.listOf types.path;
     };
-    
+
     zookeeper = mkOption {
       description = "Zookeeper connection string";
       default = "localhost:2181";
       type = types.string;
     };
- 
+
     extraProperties = mkOption {
       description = "Extra properties for server.properties.";
       type = types.nullOr types.lines;
@@ -79,8 +79,8 @@ in {
     log4jProperties = mkOption {
       description = "Kafka log4j property configuration.";
       default = ''
-        log4j.rootLogger=INFO, stdout 
-        
+        log4j.rootLogger=INFO, stdout
+
         log4j.appender.stdout=org.apache.log4j.ConsoleAppender
         log4j.appender.stdout.layout=org.apache.log4j.PatternLayout
         log4j.appender.stdout.layout.ConversionPattern=[%d] %p %m (%c)%n
@@ -118,6 +118,11 @@ in {
       type = types.package;
     };
 
+    autoStart = mkOption {
+      default = true;
+      type = types.bool;
+      description = "Whether the Kafka service should be started automatically.";
+    };
   };
 
   config = mkIf cfg.enable {
@@ -133,7 +138,7 @@ in {
 
     systemd.services.apache-kafka = {
       description = "Apache Kafka Daemon";
-      wantedBy = [ "multi-user.target" ];
+      wantedBy = optional cfg.autoStart "multi-user.target";
       after = [ "network.target" ];
       serviceConfig = {
         ExecStart = ''
