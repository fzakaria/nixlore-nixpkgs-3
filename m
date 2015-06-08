From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/hbase: enable thrift
Date: Mon, 08 Jun 2015 11:32:30 +0000
Message-ID: <8225.patch.83b971e1eafe@nixpkgs.nixlore.dev>
In-Reply-To: <8225@nixpkgs.nixlore.dev>
References: <8225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8225/commits/83b971e1eafe93dc7a25e47497883b68a9d414bd
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/hbase.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/nixos/modules/services/databases/hbase.nix b/nixos/modules/services/databases/hbase.nix
index ccfabc9de0b5..2075d44f61a2 100644
--- a/nixos/modules/services/databases/hbase.nix
+++ b/nixos/modules/services/databases/hbase.nix
@@ -15,6 +15,10 @@ let
         <name>hbase.zookeeper.property.dataDir</name>
         <value>${cfg.dataDir}/zookeeper</value>
       </property>
+      <property>
+        <name>hbase.regionserver.thrift.port</name>
+        <value>9090</value>
+      </property>
     </configuration>
   '';
 
@@ -121,6 +125,23 @@ in {
       };
     };
 
+    systemd.services.hbase-thrift = {
+      description = "HBase Thrift Server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "hbase.service" ];
+
+      environment = {
+        JAVA_HOME = "${pkgs.jre}";
+        HBASE_LOG_DIR = cfg.logDir;
+      };
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.package}/bin/hbase --config ${configDir} thrift start -f";
+      };
+    };
+
     users.extraUsers.hbase = {
       description = "HBase Server user";
       group = "hbase";
