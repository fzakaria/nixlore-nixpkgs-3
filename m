From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Mon, 12 Aug 2019 15:40:57 +0000
Message-ID: <64309.c520478571@nixpkgs.nixlore.dev>
In-Reply-To: <64309@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#issuecomment-520478571
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And while testing this I found these changes necessary too:
```diff
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index faa2ea82181..6228c95ae91 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -258,8 +258,18 @@ with lib;
     (mkRenamedOptionModule [ "networking" "resolvconfOptions" ] [ "networking" "resolvconf" "extraOptions" ])
 
     # Redshift
-    (mkAliasOptionModule [ "services" "redshift" "latitude" ] [ "location" "latitude" ])
-    (mkAliasOptionModule [ "services" "redshift" "longitude" ] [ "location" "longitude" ])
+    (mkChangedOptionModule [ "services" "redshift" "latitude" ] [ "location" "latitude" ]
+      (config:
+        let value = getAttrFromPath [ "services" "redshift" "latitude" ] config;
+        in if value == null then
+          throw "services.redshift.latitude is set to null, you can remove this"
+          else builtins.fromJSON value))
+    (mkChangedOptionModule [ "services" "redshift" "longitude" ] [ "location" "longitude" ]
+      (config:
+        let value = getAttrFromPath [ "services" "redshift" "longitude" ] config;
+        in if value == null then
+          throw "services.redshift.longitude is set to null, you can remove this"
+          else builtins.fromJSON value))
 
   ] ++ (flip map [ "blackboxExporter" "collectdExporter" "fritzboxExporter"
                    "jsonExporter" "minioExporter" "nginxExporter" "nodeExporter"
diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
index e46c70e5f3b..55f8f75021b 100644
--- a/nixos/modules/services/x11/redshift.nix
+++ b/nixos/modules/services/x11/redshift.nix
@@ -89,7 +89,7 @@ in {
     systemd.user.services.redshift =
     let
       providerString = if lcfg.provider == "manual"
-        then "${lcfg.latitude}:${lcfg.longitude}"
+        then "${toString lcfg.latitude}:${toString lcfg.longitude}"
         else lcfg.provider;
     in
     {
```

The first one to convert from the strings services.redshift.* to the float options location.*, and the second one to have the floats be turned to strings in redshift
