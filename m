From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nixos/bulwark: update policy configuration
Date: Fri, 16 Oct 2026 17:47:15 +0000
Message-ID: <574920.patch.3d6582e26f8c@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/3d6582e26f8c7394bf44a60c158ccab5058a991d
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 85 +++++++++++++++++++--
 1 file changed, 80 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index bfe23c25700e..027a41713e61 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -421,7 +421,65 @@ in
             '';
             description = "Restricted settings. Check the `RESTRICTION_KEYS` [upstream](https://github.com/bulwarkmail/webmail/blob/1.21.2/lib/admin/restriction-keys.ts#L31) for all available restrictions.";
           };
+          defaults = mkOption {
+            type = submodule {
+              freeformType = format.type;
+            };
+            default = { };
+            example = literalExpression ''
+              fontSize = "x-large";
+            '';
+            description = "Restricted settings. Check the [UNLOCKABLE_SETTING_KEYS](https://github.com/bulwarkmail/webmail/blob/1.21.2/lib/accessibility-settings.ts#L197) and [ACCESSIBILITY_ALLOWED](https://github.com/bulwarkmail/webmail/blob/1.21.2/lib/accessibility-settings.ts#L163) upstream for all available defaults.";
+          };
+          organisation = mkOption {
+            type = submodule {
+              freeformType = format.type;
+            };
+            default = { };
+            example = literalExpression ''
+              externalMail.senderLabel = true;
+            '';
+            description = "Organisation settings. Check the `OrganisationPolicy` [upstream](https://github.com/bulwarkmail/webmail/blob/1.21.2/lib/admin/organisation-policy.ts#L81) for all available settings.";
+          };
+          scopes = mkOption {
+            type = listOf (submodule {
+              freeformType = format.type;
+            });
+            default = [ ];
+            example = literalExpression ''
+              {
+                id = "scope-example";
+                label = "Example domain";
+                match.domains = [ "example.com" ];
+                policy.features.sidebarAppsEnabled = true;
+              }
+            '';
+            description = "Policy scopes. Check the `PolicyScope` [upstream](https://github.com/bulwarkmail/webmail/blob/1.21.2/lib/admin/policy-scopes.ts#L35) for all available settings.";
+          };
 
+          pushRelays = mkOption {
+            type = listOf (submodule {
+              options = {
+                label = mkOption {
+                  type = str;
+                  description = "Web Push relay name";
+                };
+                url = mkOption {
+                  type = str;
+                  description = "Web Push relay URL";
+                };
+                config = mkOption {
+                  type = submodule {
+                    freeformType = format.type;
+                  };
+                  default = { };
+                  description = "Web Push relay configuration";
+                };
+              };
+            });
+            default = [ ];
+            description = "List of Web Push relays the users can choose from.";
+          };
           pushRelayUrl = mkOption {
             type = str;
             default = "";
@@ -460,6 +518,18 @@ in
                 type = nullOr (enum builtinThemes);
                 description = "Theme applied when users have not chosen one.";
               };
+              defaultColorMode = mkOption {
+                type = nullOr (enum [
+                  "light"
+                  "dark"
+                ]);
+                description = "Color mode applied when users have not chosen one.";
+              };
+              lockColorMode = mkOption {
+                type = bool;
+                default = false;
+                description = "Whether the color mode is locked.";
+              };
             };
 
           forceEnabledPlugins = mkOption {
@@ -474,11 +544,6 @@ in
             '';
             description = "Force-enabled Plugins";
           };
-          approvedPlugins = mkOption {
-            type = listOf str;
-            default = [ ];
-            description = "Approved Plugins";
-          };
           forceEnabledThemes = mkOption {
             type = listOf str;
             default = [ ];
@@ -560,6 +625,14 @@ in
           The default theme specified in <option>services.bulwark.policies.themePolicy.defaultThemeId</option> cannot be disabled via <option>services.bulwark.policies.themePolicy.disabledBuiltinThemes</option>.
         '';
       }
+      {
+        assertion =
+          cfg.policies.pushRelayUrl == ""
+          || elem cfg.policies.pushRelayUrl (map (it: it.url) cfg.policies.pushRelays);
+        message = ''
+          The Web Push relay URL specified in <option>services.bulwark.policies.pushRelayUrl</option> must be empty or included in <option>services.bulwark.policies.pushRelays</option>.
+        '';
+      }
       {
         assertion =
           lib.lists.intersectLists cfg.policies.themePolicy.disabledThemes cfg.policies.forceEnabledThemes
@@ -668,7 +741,9 @@ in
                 name = "policy.json";
                 path = format.generate "policy.json" (
                   recursiveUpdate cfg.policies {
+                    features.pluginsEnabled = length cfg.plugins != 0;
                     features.pluginsUploadEnabled = false;
+                    features.requirePluginApproval = true;
                     features.userThemesEnabled = false;
                   }
                 );
