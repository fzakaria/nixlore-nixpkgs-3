From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos/bulwark: rw admin config dir to be able to generate plugin signatures
Date: Fri, 16 Oct 2026 17:47:24 +0000
Message-ID: <574920.patch.2ec3a40ff3e8@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/2ec3a40ff3e8c5c9265581aa7dec1d9af56d2e28
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 180 +++++++++++++-------
 1 file changed, 116 insertions(+), 64 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index bf4790111478..2752e5825d65 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -135,6 +135,13 @@ in
       default = "/var/lib/bulwark/plugin-secrets";
       description = "Directory for credentials users save for plugins, encrypted.";
     };
+    admin_config_dir = mkOption {
+      type = str;
+      default = "/var/lib/bulwark/admin";
+      description = ''
+        Admin config dir. Everything inside is replaced when the service starts.
+      '';
+    };
     admin_state_dir = mkOption {
       type = str;
       default = "/var/lib/bulwark/admin-state";
@@ -793,6 +800,114 @@ in
       wants = [
         "network-online.target"
       ];
+
+      preStart =
+        let
+          config-json = format.generate "config.json" (
+            recursiveUpdate (filteredSettings // { setupComplete = true; }) credentials_systemd.settings
+          );
+          policy-json = format.generate "policy.json" (
+            recursiveUpdate cfg.policies {
+              features.pluginsEnabled = length cfg.plugins != 0;
+              features.pluginsUploadEnabled = false;
+              features.requirePluginApproval = true;
+              features.userThemesEnabled = false;
+            }
+          );
+          plugins = toString (
+            pkgs.linkFarm "bulwark-plugins" (
+              [
+                {
+                  name = "registry.json";
+                  path = format.generate "registry.json" {
+                    plugins = map (
+                      plugin:
+                      (trivial.importJSON "${plugin.package.outPath}/manifest.json")
+                      // {
+                        enabled = true;
+                        forceEnabled = plugin.forceEnabled;
+                      }
+                    ) cfg.plugins;
+                  };
+                }
+              ]
+              ++ (map (plugin: {
+                name = "${plugin.package.pluginName}.js";
+                path = "${plugin.package.outPath}/index.js";
+              }) cfg.plugins)
+            )
+          );
+          plugin-config = toString (
+            pkgs.linkFarm "bulwark-plugin-config" (
+              map (plugin: {
+                name = "${plugin.package.pluginName}.json";
+                path = format.generate "${plugin.package.pluginName}.json" plugin.config;
+              }) (filter (plugin: plugin.config != { }) cfg.plugins)
+            )
+          );
+          themes = toString (
+            pkgs.linkFarm "bulwark-themes" (
+              [
+                {
+                  name = "registry.json";
+                  path = format.generate "registry.json" {
+                    themes = map (
+                      theme:
+                      (trivial.importJSON "${theme.package.outPath}/manifest.json")
+                      // {
+                        enabled = true;
+                        forceEnabled = theme.forceEnabled;
+                      }
+                    ) cfg.themes;
+                  };
+                }
+              ]
+              ++ lib.lists.flatten (
+                map (
+                  theme:
+                  [
+                    {
+                      name = "${theme.package.themeName}.css";
+                      path = "${theme.package.outPath}/theme.css";
+                    }
+                  ]
+                  ++ (optional (pathIsRegularFile "${theme.package.outPath}/skin.css") {
+                    name = "${theme.package.themeName}.skin.css";
+                    path = "${theme.package.outPath}/skin.css";
+                  })
+                ) cfg.themes
+              )
+            )
+          );
+          admin-json = format.generate "admin.json" (recursiveUpdate cfg.admin credentials_systemd.admin);
+        in
+        ''
+          rm -rf ${cfg.admin_config_dir}
+          mkdir ${cfg.admin_config_dir}
+          cd ${cfg.admin_config_dir}
+
+          ln -sf ${config-json} config.json
+          ln -sf ${policy-json} policy.json
+          ln -sf ${plugin-config} plugin-config
+          ln -sf ${themes} themes
+          cp --no-preserve=mode -r ${plugins} plugins
+          ${if (cfg.admin != null) then "ln -sf ${admin-json} admin.json" else ""}
+
+          # Create plugin signing keys
+          ${
+            if (cfg.pluginSigningKeyFile == null) then
+              "${pkgs.openssl}/bin/openssl genpkey -algorithm ed25519 -out plugin-signing.key"
+            else
+              ""
+          }
+          ${
+            if (cfg.pluginSigningPQKeyFile == null) then
+              "${pkgs.jo}/bin/jo alg=mldsa65-ed25519 secretKey=$(${pkgs.openssl}/bin/openssl rand -base64 64 | tr -d '\n') > plugin-signing-pq.key"
+            else
+              ""
+          }
+        '';
+
       serviceConfig = {
         ExecStart = lib.getExe cfg.package;
         DynamicUser = true;
@@ -837,70 +952,7 @@ in
       };
 
       environment = {
-        ADMIN_CONFIG_DIR = toString (
-          pkgs.linkFarm "bulwark-admin-config-dir" (
-            [
-              {
-                name = "config.json";
-                path = format.generate "config.json" (recursiveUpdate (filteredSettings // { setupComplete = true; }) credentials_systemd.settings);
-              }
-              {
-                name = "policy.json";
-                path = format.generate "policy.json" (
-                  recursiveUpdate cfg.policies {
-                    features.pluginsEnabled = length cfg.plugins != 0;
-                    features.pluginsUploadEnabled = false;
-                    features.requirePluginApproval = true;
-                    features.userThemesEnabled = false;
-                  }
-                );
-              }
-              {
-                name = "plugins";
-                path = toString (
-                  pkgs.linkFarm "bulwark-plugins" (
-                    [
-                      {
-                        name = "registry.json";
-                        path = format.generate "registry.json" {
-                          plugins = map (
-                            plugin:
-                            (trivial.importJSON "${plugin.package.outPath}/manifest.json")
-                            // {
-                              enabled = true;
-                              forceEnabled = plugin.forceEnabled;
-                            }
-                          ) cfg.plugins;
-                        };
-                      }
-                    ]
-                    ++ (map (plugin: {
-                      name = "${plugin.package.pluginName}.js";
-                      path = "${plugin.package.outPath}/index.js";
-                    }) cfg.plugins)
-                  )
-                );
-              }
-              {
-                name = "plugin-config";
-                path = toString (
-                  pkgs.linkFarm "bulwark-plugin-config" (
-                    map (plugin: {
-                      name = "${plugin.package.pluginName}.json";
-                      path = format.generate "${plugin.package.pluginName}.json" plugin.config;
-                    }) (filter (plugin: plugin.config != { }) cfg.plugins)
-                  )
-                );
-              }
-            ]
-            ++ lib.optionals (cfg.admin != null) [
-              {
-                name = "admin.json";
-                path = format.generate "admin.json" cfg.admin;
-              }
-            ]
-          )
-        );
+        ADMIN_CONFIG_DIR = cfg.admin_config_dir;
         ADMIN_CONFIG_READONLY = "true";
 
         HOSTNAME = cfg.hostname;
