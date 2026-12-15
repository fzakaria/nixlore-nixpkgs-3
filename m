From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurralPlugins: expose update script only on lidarr plugin
Date: Tue, 15 Dec 2026 01:33:07 +0000
Message-ID: <602599.patch.048c1852bb1a@nixpkgs.nixlore.dev>
In-Reply-To: <602599@nixpkgs.nixlore.dev>
References: <602599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602599/commits/048c1852bb1af91ba3004df91d1e57ed87ef7ad7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we get duplicate bumps from ryanm for each.
---
 pkgs/by-name/au/aurral/plugins.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/aurral/plugins.nix b/pkgs/by-name/au/aurral/plugins.nix
index 192f352f1f24..ac5ca9052d22 100644
--- a/pkgs/by-name/au/aurral/plugins.nix
+++ b/pkgs/by-name/au/aurral/plugins.nix
@@ -28,8 +28,13 @@ let
         runHook postInstall
       '';
 
-      passthru.pluginId = id;
-      passthru.updateScript = ./update-plugins.sh;
+      # The script refreshes every plugin, so only offer it on Lidarr.
+      passthru = {
+        pluginId = id;
+      }
+      // lib.optionalAttrs (id == "lidarr") {
+        updateScript = ./update-plugins.sh;
+      };
 
       meta = {
         description = "${plugin.name} plugin for Aurral";
