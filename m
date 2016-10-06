From: "System administrator" <root@nixoflukes.home.active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Add configDir option to use a slapd.d-config-directory instead of slapd.conf
Date: Thu, 06 Oct 2016 06:44:42 +0000
Message-ID: <19287.patch.9b087eae16b4@nixpkgs.nixlore.dev>
In-Reply-To: <19287@nixpkgs.nixlore.dev>
References: <19287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19287/commits/9b087eae16b4eb56d4d14ba168e2d11adada30cb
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
