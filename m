From: "James Beddek" <telans@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/shoko: keep plugins installed at runtime
Date: Tue, 29 Dec 2026 11:50:19 +0000
Message-ID: <608900.patch.e4a7670630a6@nixpkgs.nixlore.dev>
In-Reply-To: <608900@nixpkgs.nixlore.dev>
References: <608900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608900/commits/e4a7670630a6fe3e76b3fb8e3e81098b72617e8b
X-GitHub-Login: telans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/misc/shoko.nix | 38 ++++++++++++++++++---------
 nixos/tests/shoko.nix                 |  7 +++++
 2 files changed, 33 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
index 9b41d45ca9c1..5f5a549b3eff 100644
--- a/nixos/modules/services/misc/shoko.nix
+++ b/nixos/modules/services/misc/shoko.nix
@@ -13,16 +13,21 @@ let
     mkPackageOption
     getExe
     optionalString
+    concatMapStrings
+    escapeShellArg
+    unique
     ;
 
   cfg = config.services.shoko;
 
-  shokoPlugins = pkgs.linkFarm "shoko-plugins" (
-    map (pkg: {
-      inherit (pkg) name;
-      path = "${pkg}/lib/${pkg.pname}";
-    }) cfg.plugins
-  );
+  # Shoko upgrades plugins on start, except for pinned ones.
+  pinPlugin =
+    plugin:
+    pkgs.symlinkJoin {
+      inherit (plugin) name;
+      paths = [ "${plugin}/lib/${plugin.pname}" ];
+      postBuild = "touch $out/.pinned";
+    };
 in
 {
   options = {
@@ -37,8 +42,8 @@ in
         description = ''
           The plugins to install.
 
-          Note that if there are plugins installed imperatively when this
-          option is used, they will be deleted.
+          Plugins installed through Shoko's own plugin manager are kept
+          alongside these.
         '';
       };
 
@@ -72,10 +77,19 @@ in
           rm -rf "$STATE_DIRECTORY/webui"
           ln -s '${cfg.webui}' "$STATE_DIRECTORY/webui"
         ''
-        + optionalString (cfg.plugins != [ ]) ''
-          rm -rf "$STATE_DIRECTORY/plugins"
-          ln -s '${shokoPlugins}' "$STATE_DIRECTORY/plugins"
-        '';
+        + ''
+          # This module used to link the whole directory from the Nix store.
+          if [ -L "$STATE_DIRECTORY/plugins" ]; then
+            rm "$STATE_DIRECTORY/plugins"
+          fi
+          mkdir -p "$STATE_DIRECTORY/plugins"
+
+          # Only remove the plugins linked from the Nix store.
+          find "$STATE_DIRECTORY/plugins" -maxdepth 1 -type l -lname '${builtins.storeDir}/*' -delete
+        ''
+        + concatMapStrings (plugin: ''
+          ln -sT ${escapeShellArg (pinPlugin plugin)} "$STATE_DIRECTORY/plugins/"${escapeShellArg plugin.name}
+        '') (unique cfg.plugins);
 
       serviceConfig = {
         Type = "simple";
diff --git a/nixos/tests/shoko.nix b/nixos/tests/shoko.nix
index 7fe68abbbd52..cac475fafbbe 100644
--- a/nixos/tests/shoko.nix
+++ b/nixos/tests/shoko.nix
@@ -38,6 +38,13 @@
         machine.wait_for_unit("shoko.service")
         machine.wait_for_open_port(8111)
         machine.succeed("curl --fail http://localhost:8111")
+
+        with subtest("Plugins installed at runtime are kept"):
+            machine.succeed("mkdir /var/lib/shoko/plugins/runtime")
+            machine.succeed("systemctl restart shoko.service")
+            machine.wait_for_open_port(8111)
+            machine.succeed("test -d /var/lib/shoko/plugins/runtime")
+            machine.succeed("test -e /var/lib/shoko/plugins/${pkgs.luarenamer.name}/LuaRenamer.dll")
       '';
 
       meta.maintainers = with lib.maintainers; [ nanoyaki ];
