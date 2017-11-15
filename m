From: "Graham Christensen" <graham@tumblr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mysql: add extraArguments option for mysqld
Date: Wed, 15 Nov 2017 00:09:49 +0000
Message-ID: <31675.patch.96a85a82653e@nixpkgs.nixlore.dev>
In-Reply-To: <31675@nixpkgs.nixlore.dev>
References: <31675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31675/commits/96a85a82653e7e47e6702b550aed0d83e0a1265a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index c6c463bce7d5..138620634168 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -110,6 +110,15 @@ in
         '';
       };
 
+      extraArguments = mkOption {
+        type = types.listOf types.string;
+        default = [];
+        example = [ "--skip-log-bin" ];
+        description = ''
+          Provide extra arguments to the MySQL daemon startup.
+        '';
+      };
+
       initialDatabases = mkOption {
         default = [];
         description = ''
@@ -267,7 +276,7 @@ in
             chown -R ${cfg.user} /run/mysqld
           '';
 
-        serviceConfig.ExecStart = "${mysql}/bin/mysqld --defaults-extra-file=${myCnf} ${mysqldOptions}";
+        serviceConfig.ExecStart = "${mysql}/bin/mysqld --defaults-extra-file=${myCnf} ${mysqldOptions} ${concatStringsSep " " cfg.extraArguments}";
 
         postStart =
           ''
