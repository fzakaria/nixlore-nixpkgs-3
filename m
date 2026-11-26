From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/wiki-js: add package option, add wiki-js_3 support
Date: Thu, 26 Nov 2026 14:40:31 +0000
Message-ID: <593662.patch.91ab2ab39da0@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/91ab2ab39da0f790ea401644db74097b30224d73
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/services/web-apps/wiki-js.nix   | 95 +++++++++++++------
 2 files changed, 69 insertions(+), 28 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c0771dd18501..6eb169281d8c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -34,6 +34,8 @@
   - Rebuild existing containers with `--ssh` to authorize the new key, and update scripts that read the key from the old path `/tmp/extra-container-ssh`.
   - Before rebuilding a container that set `extra.enableSSH = true` and was built without `--ssh`, check it for unknown keys as described in the [changelog](https://github.com/extra-container/extra-container/blob/v1.1.0/CHANGELOG.md).
 
+- `services.wiki-js.package` has been added and must be explicity set if `system.stateVersion` is older than 27.05, otherwise it defaults to `wiki-js_3`
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
index 619bd25c5c16..3bb0a34c93f4 100644
--- a/nixos/modules/services/web-apps/wiki-js.nix
+++ b/nixos/modules/services/web-apps/wiki-js.nix
@@ -9,6 +9,31 @@ with lib;
 
 let
   cfg = config.services.wiki-js;
+  parametersV2 = {
+    systemd.tmpfiles.rules = [
+      "L+ /var/lib/private/wiki-js/config.yml - - - - ${configFile}"
+      "L+ /var/lib/private/wiki-js/server - - - - ${cfg.package}/server"
+      "L+ /var/lib/private/wiki-js/assets - - - - ${cfg.package}/assets"
+      "L+ /var/lib/private/wiki-js/package.json - - - - ${cfg.package}/package.json"
+    ];
+    systemd.services.wiki-js.serviceConfig = {
+      ExecStart = "${pkgs.lib.getExe pkgs.nodejs-slim} ${cfg.package}/server";
+    };
+  };
+
+  parametersV3 = {
+    systemd.tmpfiles.rules = [
+      "L+ /var/lib/private/wiki-js/config.yml - - - - ${configFile}"
+      "L+ /var/lib/private/wiki-js/backend - - - - ${cfg.package}/backend"
+      "L+ /var/lib/private/wiki-js/blocks - - - - ${cfg.package}/blocks"
+      "L+ /var/lib/private/wiki-js/assets - - - - ${cfg.package}/assets"
+      "L+ /var/lib/private/wiki-js/package.json - - - - ${cfg.package}/package.json"
+    ];
+    systemd.services.wiki-js.serviceConfig = {
+      ExecStart = "${pkgs.lib.getExe pkgs.nodejs-slim_26} ${cfg.package}/backend";
+    };
+  };
+  isV3 = lib.versionAtLeast cfg.package.version "3";
 
   format = pkgs.formats.json { };
 
@@ -18,6 +43,22 @@ in
   options.services.wiki-js = {
     enable = mkEnableOption "wiki-js";
 
+    package = mkPackageOption pkgs "wiki-js" { } // {
+      relatedPackages = [
+        "wiki-js"
+        "wiki-js_3"
+      ];
+      default =
+        if lib.versionAtLeast config.system.stateVersion "27.05" then
+          pkgs.wiki-js_3
+        else
+          throw ''
+            `services.wiki-js.package` must be set to `wiki-js_3` (use Wiki.js v3) or `wiki-js` (use Wiki.js v2) because upgrading to Wiki.js v3 requires manual intervention (see https://docs.js.wiki/setup/upgrade#migration-process)
+          '';
+      defaultText = lib.literalMD "`wiki-js_3` (`system.stateVersion` >= 27.05); else unset";
+      example = "wiki-js_3";
+    };
+
     environmentFile = mkOption {
       type = types.nullOr types.path;
       default = null;
@@ -124,36 +165,34 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    services.wiki-js.settings.dataPath = "/var/lib/${cfg.stateDirectoryName}";
-    systemd.services.wiki-js = {
-      description = "A modern and powerful wiki app built on Node.js";
-      documentation = [ "https://docs.requarks.io/" ];
-      wantedBy = [ "multi-user.target" ];
-
-      path = with pkgs; [
-        # Needed for git storage.
-        git
-        # Needed for git+ssh storage.
-        openssh
-      ];
-
-      serviceConfig = {
-        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
-        StateDirectory = cfg.stateDirectoryName;
-        WorkingDirectory = "/var/lib/${cfg.stateDirectoryName}";
-        DynamicUser = true;
-        PrivateTmp = true;
-        ExecStartPre = [
-          "${lib.getExe' pkgs.coreutils "ln"} -sf ${configFile} /var/lib/${cfg.stateDirectoryName}/config.yml"
-          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/server /var/lib/${cfg.stateDirectoryName}"
-          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/assets /var/lib/${cfg.stateDirectoryName}"
-          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/package.json /var/lib/${cfg.stateDirectoryName}/package.json"
+  config = mkIf cfg.enable (mkMerge [
+    {
+      services.wiki-js.settings.dataPath = "/var/lib/${cfg.stateDirectoryName}";
+      systemd.services.wiki-js = {
+        description = "A modern and powerful wiki app built on Node.js";
+        documentation = [ "https://docs.requarks.io/" ];
+        wantedBy = [ "multi-user.target" ];
+
+        path = with pkgs; [
+          # Needed for git storage.
+          git
+          # Needed for git+ssh storage.
+          openssh
         ];
-        ExecStart = "${pkgs.lib.getExe pkgs.nodejs-slim} ${pkgs.wiki-js}/server";
+
+        serviceConfig = {
+          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+          StateDirectory = cfg.stateDirectoryName;
+          WorkingDirectory = "/var/lib/${cfg.stateDirectoryName}";
+          DynamicUser = true;
+          PrivateTmp = true;
+        };
       };
-    };
-  };
+    }
+
+    (mkIf isV3 parametersV3)
+    (mkIf (!isV3) parametersV2)
+  ]);
 
   meta.maintainers = with maintainers; [ ma27 ];
 }
