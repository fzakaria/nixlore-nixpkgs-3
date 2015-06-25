From: "James Baird" <james@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] Grafana 2 fixes
Date: Thu, 25 Jun 2015 03:50:58 +0000
Message-ID: <8495.patch.e66955e8c061@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/e66955e8c06172184952c4ef78d3a1ccb152a75d
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 5464ac505e93..a0b3306f1d73 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -8,9 +8,12 @@ let
   b2s = val: if val then "true" else "false";
 
   cfgFile = pkgs.writeText "grafana.ini" ''
-    app_name = grafana
     app_mode = production
 
+    [paths]
+    data = ${cfg.dataDir}
+    logs = ${cfg.dataDir}/log
+
     [server]
     ; protocol (http or https)
     protocol = ${cfg.protocol}
@@ -119,7 +122,6 @@ let
     token_url = https://accounts.google.com/o/oauth2/token
 
     [log]
-    root_path = data/log
     ; Either "console", "file", default is "console"
     ; Use comma to separate multiple modes, e.g. "console, file"
     mode = console
@@ -319,8 +321,8 @@ in {
       wantedBy = ["multi-user.target"];
       after = ["networking.target"];
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/grafana-server --config ${cfgFile} web";
-        WorkingDirectory = cfg.dataDir;
+        ExecStart = "bin/grafana-server --config ${cfgFile} web";
+        WorkingDirectory = cfg.package;
         User = "grafana";
       };
     };
