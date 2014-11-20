From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] OpenTSDB should create its schema on start up
Date: Thu, 20 Nov 2014 15:07:07 +0000
Message-ID: <5064.patch.9964b994e285@nixpkgs.nixlore.dev>
In-Reply-To: <5064@nixpkgs.nixlore.dev>
References: <5064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5064/commits/9964b994e28529358a72035bb5d4afb9a68d34a4
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/opentsdb.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/databases/opentsdb.nix b/nixos/modules/services/databases/opentsdb.nix
index dce2d1936418..fc037b58c0e0 100644
--- a/nixos/modules/services/databases/opentsdb.nix
+++ b/nixos/modules/services/databases/opentsdb.nix
@@ -74,6 +74,11 @@ in {
       environment.JAVA_HOME = "${pkgs.jre}";
       path = [ pkgs.gnuplot ];
 
+      preStart =
+        ''
+        COMPRESSION=NONE HBASE_HOME=${config.services.hbase.package} ${cfg.package}/share/opentsdb/tools/create_table.sh
+        '';
+
       serviceConfig = {
         PermissionsStartOnly = true;
         User = cfg.user;
