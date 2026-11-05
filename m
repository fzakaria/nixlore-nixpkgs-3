From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/mesh-llm: add plugins option
Date: Thu, 05 Nov 2026 10:37:32 +0000
Message-ID: <583566.patch.14d8e3e121fd@nixpkgs.nixlore.dev>
In-Reply-To: <583566@nixpkgs.nixlore.dev>
References: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566/commits/14d8e3e121fd596f626cf8b708bfdf6144eedaf3
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/misc/mesh-llm.md  | 24 ++++++-----
 nixos/modules/services/misc/mesh-llm.nix | 51 ++++++++++++++++++++++--
 nixos/tests/mesh-llm.nix                 | 24 +++++++++++
 3 files changed, 86 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/misc/mesh-llm.md b/nixos/modules/services/misc/mesh-llm.md
index a8219ea72669..f8fd8a7e9313 100644
--- a/nixos/modules/services/misc/mesh-llm.md
+++ b/nixos/modules/services/misc/mesh-llm.md
@@ -129,22 +129,28 @@ Keep the file in a secret manager instead, such as sops-nix or agenix.
 `mesh-llm auth status` shows the owner ID.
 The service doesn't start if it can't load the keystore.
 For an encrypted keystore, set `MESH_LLM_OWNER_PASSPHRASE` in one of the [](#opt-services.mesh-llm.environmentFiles).
-When [](#opt-services.mesh-llm.settings) is set, the service rewrites the configuration at every start, and changes saved in the console last only until then.
+When [](#opt-services.mesh-llm.settings) or [](#opt-services.mesh-llm.plugins) is set, the service rewrites the configuration at every start, and changes saved in the console last only until then.
 
 ## Add plugins {#module-services-mesh-llm-plugins}
 
-Add plugins as `[[plugin]]` entries in [](#opt-services.mesh-llm.settings), with `command` pointing at the plugin's executable.
+Add plugins from `pkgs.mesh-llmPlugins` to [](#opt-services.mesh-llm.plugins).
+Further settings for a plugin go in a `plugin` entry of [](#opt-services.mesh-llm.settings) with the same `name`: host settings such as `startup` at the top, the plugin's own settings, such as `url`, under `settings`.
+MeshLLM checks those against the settings the plugin declares, and refuses a plugin's own setting at the top of the entry and `settings` together with `args`.
+Plugins that read environment variables get them from [](#opt-services.mesh-llm.environmentFiles).
 Connect an existing OpenAI-compatible server with the `openai-endpoint` plugin:
 
 ```nix
+{ pkgs, ... }:
 {
-  services.mesh-llm.settings.plugin = [
-    {
-      name = "openai-endpoint";
-      command = "/path/to/openai-endpoint";
-      url = "http://127.0.0.1:8000/v1";
-    }
-  ];
+  services.mesh-llm = {
+    plugins = [ pkgs.mesh-llmPlugins.openai-endpoint ];
+    settings.plugin = [
+      {
+        name = "openai-endpoint";
+        settings.url = "http://127.0.0.1:8000/v1";
+      }
+    ];
+  };
 }
 ```
 
diff --git a/nixos/modules/services/misc/mesh-llm.nix b/nixos/modules/services/misc/mesh-llm.nix
index ef7a73e598ce..b58070d7ef39 100644
--- a/nixos/modules/services/misc/mesh-llm.nix
+++ b/nixos/modules/services/misc/mesh-llm.nix
@@ -10,7 +10,33 @@ let
   cfg = config.services.mesh-llm;
 
   settingsFormat = pkgs.formats.toml { };
-  configFile = settingsFormat.generate "mesh-llm-config.toml" cfg.settings;
+  # Each package in `plugins` becomes a `[[plugin]]` entry. An entry with the
+  # same name in `settings.plugin` is merged into it, so per-plugin settings
+  # such as `settings.url` stay in `settings`.
+  # The same package from two modules would give two entries, which MeshLLM refuses.
+  plugins = lib.unique cfg.plugins;
+  pluginName =
+    p:
+    p.pluginName
+      or (throw "services.mesh-llm.plugins: ${lib.getName p} has no passthru.pluginName; add it as a [[plugin]] entry in services.mesh-llm.settings instead");
+  manualPlugins = cfg.settings.plugin or [ ];
+  manualPlugin = name: lib.findFirst (entry: (entry.name or null) == name) { } manualPlugins;
+  packagedPlugins = map (
+    p:
+    {
+      name = pluginName p;
+      command = lib.getExe p;
+    }
+    // manualPlugin (pluginName p)
+  ) plugins;
+  packagedNames = map pluginName plugins;
+  finalSettings =
+    cfg.settings
+    // lib.optionalAttrs (plugins != [ ]) {
+      plugin =
+        packagedPlugins ++ lib.filter (entry: !(lib.elem (entry.name or null) packagedNames)) manualPlugins;
+    };
+  configFile = settingsFormat.generate "mesh-llm-config.toml" finalSettings;
 in
 {
   options.services.mesh-llm = {
@@ -23,6 +49,22 @@ in
       '';
     };
 
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.mesh-llmPlugins.openai-endpoint ]";
+      description = ''
+        Plugin packages to run, such as those in `pkgs.mesh-llmPlugins`.
+        Each one becomes a `[[plugin]]` entry in the configuration, which the
+        service then writes like [](#opt-services.mesh-llm.settings). Further
+        settings for a plugin go in a `plugin` entry of
+        [](#opt-services.mesh-llm.settings) with the same `name`: host settings
+        such as `startup` at the top, the plugin's own settings, such as
+        `url`, under `settings`. Plugins that read environment variables get
+        them from [](#opt-services.mesh-llm.environmentFiles).
+      '';
+    };
+
     meshPort = lib.mkOption {
       type = lib.types.nullOr (lib.types.ints.between 1 65535);
       default = null;
@@ -49,8 +91,9 @@ in
       };
       description = ''
         MeshLLM configuration (`~/.mesh-llm/config.toml`), such as the models
-        to serve. When set, it replaces the file at every start, so changes
-        made in the console are lost. When empty, MeshLLM manages the file.
+        to serve. When set, or when [](#opt-services.mesh-llm.plugins) is set,
+        it replaces the file at every start, so changes made in the console
+        are lost. Otherwise MeshLLM manages the file.
         It ends up in the Nix store; put secrets in
         [](#opt-services.mesh-llm.environmentFiles) instead.
       '';
@@ -145,7 +188,7 @@ in
         MESH_LLM_JOIN_FILE = "%d/join-token";
       };
 
-      preStart = lib.optionalString (cfg.settings != { }) ''
+      preStart = lib.optionalString (finalSettings != { }) ''
         install -D -m 0600 ${configFile} "$HOME/.mesh-llm/config.toml"
       '';
 
diff --git a/nixos/tests/mesh-llm.nix b/nixos/tests/mesh-llm.nix
index af6d94c36f89..51a9653caf4b 100644
--- a/nixos/tests/mesh-llm.nix
+++ b/nixos/tests/mesh-llm.nix
@@ -41,11 +41,19 @@
               };
             }
           ];
+          # Merged by name into the entry for the packaged plugin below.
+          plugin = [
+            {
+              name = "openai-endpoint";
+              settings.url = "http://127.0.0.1:8000/v1";
+            }
+          ];
         };
         meshPort = 7842;
         openFirewall = true;
         ownerKeyFile = "/etc/mesh-llm/owner-keystore.json";
         joinTokenFile = "/etc/mesh-llm/invite-token";
+        plugins = [ pkgs.mesh-llmPlugins.openai-endpoint ];
       };
       virtualisation.memorySize = 2048;
     };
@@ -87,6 +95,22 @@
     with subtest("settings are installed in the node's home"):
         machine.succeed("grep -qx 'version = 1' /var/lib/mesh-llm/.mesh-llm/config.toml")
 
+    with subtest("the packaged plugin starts with its settings"):
+        config = machine.succeed("cat /var/lib/mesh-llm/.mesh-llm/config.toml")
+        assert config.count("[[plugin]]") == 1, config
+        assert "[plugin.settings]" in config, config
+        assert 'url = "http://127.0.0.1:8000/v1"' in config, config
+        assert "/bin/openai-endpoint" in config, config
+        plugin = "map(select(.name == \"openai-endpoint\"))[0]"
+        try:
+            machine.wait_until_succeeds(
+                f"curl -fsS http://127.0.0.1:3131/api/plugins | jq -e '{plugin}.status == \"running\"'",
+                timeout=dt.timedelta(minutes=2),
+            )
+        except Exception:
+            print(machine.execute("curl -sS http://127.0.0.1:3131/api/plugins")[1])
+            raise
+
     with subtest("QUIC listens on the fixed mesh port, and the firewall allows it"):
         machine.wait_until_succeeds("ss -Hulnp | grep -q ':7842 '")
         machine.succeed("iptables -S | grep -q 'udp.*--dport 7842'")
