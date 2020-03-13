From: "Matt Snider" <matt.snider@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/home-assistant: fix bug #82076, change default config behaviour
Date: Fri, 13 Mar 2020 11:08:40 +0000
Message-ID: <82480.patch.e3a1dfb79054@nixpkgs.nixlore.dev>
In-Reply-To: <82480@nixpkgs.nixlore.dev>
References: <82480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82480/commits/e3a1dfb79054ece99a083512e01a24e0d8549903
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the `config` option is not set, the `port` option has no effect. This
is caused by the condition `cfg.config != null` not passing, resulting
in the default `configuration.yaml` file not being overwritten.

If `time.timeZone` isn't set, it also appears to cause home-assistant to
error out.

Another issue is that the `defaultConfig` doesn't currently set `frontend`
which means in the minimal setup with just `port` set, we still won't be able
to reach the frontend.
---
 .../modules/services/misc/home-assistant.nix  | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
index 86033d02bf3f..27a3a680b257 100644
--- a/nixos/modules/services/misc/home-assistant.nix
+++ b/nixos/modules/services/misc/home-assistant.nix
@@ -5,10 +5,12 @@ with lib;
 let
   cfg = config.services.home-assistant;
 
-  # cfg.config != null can be assumed here
+  # Combined config
+  hassConfig = recursiveUpdate
+    (optionalAttrs cfg.applyDefaultConfig defaultConfig)
+    (optionalAttrs (cfg.config != null) cfg.config);
   configJSON = pkgs.writeText "configuration.json"
-    (builtins.toJSON (if cfg.applyDefaultConfig then
-    (recursiveUpdate defaultConfig cfg.config) else cfg.config));
+    (builtins.toJSON hassConfig);
   configFile = pkgs.runCommand "configuration.yaml" { preferLocalBuild = true; } ''
     ${pkgs.remarshal}/bin/json2yaml -i ${configJSON} -o $out
     # Hack to support secrets, that are encoded as custom yaml objects,
@@ -40,11 +42,11 @@ let
   #   platform = "mqtt";
   #   ...
   # } ];
-  useComponentPlatform = component: elem component (usedPlatforms cfg.config);
+  useComponentPlatform = component: elem component (usedPlatforms hassConfig);
 
   # Returns whether component is used in config
   useComponent = component:
-    hasAttrByPath (splitString "." component) cfg.config
+    hasAttrByPath (splitString "." component) hassConfig
     || useComponentPlatform component;
 
   # List of components used in config
@@ -56,8 +58,10 @@ let
 
   # If you are changing this, please update the description in applyDefaultConfig
   defaultConfig = {
-    homeassistant.time_zone = config.time.timeZone;
+    frontend = {};
     http.server_port = cfg.port;
+  } // optionalAttrs (config.time.timeZone != null) {
+    homeassistant.time_zone = config.time.timeZone;
   } // optionalAttrs (cfg.lovelaceConfig != null) {
     lovelace.mode = "yaml";
   };
@@ -87,10 +91,9 @@ in {
         Setting this option enables a few configuration options for HA based on NixOS configuration (such as time zone) to avoid having to manually specify configuration we already have.
         </para>
         <para>
-        Currently one side effect of enabling this is that the <literal>http</literal> component will be enabled.
+        Currently one side effect of enabling this is that the <literal>http</literal> and <literal>frontend</literal> components will be enabled.
         </para>
         <para>
-        This only takes effect if <literal>config != null</literal> in order to ensure that a manually managed <filename>configuration.yaml</filename> is not overwritten.
       '';
     };
 
@@ -225,7 +228,7 @@ in {
     systemd.services.home-assistant = {
       description = "Home Assistant";
       after = [ "network.target" ];
-      preStart = optionalString (cfg.config != null) (if cfg.configWritable then ''
+      preStart = (if cfg.configWritable then ''
         cp --no-preserve=mode ${configFile} "${cfg.configDir}/configuration.yaml"
       '' else ''
         rm -f "${cfg.configDir}/configuration.yaml"
