From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Declarative_systemd-nspawn_container_service_(Debian)_fails?= =?utf-8?q?_to_build_with_error:_attribute_=E2=80=98instances=E2=80=99_mis?= =?utf-8?q?sing?=
Date: Fri, 21 Apr 2017 21:45:35 +0000
Message-ID: <25097.c296312790@nixpkgs.nixlore.dev>
In-Reply-To: <25097@nixpkgs.nixlore.dev>
References: <25097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25097#issuecomment-296312790
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't related to your configuration, that's bug in nspawn module. I have an evaluation fix, sharing it, but note I'm not very familiar with logic behind nspawn (and systemd) module.
```
diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index f765db2..aa417e8 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -41,7 +41,7 @@ let
   ];

   instanceOptions = {
-    options = {
+    options = (import ./systemd-unit-options.nix { inherit config lib; }).sharedOptions // {

       execConfig = mkOption {
         default = {};
@@ -82,7 +82,8 @@ let

   };

-  instanceToUnit = name: def:
+  instanceToUnit = name: def:
+    let base =
     { text = ''
       [Exec]
       ${attrsToSection def.execConfig}
@@ -92,8 +93,9 @@ let

       [Network]
       ${attrsToSection def.networkConfig}
-    '';
-    };
+      '';
+    } // def;
+    in base // { unit = makeUnit name base; };

 in {

@@ -109,7 +111,7 @@ in {

   config =
     let
-      units = mapAttrs' (n: v: nameValuePair "${n}.nspawn" (instanceToUnit n v)) cfg.instances;
+      units = mapAttrs' (n: v: nameValuePair "${n}.nspawn" (instanceToUnit n v)) cfg;
     in mkIf (cfg != {}) {

       environment.etc."systemd/nspawn".source = generateUnits "nspawn" units [] [];
```
You may try to apply this patch to your's checkout of nixpkgs
