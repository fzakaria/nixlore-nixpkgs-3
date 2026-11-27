From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.23.0, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Fri, 27 Nov 2026 17:10:09 +0000
Message-ID: <574920.rc4722033961@nixpkgs.nixlore.dev>
In-Reply-To: <574920.rc4721929052@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev> <574920.rc4721929052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#discussion_r4722033961
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127171009.9z7Q5cqmulgBETKt1IG7qMUGfuv9dfA3A7D4aqBt2-I@z>

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -28,23 +39,54 @@ let
> [...]
> +    parent_name: v:
> +    mapAttrs' (child_name: child_value: nameValuePair "${parent_name}_${child_name}" child_value) v;
> +  flatten =
> +    attrs: concatMapAttrs (n: v: if isAttrs v then flatten (merge_level n v) else { ${n} = v; }) attrs;
> +
> +  credentials = filterAttrsRecursive (n: v: isAttrs v || (hasSuffix "File" n && v != null)) {
> +    settings =
> +      removeAttrs

This seems to do the job:

```diff
diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 141d357e1e10..d3212520257d 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -69,18 +69,21 @@ let
   flatten =
     attrs: concatMapAttrs (n: v: if isAttrs v then flatten (merge_level n v) else { ${n} = v; }) attrs;
 
+  filteredSettings = (
+    removeAttrs
+      (
+        cfg.settings
+        // cfg.settings.branding
+        // optionalAttrs cfg.settings.oauth.enabled (renameOptions "oauth")
+      )
+      [
+        "branding"
+        "oauth"
+      ]
+  );
+
   credentials = filterAttrsRecursive (n: v: isAttrs v || (hasSuffix "File" n && v != null)) {
-    settings =
-      removeAttrs
-        (
-          cfg.settings
-          // cfg.settings.branding
-          // optionalAttrs cfg.settings.oauth.enabled (renameOptions "oauth")
-        )
-        [
-          "branding"
-          "oauth"
-        ];
+    settings = filteredSettings;
     admin = cfg.admin;
   };
   credentials_systemd = mapAttrsRecursive (
@@ -778,28 +782,15 @@ in
         let
           config-json = format.generate "config.json" (
             recursiveUpdate (filterConfig (
-              lib.mapAttrs'
-                (
-                  n: v:
-                  if n == "jmapServers" then
-                    flattenAttrSet n "id" v
-                  else if n == "domainBranding" then
-                    flattenAttrSet n "host" v
-                  else
-                    nameValuePair n v
-                )
-                (
-                  removeAttrs
-                    (
-                      cfg.settings
-                      // cfg.settings.branding
-                      // optionalAttrs cfg.settings.oauth.enabled (renameOptions "oauth")
-                    )
-                    [
-                      "branding"
-                      "oauth"
-                    ]
-                )
+              lib.mapAttrs' (
+                n: v:
+                if n == "jmapServers" then
+                  flattenAttrSet n "id" v
+                else if n == "domainBranding" then
+                  flattenAttrSet n "host" v
+                else
+                  nameValuePair n v
+              ) filteredSettings
               // {
                 setupComplete = true;
               }
```
