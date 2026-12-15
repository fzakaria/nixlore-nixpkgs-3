From: "Channing He" <channinghey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/komodo-periphery: remove passkeyFiles
Date: Tue, 15 Dec 2026 03:14:57 +0000
Message-ID: <602619.patch.d5b05ce1926d@nixpkgs.nixlore.dev>
In-Reply-To: <602619@nixpkgs.nixlore.dev>
References: <602619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602619/commits/d5b05ce1926d5aee92b6f380c7044353f537ab6f
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2705.section.md   |  6 +-
 .../services/admin/komodo-periphery.nix       | 62 +++++++++----------
 2 files changed, 34 insertions(+), 34 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 4b4387d9e31a..eddb78b6e479 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -40,7 +40,11 @@
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
-- `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` no longer has any effect. Configure `services.komodo-periphery.auth.corePublicKeys` instead. On first start, Core encrypts the data it stores in its database, and Core and Periphery add a post-quantum key to their private key files. Komodo 2.3 cannot read either change. Back up the database and the private key files before upgrading. To roll back to Komodo 2.3, restore both backups. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
+- `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and setting `services.komodo-periphery.passkeyFiles` is now an evaluation error. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) to the public key of Core before upgrading. Core shows it on the Komodo Settings page. Periphery 2.4 also ignores `PERIPHERY_PASSKEYS` and `PERIPHERY_PASSKEYS_FILE` in [](#opt-services.komodo-periphery.environment) and [](#opt-services.komodo-periphery.environmentFile), and `passkeys` in [](#opt-services.komodo-periphery.extraSettings) and [](#opt-services.komodo-periphery.configFile).
+
+  Without `auth.corePublicKeys`, Periphery trusts the first Core that connects and pins its public key in `keys/core.pub` under [](#opt-services.komodo-periphery.rootDirectory). On an inbound Periphery, any client that reaches the port first is pinned as Core. Until Core connects, allow only Core to reach the port, for example with [](#opt-services.komodo-periphery.inbound.allowedIps). To trust another Core, write its public key to `keys/core.pub` and restart Periphery.
+
+  On first start, Core encrypts the data it stores in its database, and Core and Periphery add a post-quantum key to their private key files. Komodo 2.3 cannot read either change. Back up the database and the private key files before upgrading. To roll back to Komodo 2.3, restore both backups. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
 
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
index 848409746720..01a57ea0520e 100644
--- a/nixos/modules/services/admin/komodo-periphery.nix
+++ b/nixos/modules/services/admin/komodo-periphery.nix
@@ -37,8 +37,6 @@ let
         # When a private key is explicitly configured, it's passed via env var.
         # Otherwise, use the default file path so Periphery auto-generates a key.
         private_key = if !hasAnyPrivateKey then "file:${cfg.rootDirectory}/keys/periphery.key" else "";
-        core_public_keys = [ ];
-        passkeys = [ ];
 
         server_enabled = actualServerEnabled;
         port = cfg.inbound.port;
@@ -49,7 +47,6 @@ let
       // {
         core_address = cfg.outbound.coreAddress;
         connect_as = cfg.outbound.connectAs;
-        onboarding_key = "";
       }
       // {
         logging = {
@@ -68,6 +65,13 @@ let
     in
     lib.filterAttrsRecursive (_: v: v != null && v != { } && v != [ ] && v != "") baseSettings;
 
+  passkeyRemoval = ''
+    Komodo 2.4 removed passkey authentication. Set services.komodo-periphery.auth.corePublicKeys
+    to the public key of Core, shown on the Komodo Settings page. Without it, Periphery trusts
+    the first Core that connects. On an inbound Periphery, allow only Core to reach the port
+    until Core connects.
+  '';
+
   configFile =
     if cfg.configFile == null then
       settingsFormat.generate "komodo-periphery.toml" genFinalSettings
@@ -108,9 +112,8 @@ in
       [ "services" "komodo-periphery" "disableContainerExec" ]
       [ "services" "komodo-periphery" "disableContainerTerminals" ]
     )
-    (mkRemovedOptionModule [ "services" "komodo-periphery" "passkeys" ]
-      "services.komodo-periphery.passkeys has been removed. Use passkeyFiles for v1.X compatibility, or migrate to auth.privateKey and auth.corePublicKeys (v2.0+)."
-    )
+    (mkRemovedOptionModule [ "services" "komodo-periphery" "passkeys" ] passkeyRemoval)
+    (mkRemovedOptionModule [ "services" "komodo-periphery" "passkeyFiles" ] passkeyRemoval)
     (mkRemovedOptionModule [ "services" "komodo-periphery" "outbound" "onboardingKey" ]
       "services.komodo-periphery.outbound.onboardingKey has been removed. Use outbound.onboardingKeyFile instead for better security."
     )
@@ -252,17 +255,6 @@ in
       description = "(v2.0+) Enable human-readable startup config log (multi-line).";
     };
 
-    passkeyFiles = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      description = ''
-        Path to file containing passkeys (v1.X compatibility).
-        This will be passed via `PERIPHERY_PASSKEYS_FILE` environment variable.
-        Consider migrating to the new v2.0+ authentication mechanism.
-      '';
-      example = "/run/secrets/komodo-passkey";
-    };
-
     extraSettings = lib.mkOption {
       type = settingsFormat.type;
       default = { };
@@ -338,29 +330,36 @@ in
         description = ''
           (v2.0+) Private key used with the Noise handshake.
 
-          Use `file:/path/to/file` prefix to load from a file. If the file doesn't exist,
-          Periphery will generate and write a new key to the path.
+          Use the `file:/path/to/file` prefix to load the key from a file. Periphery generates the key
+          if the file does not exist. If empty, Periphery uses `file:''${rootDirectory}/keys/periphery.key`.
 
-          If empty, defaults to `file:''${rootDirectory}/keys/periphery.key`.
-        '';
-        example = lib.literalExpression ''
-          # Reference a secret file
-          "file:''${config.age.secrets.komodo-private-key.path}"
+          Komodo 2.4 adds a post-quantum key to the key file at startup, except to a file without
+          write permission or under `/run/secrets/`. Key rotation writes beside the key file, so it
+          needs a writable directory and skips `/run/secrets/`. An inline key gets neither, and is
+          stored in the Nix store: use it for testing only.
 
-          # Or direct path
-          "file:/run/secrets/komodo-private-key"
+          See <https://komo.do/docs/setup/connect-servers> for the key formats.
         '';
+        example = "file:/var/lib/komodo-periphery/keys/custom.key";
       };
 
       corePublicKeys = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         default = [ ];
         description = ''
-          (v2.0+) Accepted public keys to allow Core(s) to connect.
-          Accepts Spki base64 DER directly or can reference files using `file:/path/to/core.pub` prefix.
-          You can mix direct keys and file references.
+          (v2.0+) Public keys of the Cores that Periphery accepts, on inbound and outbound connections.
+          Accepts a key directly, or a file with the `file:/path/to/core.pub` prefix.
 
-          For better security, use the `file:` prefix to reference secret files.
+          If empty, Periphery trusts the first Core that connects and pins its public key in
+          `''${rootDirectory}/keys/core.pub`. On an inbound Periphery, any client that reaches the
+          port first is pinned as Core: until Core connects, allow only Core to reach the port.
+          To trust another Core, write its public key to that file and restart Periphery.
+
+          A key set inline here, or in a file whose directory Periphery cannot write, aborts a Core
+          key rotation (`RotateCoreKeys`), and Core keeps its old key. Disable this Server in Komodo
+          for the rotation, then set Core's new key here and enable the Server again.
+
+          See <https://komo.do/docs/setup/connect-servers>.
         '';
         example = lib.literalExpression ''
           [
@@ -599,9 +598,6 @@ in
           // lib.optionalAttrs (cfg.dockerHost != null) {
             DOCKER_HOST = cfg.dockerHost;
           }
-          // lib.optionalAttrs (cfg.passkeyFiles != null) {
-            PERIPHERY_PASSKEYS_FILE = cfg.passkeyFiles;
-          }
           // lib.optionalAttrs (cfg.auth.privateKey != "") {
             PERIPHERY_PRIVATE_KEY = cfg.auth.privateKey;
           }
