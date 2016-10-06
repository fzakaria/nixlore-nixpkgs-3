From: "System administrator" <root@nixoflukes.home.active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 85/85] openldap: add configDir option
Date: Thu, 06 Oct 2016 05:50:14 +0000
Message-ID: <19284.patch.9a8e0ad86387@nixpkgs.nixlore.dev>
In-Reply-To: <19284@nixpkgs.nixlore.dev>
References: <19284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19284/commits/9a8e0ad8638775e628193ca2b134fb71a7b1c482
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/openldap.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index 9f22aa7c92b2..4659c3265840 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -53,6 +53,12 @@ in
         description = "The database directory.";
       };
 
+      configDir = mkOption {
+        type = types.string;
+        default = "";
+        description = "Use this optional config directory instead of using slapd.conf";
+      };
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
@@ -96,7 +102,7 @@ in
         mkdir -p ${cfg.dataDir}
         chown -R ${cfg.user}:${cfg.group} ${cfg.dataDir}
       '';
-      serviceConfig.ExecStart = "${openldap.out}/libexec/slapd -u ${cfg.user} -g ${cfg.group} -d 0 -h \"${concatStringsSep " " cfg.urlList}\" -f ${configFile}";
+      serviceConfig.ExecStart = "${openldap.out}/libexec/slapd -u ${cfg.user} -g ${cfg.group} -d 0 -h \"${concatStringsSep " " cfg.urlList}\" ${if cfg.configDir == "" then "-f "+configFile else "-F "+cfg.configDir}";
     };
 
     users.extraUsers.openldap =
