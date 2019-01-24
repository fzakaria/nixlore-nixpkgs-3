From: "Dmitry Lifanov" <dmitry.lifanov@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: add provisioning of pre-configured Grafana with dashboard and datasource
Date: Thu, 24 Jan 2019 22:46:33 +0000
Message-ID: <54561.patch.b3ae33c38445@nixpkgs.nixlore.dev>
In-Reply-To: <54561@nixpkgs.nixlore.dev>
References: <54561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54561/commits/b3ae33c38445a1a6b4a7ae443c0df8a7bd0f79a0
X-GitHub-Login: dlifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 nixos/modules/services/monitoring/grafana.nix | 71 ++++++++++++++++++-
 2 files changed, 75 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2d6b6e9597cf..d8d4cc80d402 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1176,6 +1176,11 @@
     github = "dje4321";
     name = "Dje4321";
   };
+  dlifanov = {
+    email = "dmitriy.lifanov1@gmail.com";
+    github = "dlifanov";
+    name = "Dmitriy Lifanov";
+  };
   dmalikov = {
     email = "malikov.d.y@gmail.com";
     github = "dmalikov";
diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 5fb3e3771221..8befb36a5a87 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -6,9 +6,15 @@ let
   cfg = config.services.grafana;
   opt = options.services.grafana;
 
+  dashboardJson = builtins.toJSON(builtins.fromJSON(cfg.dashboardPastedJson));
+  dashboardFile = pkgs.writeText "dashboard.json" dashboardJson;
+  dashboardConfig = pkgs.writeText "dashboard_conf.yml" cfg.dashboardConfigText;
+  datasourceConfig = pkgs.writeText "datasource_conf.yml" cfg.datasourceConfigText;
+
   envOptions = {
     PATHS_DATA = cfg.dataDir;
     PATHS_PLUGINS = "${cfg.dataDir}/plugins";
+    PATHS_PROVISIONING = "${cfg.dataDir}/provisioning";
     PATHS_LOGS = "${cfg.dataDir}/log";
 
     SERVER_PROTOCOL = cfg.protocol;
@@ -78,6 +84,64 @@ in {
       type = types.str;
     };
 
+    datasourceConfigText = mkOption {
+      type = types.nullOr types.lines;
+      default = null;
+      description = ''
+        Datasource configuration as YAML text. If non-null, this option
+        defines the text that is written to datasource_conf.yml.
+        Avoid two apostrophes in a row inside YAML as empty value
+        or replace to double quote, because it interfere with Nix syntax!
+        Example:
+
+        datasources:
+          - name: Prometheus
+            type: prometheus
+            access: proxy
+            orgId: 1
+            url: http://localhost:9090
+            isDefault:
+            jsonData:
+              graphiteVersion: '1.1'
+            version: 1
+            editable: false
+      '';
+    };
+
+    dashboardPastedJson = mkOption {
+      type = types.nullOr types.lines;
+      default = null;
+      description = ''
+        Dashboard configuration as JSON text. If non-null, this option
+        defines the text that is written to dashboard.json.
+      '';
+    };
+
+    dashboardConfigText = mkOption {
+      type = types.nullOr types.lines;
+      default = null;
+      description = ''
+        Dashboard configuration as YAML text. If non-null, this option
+        defines the text that is written to dashboard_conf.yml.
+        Avoid two apostrophes in a row inside YAML as empty value
+        or replace to double quote, because it interfere with Nix syntax!
+        Example:
+
+        apiVersion: 1
+
+        providers:
+        - name: 'default'
+          orgId: 1
+          folder: ""
+          type: file
+          disableDeletion: false
+          updateIntervalSeconds: 10 #how often Grafana will scan for changed dashboards
+          options:
+            path: /var/lib/grafana/provisioning/dashboards
+      '';
+    };
+
+
     rootUrl = mkOption {
       description = "Full public facing url.";
       default = "%(protocol)s://%(domain)s:%(http_port)s/";
@@ -366,10 +430,15 @@ in {
         User = "grafana";
       };
       preStart = ''
+        mkdir -p ${cfg.dataDir}/provisioning/{dashboards,datasources}
+        cat ${datasourceConfig} > ${cfg.dataDir}/provisioning/datasources/datasource_conf.yml
+        cat ${dashboardConfig} > ${cfg.dataDir}/provisioning/dashboards/dashboard_conf.yml
+        cat ${dashboardFile} > ${cfg.dataDir}/provisioning/dashboards/dashboard.json
         ln -fs ${cfg.package}/share/grafana/conf ${cfg.dataDir}
+        ln -fs ${cfg.package}/share/grafana/public ${cfg.dataDir}
         ln -fs ${cfg.package}/share/grafana/tools ${cfg.dataDir}
       '';
-    };
+  };
 
     users.users.grafana = {
       uid = config.ids.uids.grafana;
