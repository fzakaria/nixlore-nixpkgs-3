From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nixos/bulwark: use systemd-creds
Date: Fri, 16 Oct 2026 17:47:17 +0000
Message-ID: <574920.patch.875fb4409068@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/875fb44090686247dadd83da7499ee95ef8d7e54
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 86 ++++++++++++++-------
 1 file changed, 56 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index b4a13a63ac03..5e3b597c60e5 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -7,10 +7,18 @@
 let
   inherit (lib)
     attrsToList
+    concatMapAttrs
+    concatStringsSep
     elem
     filter
+    filterAttrsRecursive
+    hasSuffix
+    isAttrs
     length
     literalExpression
+    mapAttrs'
+    mapAttrsRecursive
+    mapAttrsToList
     mkEnableOption
     mkIf
     mkOption
@@ -38,15 +46,59 @@ let
 
   format = pkgs.formats.json { };
 
+  # Remove null values
+  filterConfig = lib.converge (filterAttrsRecursive (k: v: v != null));
+
   flattenAttrSet =
     key: keyName: value:
     nameValuePair key (map (it: { "${keyName}" = it.name; } // it.value) (attrsToList value));
   renameOptions =
     parent:
-    lib.mapAttrs' (
-      name: value: lib.nameValuePair (lib.strings.toCamelCase "${parent}_${name}") value
+    mapAttrs' (
+      name: value: nameValuePair (lib.strings.toCamelCase "${parent}_${name}") value
     ) cfg.settings."${parent}";
 
+  loadCredentials = credentials: mapAttrsToList (n: path: "${n}:${path}") credentials;
+
+  merge_level =
+    parent_name: v:
+    mapAttrs' (child_name: child_value: nameValuePair "${parent_name}_${child_name}" child_value) v;
+  flatten =
+    attrs: concatMapAttrs (n: v: if isAttrs v then flatten (merge_level n v) else { ${n} = v; }) attrs;
+
+  filteredSettings = filterConfig (
+    lib.mapAttrs'
+      (
+        n: v:
+        if n == "jmapServers" then
+          flattenAttrSet n "id" v
+        else if n == "domainBranding" then
+          flattenAttrSet n "host" v
+        else
+          nameValuePair n v
+      )
+      (
+        removeAttrs
+          (
+            cfg.settings
+            // cfg.settings.branding
+            // optionalAttrs cfg.settings.oauth.enabled (renameOptions "oauth")
+          )
+          [
+            "branding"
+            "oauth"
+          ]
+      )
+  );
+
+  credentials = filterAttrsRecursive (n: v: isAttrs v || hasSuffix "File" n) {
+    settings = filteredSettings;
+    admin = cfg.admin;
+  };
+  credentials_systemd = mapAttrsRecursive (
+    path: _: "/run/credentials/bulwark.service/${concatStringsSep "_" path}"
+  ) credentials;
+
   brandingModule = {
     appName = mkOption {
       type = str;
@@ -664,6 +716,7 @@ in
         ];
         CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
         DevicePolicy = "closed";
+        LoadCredential = loadCredentials (flatten credentials);
         LockPersonality = true;
         MemoryDenyWriteExecute = false; # Does not work with node
         PrivateDevices = true;
@@ -701,34 +754,7 @@ in
             [
               {
                 name = "config.json";
-                path = format.generate "config.json" (
-                  lib.mapAttrs'
-                    (
-                      name: value:
-                      if name == "jmapServers" then
-                        flattenAttrSet name "id" value
-                      else if name == "domainBranding" then
-                        flattenAttrSet name "host" value
-                      else
-                        nameValuePair name value
-                    )
-                    (
-                      removeAttrs
-                        (
-                          cfg.settings
-                          // cfg.settings.branding
-                          // optionalAttrs cfg.settings.oauth.enabled (renameOptions "oauth")
-                        )
-                        [
-                          "branding"
-                          "oauth"
-                        ]
-                    )
-
-                  // {
-                    setupComplete = true;
-                  }
-                );
+                path = format.generate "config.json" (recursiveUpdate (filteredSettings // { setupComplete = true; }) credentials_systemd.settings);
               }
               {
                 name = "policy.json";
