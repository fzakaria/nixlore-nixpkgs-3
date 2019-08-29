From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] fixup! Actually include the module and fix inf rec for type
Date: Thu, 29 Aug 2019 00:44:25 +0000
Message-ID: <67664.patch.eff50199d765@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664/commits/eff50199d765e784a0f02d636bbfb2a845f28675
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 | 1 +
 nixos/modules/services/web-apps/invidious.nix | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e577ea9ab057..ec23d5089cc7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -799,6 +799,7 @@
   ./services/web-apps/gotify-server.nix
   ./services/web-apps/icingaweb2/icingaweb2.nix
   ./services/web-apps/icingaweb2/module-monitoring.nix
+  ./services/web-apps/invidious.nix
   ./services/web-apps/limesurvey.nix
   ./services/web-apps/mattermost.nix
   ./services/web-apps/mediawiki.nix
diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 0445341836f9..e89c244f1a76 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -27,7 +27,9 @@ in {
 
     settings =
       let jsonType = with lib.types; nullOr (oneOf
-        [ bool str int (listOf jsonType) (attrsOf jsonType) ] );
+        [ bool str int (listOf jsonType) (attrsOf jsonType) ] ) // {
+          description = "JSON (null, bool, string, int, list of JSON or attrs of JSON)";
+        };
       in lib.mkOption {
         type = jsonType;
         default = {};
