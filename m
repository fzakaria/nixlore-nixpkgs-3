From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] nixos/bulwark: remove default policies and refer to upstream
Date: Fri, 16 Oct 2026 17:47:13 +0000
Message-ID: <574920.patch.fadf6b155595@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/fadf6b1555958a24501c118d39085b42ec7aad3f
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 109 +++++---------------
 1 file changed, 23 insertions(+), 86 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 916c96a4a832..f5b2233e09b8 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -9,6 +9,7 @@ let
     attrsToList
     elem
     filter
+    length
     literalExpression
     mkEnableOption
     mkIf
@@ -396,94 +397,30 @@ in
         freeformType = format.type;
 
         options = {
-          features =
-            let
-              feature =
-                description:
-                mkOption {
-                  type = bool;
-                  default = true;
-                  description = description;
-                };
-            in
-            {
-              pluginsEnabled = feature "Allow the plugin system to load and run plugins for users.";
-              requirePluginApproval = feature "User-uploaded plugins must be approved by an admin before they can be enabled.";
-              themesEnabled = feature "Allow users to select and apply themes.";
-              sidebarAppsEnabled = feature "Allow custom web apps in navigation rail.";
-              settingsExportEnabled = feature "Allow users to export and import settings JSON.";
-              customKeywordsEnabled = feature "Allow user-created labels and tags.";
-              templatesEnabled = feature "Allow email template creation and library.";
-              calendarTasksEnabled = feature "Show task panel in calendar view.";
-              smimeEnabled = feature "Enable certificate management and email signing.";
-              externalContentEnabled = feature "Allow users to choose external content loading policy.";
-              debugModeEnabled = feature "Allow users to enable debug/diagnostic mode.";
-              folderIconsEnabled = feature "Allow custom folder icon picker.";
-              hoverActionsConfigEnabled = feature "Allow users to customize email hover actions.";
-              filesEnabled = feature "Enable file storage via WebDAV. WARNING: Large uploads can cause Stalwart/RocksDB instability. Not recommended for production.";
-              contactsEnabled = feature "Enable contacts/address book features.";
-              crossUnreadViewEnabled = feature ''
-                Allow an Unread entry in the Unified Mailbox section that lists unread mail across the account and its shared folders
-                (or every account when the cross-account sub-option is on). Honors the user's folder selection.
-                Requires the matching per-user toggle in Settings → Appearance.
-              '';
-              crossStarredViewEnabled = feature ''
-                Allow a Starred entry in the Unified Mailbox section that lists flagged/starred mail across the account and its shared folders
-                (or every account when the cross-account sub-option is on). Honors the user's folder selection.
-                Requires the matching per-user toggle in Settings → Appearance.
-              '';
-              crossAllViewEnabled = feature ''
-                Allow an All mail entry in the Unified Mailbox section that lists all mail across the account and its shared folders
-                (or every account when the cross-account sub-option is on).
-                Honors the user's folder selection. Requires the matching per-user toggle in Settings → Appearance.
-              '';
-              unifiedCrossAccountEnabled = feature ''
-                Allow users to expand the Unified Mailbox beyond the active account boundary so its lists merge across every logged-in account.
-                When off, the Unified Mailbox stays within the active account and its shared folders.
-              '';
+          features = mkOption {
+            type = submodule {
+              freeformType = format.type;
             };
-          restrictions =
-            let
-              restricted =
-                description:
-                mkOption {
-                  type = submodule {
-                    options = {
-                      locked = mkOption {
-                        type = bool;
-                        default = false;
-                        description = "Whether this option is locked.";
-                      };
-                      hidden = mkOption {
-                        type = bool;
-                        default = false;
-                        description = "Whether this option is hidden.";
-                      };
-                    };
-                  };
-                  default = { };
-                  description = description;
-                };
-            in
-            {
-              fontSize = restricted "Appearance: Font Size";
-              density = restricted "Appearance: Density";
-              animationsEnabled = restricted "Appearance: Animations";
-              markAsReadDelay = restricted "Email: Mark as Read Delay";
-              deleteAction = restricted "Email: Delete Action";
-              showPreview = restricted "Email: Show Preview";
-              mailLayout = restricted "Email: Mail Layout";
-              emailsPerPage = restricted "Email: Emails Per Page";
-              externalContentPolicy = restricted "Email: External Content Policy";
-              sendConfirmation = restricted "Composer: Send Confirmation";
-              defaultReplyMode = restricted "Composer: Default Reply Mode";
-              autoSelectReplyIdentity = restricted "Composer: Auto-select Reply Identity";
-              plainTextMode = restricted "Composer: Plain Text Only";
-              sessionTimeout = restricted "Privacy: Session Timeout";
-              emailNotificationsEnabled = restricted "Notifications: Email Notifications";
-              calendarNotificationsEnabled = restricted "Notifications: Calendar Notifications";
-              debugMode = restricted "Advanced: Debug Mode";
+            default = { };
+            example = literalExpression ''
+              sidebarAppsEnabled = true;
+            '';
+            description = "Enabled features. Check the `FEATURE_GATE_LABELS` [upstream](https://github.com/bulwarkmail/webmail/blob/1.21.2/app/(main)/admin/_pages/policy.tsx#L36) for all available features. Most are on per default, so you don’t need to manually enable them.";
+          };
+          restrictions = mkOption {
+            type = submodule {
+              freeformType = format.type;
             };
+            default = { };
+            example = literalExpression ''
+              debugMode.hidden = true;
+              deleteAction = {
+                locked = true;
+                value = "trash-and-read";
+              };
+            '';
+            description = "Restricted settings. Check the `RESTRICTION_KEYS` [upstream](https://github.com/bulwarkmail/webmail/blob/1.21.2/lib/admin/restriction-keys.ts#L31) for all available restrictions.";
+          };
 
           pushRelayUrl = mkOption {
             type = str;
