From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] nixos/jellyfin: add declarative plugin management
Date: Fri, 01 Jan 2027 03:27:23 +0000
Message-ID: <610036.patch.6f72c8fcf970@nixpkgs.nixlore.dev>
In-Reply-To: <610036@nixpkgs.nixlore.dev>
References: <610036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610036/commits/6f72c8fcf9701f2bc34fe955868ad33805f9aae7
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/jellyfin.nix | 65 ++++++++++++++++++++++++
 nixos/tests/jellyfin.nix                 | 39 ++++++++++++++
 2 files changed, 104 insertions(+)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7859144c81ae..4a010162eebe 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -26,7 +26,9 @@ let
     bool
     enum
     ints
+    listOf
     nullOr
+    package
     path
     str
     submodule
@@ -95,6 +97,13 @@ in
 
       package = mkPackageOption pkgs "jellyfin" { };
 
+      plugins = mkOption {
+        type = listOf package;
+        default = [ ];
+        example = literalExpression "[ pkgs.jellyfinPlugins.webhook ]";
+        description = "Plugins to install.";
+      };
+
       user = mkOption {
         type = str;
         default = "jellyfin";
@@ -370,6 +379,10 @@ in
           mode = "700";
           inherit (cfg) user group;
         };
+        "${cfg.dataDir}/plugins"."d" = {
+          mode = "700";
+          inherit (cfg) user group;
+        };
         "${cfg.configDir}"."d" = {
           mode = "700";
           inherit (cfg) user group;
@@ -383,6 +396,58 @@ in
           inherit (cfg) user group;
         };
       };
+      services.jellyfin-plugins = {
+        description = "Prepare Jellyfin plugins";
+        before = [ "jellyfin.service" ];
+        requiredBy = [ "jellyfin.service" ];
+
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          User = cfg.user;
+          Group = cfg.group;
+          UMask = "0077";
+        };
+
+        script = ''
+          mkdir -p "${cfg.dataDir}/plugins"
+
+          ${lib.concatMapStringsSep "\n" (plugin: ''
+            pluginDir="${cfg.dataDir}/plugins/${plugin.pname}"
+            mkdir -p "$pluginDir"
+
+            touch "$pluginDir/.nix-managed"
+            find "$pluginDir" -maxdepth 1 -type l -delete
+
+            for f in "${plugin}/lib/${plugin.pname}"/*; do
+              ln -sfn "$f" "$pluginDir/$(basename "$f")"
+            done
+          '') cfg.plugins}
+
+          desired=( ${lib.concatMapStringsSep " " (p: ''"${p.pname}"'') cfg.plugins} )
+
+          for dir in "${cfg.dataDir}/plugins"/*; do
+            [ -d "$dir" ] || continue
+            name=$(basename "$dir")
+
+            if [ ! -f "$dir/.nix-managed" ]; then
+              continue
+            fi
+
+            keep=false
+            for wanted in "''${desired[@]}"; do
+              if [ "$name" = "$wanted" ]; then
+                keep=true
+                break
+              fi
+            done
+
+            if [ "$keep" = false ]; then
+              rm -rf "$dir"
+            fi
+          done
+        '';
+      };
       services.jellyfin = {
         description = "Jellyfin Media Server";
         after = [ "network-online.target" ];
diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
index 3c89460ff18c..f069232cbc4e 100644
--- a/nixos/tests/jellyfin.nix
+++ b/nixos/tests/jellyfin.nix
@@ -12,6 +12,16 @@
       virtualisation.diskSize = 3 * 1024;
     };
 
+    machineWithPlugins = {
+      services.jellyfin = {
+        enable = true;
+        plugins = [
+          pkgs.jellyfinPlugins.webhook
+        ];
+      };
+      virtualisation.diskSize = 3 * 1024;
+    };
+
     machineWithTranscoding = {
       services.jellyfin = {
         enable = true;
@@ -224,6 +234,35 @@
           assert qsv_config.get("HardwareAccelerationType") == "qsv", f"Hardware acceleration type: expected 'qsv', got '{qsv_config.get('HardwareAccelerationType')}'"
           assert qsv_config.get("QsvDevice") == "/dev/dri/renderD128", f"QSV device: expected '/dev/dri/renderD128', got '{qsv_config.get('QsvDevice')}'"
 
+      with subtest("Plugins are loaded"):
+        wait_for_jellyfin(machineWithPlugins)
+
+        machineWithPlugins.wait_until_succeeds(api_get("/Startup/Configuration"))
+        machineWithPlugins.succeed(api_get("/Startup/FirstUser"))
+        machineWithPlugins.succeed(api_post("/Startup/Complete"))
+
+        auth_result = json.loads(machineWithPlugins.succeed(
+          api_post("/Users/AuthenticateByName", "${payloads.auth}")
+        ))
+        token = auth_result["AccessToken"]
+
+        def api_get_with_token(path):
+          return f"curl --fail 'http://localhost:8096{path}' -H 'Authorization:MediaBrowser Client=\"Test\", DeviceId=\"test\", Token={token}'"
+
+        plugins = json.loads(
+          machineWithPlugins.succeed(api_get_with_token("/Plugins"))
+        )
+
+        print(f"Loaded plugins: {json.dumps(plugins, indent=2)}")
+
+        assert any(
+          plugin["Name"] == "jellyfin-plugin-webhook"
+          and plugin["Status"] == "Active"
+          for plugin in plugins
+        ), f"SSO plugin not active: {plugins}"
+
+        machineWithPlugins.shutdown()
+
 
       with machine.nested("Wizard completes"):
           machine.wait_until_succeeds(api_get("/Startup/Configuration"))
