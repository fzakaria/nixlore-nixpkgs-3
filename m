From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/quake3-server: add secrets option
Date: Wed, 23 Dec 2026 11:58:54 +0000
Message-ID: <606379.patch.79214a79011f@nixpkgs.nixlore.dev>
In-Reply-To: <606379@nixpkgs.nixlore.dev>
References: <606379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606379/commits/79214a79011f029be5e4e440a6e3da5202a0ee97
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   6 +
 .../modules/services/games/quake3-server.nix  | 128 ++++++++++++++----
 2 files changed, 107 insertions(+), 27 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d85eb4a4746a..7633aeefac95 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -644,6 +644,12 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `services.quake3-server` supports loading secret cvars such as `rconPassword`
+  and `sv_privatePassword` from files via
+  [`services.quake3-server.secrets`](#opt-services.quake3-server.secrets).
+  Values are passed to the service with systemd credentials and written to a
+  runtime config file instead of the Nix store.
+
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
index a57535c88a3a..8fb1b6f0db52 100644
--- a/nixos/modules/services/games/quake3-server.nix
+++ b/nixos/modules/services/games/quake3-server.nix
@@ -7,6 +7,7 @@
 
 let
   inherit (lib)
+    literalExpression
     literalMD
     mkEnableOption
     mkIf
@@ -28,6 +29,35 @@ let
     ${cfg.extraConfig}
   '';
 
+  baseq3InStore = builtins.typeOf cfg.baseq3 == "set";
+  hasSecrets = cfg.secrets != { };
+  runtimeHome = "/run/quake3-server";
+
+  configScript = pkgs.writeShellScript "quake3-config" ''
+    set -eu
+    export PATH=${lib.makeBinPath [ pkgs.coreutils ]}:$PATH
+
+    runtimeHome="$RUNTIME_DIRECTORY"
+    baseq3Dir="$runtimeHome/.q3a/baseq3"
+    baseq3Source=${
+      lib.escapeShellArg (if baseq3InStore then "${home}/.q3a/baseq3" else "${cfg.baseq3}/.q3a/baseq3")
+    }
+    mkdir -p "$baseq3Dir"
+
+    for file in "$baseq3Source"/*.pk3; do
+      [ -e "$file" ] || continue
+      ln -s "$file" "$baseq3Dir/$(basename "$file")"
+    done
+
+    cp ${configFile} "$baseq3Dir/nix.cfg"
+    chmod 600 "$baseq3Dir/nix.cfg"
+    ${lib.concatStrings (
+      lib.mapAttrsToList (name: _: ''
+        printf 'seta %s "%s"\n' ${lib.escapeShellArg name} "$(cat "$CREDENTIALS_DIRECTORY"/${lib.escapeShellArg name})" >> "$baseq3Dir/nix.cfg"
+      '') cfg.secrets
+    )}
+  '';
+
   defaultBaseq3 = pkgs.requireFile rec {
     name = "baseq3";
     hashMode = "recursive";
@@ -110,6 +140,30 @@ in
           archive-flagged cvars – the vast majority of server settings).
           Note that options changed via RCON will not be persisted. To list
           all possible options, use "cvarlist 1" via RCON.
+
+          For secret cvars such as `rconPassword` or `sv_privatePassword`, use
+          {option}`services.quake3-server.secrets` instead.
+        '';
+      };
+
+      secrets = mkOption {
+        type = types.attrsOf types.externalPath;
+        default = { };
+        example = literalExpression ''
+          {
+            rconPassword = "/run/secrets/quake3-rcon-password";
+            sv_privatePassword = "/run/secrets/quake3-private-password";
+          }
+        '';
+        description = ''
+          Quake 3 cvars whose values are read from secret files at service
+          start. Each key is written as a `seta` cvar and its value is read
+          from the given file using systemd's `LoadCredential`, so the secret
+          never appears in the Nix store.
+
+          Do not put secrets such as `rconPassword` or `sv_privatePassword`
+          in {option}`services.quake3-server.settings` or
+          {option}`services.quake3-server.extraConfig`.
         '';
       };
 
@@ -148,33 +202,53 @@ in
     };
   };
 
-  config =
-    let
-      baseq3InStore = builtins.typeOf cfg.baseq3 == "set";
-    in
-    mkIf cfg.enable {
-      networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ cfg.settings.net_port ];
-
-      systemd.services.q3ds = {
-        description = "Quake 3 dedicated server";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-
-        environment.HOME = if baseq3InStore then home else cfg.baseq3;
-
-        serviceConfig = with lib; {
-          Restart = "always";
-          DynamicUser = true;
-          WorkingDirectory = if baseq3InStore then home else cfg.baseq3;
-
-          # It is possible to alter configuration files via RCON. To ensure reproducibility we have to prevent this
-          ReadOnlyPaths = if baseq3InStore then home else cfg.baseq3;
-          ExecStartPre = optionalString (
-            !baseq3InStore
-          ) "+${pkgs.coreutils}/bin/cp ${configFile} ${cfg.baseq3}/.q3a/baseq3/nix.cfg";
-
-          ExecStart = "${cfg.package}/bin/ioq3ded +exec nix.cfg";
-        };
+  config = mkIf cfg.enable {
+    assertions = lib.mapAttrsToList (name: _: {
+      assertion = !(builtins.hasAttr name cfg.settings);
+      message = "services.quake3-server: `${name}` cannot be set in both `settings` and `secrets`.";
+    }) cfg.secrets;
+
+    networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ cfg.settings.net_port ];
+
+    systemd.services.q3ds = {
+      description = "Quake 3 dedicated server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      environment.HOME =
+        if hasSecrets then
+          runtimeHome
+        else if baseq3InStore then
+          home
+        else
+          cfg.baseq3;
+
+      serviceConfig = with lib; {
+        Restart = "always";
+        DynamicUser = true;
+        WorkingDirectory =
+          if hasSecrets then
+            runtimeHome
+          else if baseq3InStore then
+            home
+          else
+            cfg.baseq3;
+        RuntimeDirectory = mkIf hasSecrets "quake3-server";
+        RuntimeDirectoryMode = mkIf hasSecrets "0700";
+        LoadCredential = mkIf hasSecrets (mapAttrsToList (name: path: "${name}:${path}") cfg.secrets);
+
+        # It is possible to alter configuration files via RCON. To ensure reproducibility we have to prevent this
+        ReadOnlyPaths = if baseq3InStore then home else cfg.baseq3;
+        ExecStartPre =
+          if hasSecrets then
+            "${configScript}"
+          else
+            optionalString (
+              !baseq3InStore
+            ) "+${pkgs.coreutils}/bin/cp ${configFile} ${cfg.baseq3}/.q3a/baseq3/nix.cfg";
+
+        ExecStart = "${cfg.package}/bin/ioq3ded +exec nix.cfg";
       };
     };
+  };
 }
