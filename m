From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kibana: add passwordFile option (#24288)
Date: Sat, 21 Oct 2017 17:44:10 +0000
Message-ID: <30662.patch.268325ee89e1@nixpkgs.nixlore.dev>
In-Reply-To: <30662@nixpkgs.nixlore.dev>
References: <30662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30662/commits/268325ee89e16fb6e0c48a443e91dd0b46807df5
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/kibana.nix | 35 +++++++++++++++++++++---
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/search/kibana.nix b/nixos/modules/services/search/kibana.nix
index 9d7d2d799189..0076d90f78bc 100644
--- a/nixos/modules/services/search/kibana.nix
+++ b/nixos/modules/services/search/kibana.nix
@@ -21,7 +21,7 @@ let
 
       elasticsearch_url = cfg.elasticsearch.url;
       kibana_elasticsearch_username = cfg.elasticsearch.username;
-      kibana_elasticsearch_password = cfg.elasticsearch.password;
+      kibana_elasticsearch_password = "PASSWORD_REPLACED_PRESTART";
       kibana_elasticsearch_cert = cfg.elasticsearch.cert;
       kibana_elasticsearch_key = cfg.elasticsearch.key;
       ca = cfg.elasticsearch.ca;
@@ -53,7 +53,7 @@ let
 
       elasticsearch.url = cfg.elasticsearch.url;
       elasticsearch.username = cfg.elasticsearch.username;
-      elasticsearch.password = cfg.elasticsearch.password;
+      elasticsearch.password = "PASSWORD_REPLACED_PRESTART";
 
       elasticsearch.ssl.certificate = cfg.elasticsearch.cert;
       elasticsearch.ssl.key = cfg.elasticsearch.key;
@@ -115,11 +115,17 @@ in {
       };
 
       password = mkOption {
-        description = "Password for elasticsearch basic auth.";
+        description = "Password for elasticsearch basic auth. Warning: This secret is stored in the world-readable Nix store!";
         default = null;
         type = types.nullOr types.str;
       };
 
+      passwordFile = mkOption {
+        description = "File containing the password for elasticsearch basic auth.";
+        default = null;
+        type = types.nullOr types.path;
+      };
+
       ca = mkOption {
         description = ''
           CA file to auth against elasticsearch.
@@ -182,10 +188,22 @@ in {
     systemd.services.kibana = {
       description = "Kibana Service";
       wantedBy = [ "multi-user.target" ];
+      preStart = let
+        cfgFileRun = "${cfg.dataDir}/config.json";
+      in ''
+        cp -f ${cfgFile} ${cfgFileRun}
+        ${optionalString (cfg.elasticsearch.passwordFile == null) ''
+          sed -e 's,"password":"PASSWORD_REPLACED_PRESTART"\,,,g' -i ${cfgFileRun}
+        ''}
+        ${optionalString (cfg.elasticsearch.passwordFile != null) ''
+          ELASTIC_PASSWORD=$(head -n1 ${cfg.elasticsearch.passwordFile})
+          sed -e "s,PASSWORD_REPLACED_PRESTART,$ELASTIC_PASSWORD,g" -i ${cfgFileRun}
+        ''}
+      '';
       after = [ "network.target" "elasticsearch.service" ];
       environment = { BABEL_CACHE_PATH = "${cfg.dataDir}/.babelcache.json"; };
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/kibana --config ${cfgFile}";
+        ExecStart = "${cfg.package}/bin/kibana --config ${cfg.dataDir}/config.json";
         User = "kibana";
         WorkingDirectory = cfg.dataDir;
       };
@@ -200,5 +218,14 @@ in {
       home = cfg.dataDir;
       createHome = true;
     };
+
+    warnings = optional (cfg.elasticsearch.password != null)
+      ''config.services.kibana.elasticsearch.password will be stored as plaintext in the Nix store. Use config.services.kibana.elasticsearch.passwordFile instead.'';
+
+    services.kibana.elasticsearch.passwordFile = mkIf(cfg.elasticsearch.password != null)
+      (mkDefault (toString (pkgs.writeTextFile {
+        name = "kibana-elasticsearch-password";
+        text = cfg.elasticsearch.password;
+    })));
   };
 }
