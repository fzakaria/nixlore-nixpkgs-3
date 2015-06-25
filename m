From: "James Baird" <james@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] Configure datasources for grafana2
Date: Thu, 25 Jun 2015 03:51:03 +0000
Message-ID: <8495.patch.768084886113@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/7680848861135914e42b74d1367b26c2ac95d85c
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/grafana2.nix  | 50 +++++++++++++-
 nixos/modules/services/monitoring/setup.nix   | 68 +++++++++++++++++++
 2 files changed, 117 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/monitoring/setup.nix

diff --git a/nixos/modules/services/monitoring/grafana2.nix b/nixos/modules/services/monitoring/grafana2.nix
index 03fbcd27adfc..0e18ade2cfba 100644
--- a/nixos/modules/services/monitoring/grafana2.nix
+++ b/nixos/modules/services/monitoring/grafana2.nix
@@ -250,6 +250,50 @@ in {
         type = types.enum ["Viewer" "Editor" "Admin"];
       };
     };
+
+    datasource = {
+      name = mkOption {
+        description = "The name of the datasource to create, if any";
+        default = null;
+        type = types.nullOr types.str;
+      };
+
+      type = mkOption {
+        description = "The backend type of the datasource";
+        default = "influxdb_08";
+        type = types.enum ["elasticsearch" "grafana" "graphite" "influxdb" "influxdb_08" "opentsdb"];
+      };
+
+      url = mkOption {
+        description = "The URL of the datasource backend";
+        default = "";
+        type = types.str;
+      };
+
+      access = mkOption {
+        description = "The access type for the datasource";
+        default = "proxy";
+        type = types.enum ["direct" "proxy"];
+      };
+
+      user = mkOption {
+        description = "The username for the datasource's backend";
+        default = "root";
+        type = types.str;
+      };
+
+      password = mkOption {
+        description = "The password for the datasource's backend";
+        default = "root";
+        type = types.str;
+      };
+
+      database = mkOption {
+        description = "The database for the datasource's backend";
+        default = "";
+        type = types.str;
+      };
+    };
   };
 
   config = mkIf cfg.enable {
@@ -257,7 +301,7 @@ in {
       "Grafana passwords will be stored as plaintext in nix store!"
     ];
 
-    systemd.services.grafana = {
+    systemd.services.grafana2 = {
       description = "Grafana Service Daemon";
       wantedBy = ["multi-user.target"];
       after = ["networking.target"];
@@ -265,6 +309,10 @@ in {
         ExecStart = "${cfg.package}/bin/grafana-server --config ${cfgFile} web";
         WorkingDirectory = cfg.package;
       };
+      postStart = import ./setup.nix {
+        config = cfg;
+        inherit pkgs;
+      };
     };
   };
 }
diff --git a/nixos/modules/services/monitoring/setup.nix b/nixos/modules/services/monitoring/setup.nix
new file mode 100644
index 000000000000..c763f5f9ba83
--- /dev/null
+++ b/nixos/modules/services/monitoring/setup.nix
@@ -0,0 +1,68 @@
+{ config, pkgs }:
+
+# Adapted from https://gist.github.com/leehambley/9741431695da3787f6b3
+
+if config.datasource.name != null then
+  let
+    datasource = config.datasource // { isDefault = true; };
+  in
+  ''
+  PATH=${pkgs.curl}/bin:$PATH
+
+  COOKIEJAR=$(mktemp)
+  trap 'unlink $COOKIEJAR' EXIT
+
+  GRAFANA_URL="http://${config.addr}:${toString config.port}"
+
+  until curl -s -o /dev/null $GRAFANA_URL 2>&1; do
+    sleep 1;
+  done
+
+  function error_exit {
+    echo $1
+    exit 1
+  }
+
+  function setup_grafana_session {
+    if ! curl -H 'Content-Type: application/json;charset=UTF-8' \
+        --data-binary '{"user":"${config.security.adminUser}","email":"","password":"${config.security.adminPassword}"}' \
+        --cookie-jar "$COOKIEJAR" \
+        --silent \
+        "$GRAFANA_URL/login"  ; then
+        echo
+        error_exit "Grafana Session: Couldn't store cookies at $COOKIEJAR"
+    fi
+  }
+
+  function grafana_has_data_source {
+      curl --silent --cookie "$COOKIEJAR" "$GRAFANA_URL/api/datasources" \
+      | grep "\"name\":\"${datasource.name}\"" --silent
+  }
+
+  function grafana_create_data_source {
+      curl --cookie "$COOKIEJAR" \
+      -X PUT \
+      --silent \
+      -H 'Content-Type: application/json;charset=UTF-8' \
+      --data-binary '${builtins.toJSON datasource}' \
+      "$GRAFANA_URL/api/datasources"  | grep 'Datasource added' --silent;
+  }
+
+  function setup_grafana {
+    setup_grafana_session
+    if grafana_has_data_source ; then
+      echo "Grafana: Data source ${datasource.name} already exists"
+    else
+      if grafana_create_data_source ; then
+        echo "Grafana: Data source ${datasource.name} created"
+      else
+        error_exit "Grafana: Data source ${datasource.name} could not be created"
+      fi
+    fi
+  }
+
+  setup_grafana
+  ''
+
+else
+  ""
