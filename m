From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Fri, 31 Oct 2025 12:30:13 +0000
Message-ID: <456491.c3472893114@nixpkgs.nixlore.dev>
In-Reply-To: <456491@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#issuecomment-3472893114
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251031123013.lEs78lmJbuXJy9dxOWv8VAqidx01BvzIdXyeNoac_HY@z>

Thanks for creating this module.

I'm not sure if the outposts should share the module with the server/worker. They don't have very much in common and this might make it harder to differentiate if options apply to both or just one service kind or which service needs which settings.

I would like to be able to configure the server and worker with the same `services.authentik.environment` values, since they share most settings. (I'm not sure they should, but even the official documentation doesn't differentiate between them, so I just set them for both).
But setting the values in the shared environment would mean they are also passed to the outposts, which don't need any of them and could "leak" secrets.
The outposts also don't need to run as the same user as the backend, which would also increase the attack surface.

Moving the outposts to a different module would make this separation clearer.

This would be my suggestion for such a module, with parts taken from this PR and my own implementation as a base:
https://gist.github.com/B4dM4n/563375eb7893039cdb0cf61b353e7d43
(Disregard all RAC related options, they are WIP)

Another minor suggestion would the the usage of the `LoadCredential` systemd option to pass the secrets into the service environment. It avoids the shell script and has the benefit that the secret files don't have to be owned by the `authentik` user (systemd reads them with `root` permissions).

  LoadCredential.patch
```patch
diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
index 6fc60c808cec..5596607a461f 100644
--- a/nixos/modules/services/security/authentik.nix
+++ b/nixos/modules/services/security/authentik.nix
@@ -18,20 +18,14 @@ let
     mkIf
     ;

-  startupScript =
-    path: package: arg:
-    let
-      arg' = if arg == "" then "" else " ${arg}";
-      export = lib.attrsets.mapAttrsToList (key: path: "export ${key}=$(< \"${path}\")");
-      secretFiles = (lib.attrsets.attrByPath path { secretFiles = { }; } cfg).secretFiles;
-    in
-    if cfg.secretFiles == { } && secretFiles == { } then
-      "${lib.getExe package}${arg'}"
-    else
-      pkgs.writeShellScript "${package.pname}-env" ''
-        ${lib.strings.concatStringsSep "\n" (export cfg.secretFiles ++ export secretFiles)}
-        ${lib.getExe package}${arg'}
-      '';
+  secretsFor =
+    path: cfg.secretFiles // (lib.attrsets.attrByPath path { secretFiles = { }; } cfg).secretFiles;
+
+  credentialsEnv =
+    path: service:
+    lib.mapAttrs (name: file: "file:///run/credentials/${service}.service/${name}") (secretsFor path);
+
+  credentials = path: lib.mapAttrsToList (name: file: "${name}:${file}") (secretsFor path);

   commonServiceConfig = {
     Type = "simple";
@@ -109,10 +103,17 @@ let
       after = [ "network-online.target" ];
       requires = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
-      environment = cfg.environment // cfg.outposts.${name}.environment;
+      environment =
+        cfg.environment
+        // cfg.outposts.${name}.environment
+        // (credentialsEnv [ "outposts" name ] "authentik-${name}-outpost");
       serviceConfig = commonServiceConfig // {
-        ExecStart = startupScript [ "outposts" name ] cfg.outposts.${name}.package "";
+        ExecStart = lib.getExe cfg.outposts.${name}.package;
         EnvironmentFile = cfg.environmentFile;
+        LoadCredential = credentials [
+          "outposts"
+          name
+        ];
       };
     };
 in
@@ -287,10 +288,12 @@ in
       requires = after;
       inherit after;
       wantedBy = [ "multi-user.target" ];
-      environment = cfg.environment // cfg.server.environment;
+      environment =
+        cfg.environment // cfg.server.environment // (credentialsEnv [ "server" ] "authentik-server");
       serviceConfig = commonServiceConfig // {
-        ExecStart = startupScript [ "server" ] cfg.package "server";
+        ExecStart = "${lib.getExe cfg.package} server";
         EnvironmentFile = cfg.environmentFile;
+        LoadCredential = credentials [ "server" ];
       };
     };

@@ -299,10 +302,12 @@ in
       requires = after;
       inherit after;
       wantedBy = [ "multi-user.target" ];
-      environment = cfg.environment // cfg.worker.environment;
+      environment =
+        cfg.environment // cfg.worker.environment // (credentialsEnv [ "worker" ] "authentik-worker");
       serviceConfig = commonServiceConfig // {
-        ExecStart = startupScript [ "worker" ] cfg.package "worker";
+        ExecStart = "${lib.getExe cfg.package} worker";
         EnvironmentFile = cfg.environmentFile;
+        LoadCredential = credentials [ "worker" ];
       };
     };

```
