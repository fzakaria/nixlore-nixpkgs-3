From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/hans: clean up the options
Date: Tue, 15 Dec 2026 18:48:27 +0000
Message-ID: <602901.patch.0b95a028b5c6@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/0b95a028b5c623ae2a3845d17759c590cd515327
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a package option and clarify the option descriptions.

`clients.<name>.server` and `server.ip` no longer default to an empty
string, which only produced a service that fails to start.

`server.ip` is the network address of the tunnel, so it is now
`server.network`, and `respondToSystemPings` becomes `respondToPings`.
The old names keep working, with a warning.

extraArgs takes the additional command-line arguments as a list of
strings. extraConfig, a single string, keeps working but now causes a
warning.

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/services/networking/hans.nix    | 137 +++++++++++-------
 nixos/tests/hans.nix                          |   8 +-
 3 files changed, 96 insertions(+), 51 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 021707cf9b96..e0771a7332b0 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -57,6 +57,8 @@
 
 - `hans` was updated to 2.0.0, a rewrite in Rust. The `services.hans` module changed with it:
   - `passwordFile` is now required, since Hans 2.0.0 needs a passphrase.
+  - `server.ip` is renamed to `server.network`, and `server.respondToSystemPings` to `server.respondToPings`. The old names still work, with a warning.
+  - `extraArgs`, a list of command-line arguments, replaces the string `extraConfig`, which still works but is deprecated.
   - The module passes the passphrase with `--passphrase-file` instead of `-p`, so it no longer appears on the command line, and no longer passes `-f`.
 
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index a229fcdb3605..31b4e7f14018 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -7,26 +7,64 @@
 let
   cfg = config.services.hans;
   hansUser = "hans";
+
+  extraArgsOption = lib.mkOption {
+    type = lib.types.listOf lib.types.str;
+    default = [ ];
+    description = ''
+      Additional command-line arguments for Hans, added after those set by the
+      module.
+    '';
+    example = [ "-v" ];
+  };
+
+  extraConfigOption = lib.mkOption {
+    type = lib.types.str;
+    default = "";
+    description = ''
+      Additional command-line arguments for Hans as a single string.
+      Deprecated, use `extraArgs` instead.
+    '';
+    example = "-v";
+  };
+
+  passwordFileOption = lib.mkOption {
+    type = lib.types.str;
+    example = "/run/secrets/hans";
+    description = "File that contains the passphrase shared by client and server";
+  };
+
+  deprecatedExtraConfig = path: "${path}.extraConfig is deprecated, use ${path}.extraArgs instead.";
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "hans" "server" "ip" ]
+      [ "services" "hans" "server" "network" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "hans" "server" "respondToSystemPings" ]
+      [ "services" "hans" "server" "respondToPings" ]
+    )
+  ];
+
   options = {
     services.hans = {
+      package = lib.mkPackageOption pkgs "hans" { };
+
       clients = lib.mkOption {
         default = { };
         description = ''
-          Each attribute of this option defines a systemd service that
-          runs hans. Many or none may be defined.
-          The name of each service is
-          `hans-«name»`
-          where «name» is the name of the
-          corresponding attribute name.
+          Hans clients. Each attribute defines a systemd service `hans-<name>`
+          that runs one client.
         '';
         example = lib.literalExpression ''
           {
-            foo = {
+            home = {
               server = "192.0.2.1";
-              extraConfig = "-v";
-            }
+              passwordFile = "/run/secrets/hans";
+              extraArgs = [ "-v" ];
+            };
           }
         '';
         type = lib.types.attrsOf (
@@ -34,64 +72,61 @@ in
             options = {
               server = lib.mkOption {
                 type = lib.types.str;
-                default = "";
-                description = "IP address of server running hans";
+                description = "Host name or IP address of the server running Hans";
                 example = "192.0.2.1";
               };
 
-              extraConfig = lib.mkOption {
-                type = lib.types.str;
-                default = "";
-                description = "Additional command line parameters";
-                example = "-v";
-              };
-
-              passwordFile = lib.mkOption {
-                type = lib.types.str;
-                description = "File that contains password";
-              };
+              extraArgs = extraArgsOption;
+              extraConfig = extraConfigOption;
+              passwordFile = passwordFileOption;
             };
           }
         );
       };
 
       server = {
-        enable = lib.mkOption {
-          type = lib.types.bool;
-          default = false;
-          description = "enable hans server";
-        };
+        enable = lib.mkEnableOption "the Hans server";
 
-        ip = lib.mkOption {
+        network = lib.mkOption {
           type = lib.types.str;
-          default = "";
-          description = "The assigned ip range";
+          description = ''
+            /24 network for the tunnel, given by its address ending in .0. The
+            server uses .1 and assigns clients addresses starting at .100.
+          '';
           example = "198.51.100.0";
         };
 
-        respondToSystemPings = lib.mkOption {
+        respondToPings = lib.mkOption {
           type = lib.types.bool;
           default = false;
-          description = "Force hans respond to ordinary pings";
-        };
-
-        extraConfig = lib.mkOption {
-          type = lib.types.str;
-          default = "";
-          description = "Additional command line parameters";
-          example = "-v";
+          description = ''
+            Whether Hans answers ordinary pings in place of the kernel. The
+            kernel's echo replies are turned off.
+          '';
         };
 
-        passwordFile = lib.mkOption {
-          type = lib.types.str;
-          description = "File that contains password";
-        };
+        extraArgs = extraArgsOption;
+        extraConfig = extraConfigOption;
+        passwordFile = passwordFileOption;
       };
     };
   };
 
   config = lib.mkIf (cfg.server.enable || cfg.clients != { }) {
-    boot.kernel.sysctl = lib.optionalAttrs cfg.server.respondToSystemPings {
+    assertions = [
+      {
+        assertion = !cfg.server.enable || lib.hasSuffix ".0" cfg.server.network;
+        message = "services.hans.server.network must end in .0, like 198.51.100.0.";
+      }
+    ];
+
+    warnings =
+      lib.optional (cfg.server.extraConfig != "") (deprecatedExtraConfig "services.hans.server")
+      ++ lib.mapAttrsToList (name: _: deprecatedExtraConfig "services.hans.clients.${name}") (
+        lib.filterAttrs (_: client: client.extraConfig != "") cfg.clients
+      );
+
+    boot.kernel.sysctl = lib.optionalAttrs cfg.server.respondToPings {
       "net.ipv4.icmp_echo_ignore_all" = 1;
     };
 
@@ -100,11 +135,11 @@ in
     systemd.services =
       let
         createHansClientService = name: cfg: {
-          description = "hans client - ${name}";
+          description = "Hans client - ${name}";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
           script = toString [
-            "${pkgs.hans}/bin/hans"
+            "${lib.getExe config.services.hans.package}"
             "-u"
             hansUser
             cfg.extraConfig
@@ -112,6 +147,7 @@ in
             cfg.server
             "--passphrase-file"
             (lib.escapeShellArg cfg.passwordFile)
+            (lib.escapeShellArgs cfg.extraArgs)
           ];
           serviceConfig = {
             RestartSec = "30s";
@@ -126,19 +162,20 @@ in
       )
       // {
         hans = lib.mkIf (cfg.server.enable) {
-          description = "hans, ip over icmp server daemon";
+          description = "Hans server";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
           script = toString [
-            "${pkgs.hans}/bin/hans"
+            "${lib.getExe cfg.package}"
             "-u"
             hansUser
             cfg.server.extraConfig
             "-s"
-            cfg.server.ip
-            (lib.optionalString cfg.server.respondToSystemPings "-r")
+            cfg.server.network
+            (lib.optionalString cfg.server.respondToPings "-r")
             "--passphrase-file"
             (lib.escapeShellArg cfg.server.passwordFile)
+            (lib.escapeShellArgs cfg.server.extraArgs)
           ];
         };
       };
diff --git a/nixos/tests/hans.nix b/nixos/tests/hans.nix
index 3a5a0f45653e..1c7ba0946a35 100644
--- a/nixos/tests/hans.nix
+++ b/nixos/tests/hans.nix
@@ -10,7 +10,8 @@ in
     server = {
       services.hans.server = {
         enable = true;
-        ip = "10.1.2.0";
+        network = "10.1.2.0";
+        extraArgs = [ "-v" ];
         inherit passwordFile;
       };
     };
@@ -18,6 +19,7 @@ in
     client = {
       services.hans.clients.test = {
         server = "server";
+        extraArgs = [ "-v" ];
         inherit passwordFile;
       };
     };
@@ -31,5 +33,9 @@ in
     with subtest("the client gets an address and is reachable through the tunnel"):
         client.wait_until_succeeds("ip -4 addr show | grep -q 'inet 10.1.2.100/'", timeout=60)
         server.succeed("ping -c 3 -W 2 10.1.2.100")
+
+    with subtest("extraArgs reach the command line"):
+        server.succeed("pgrep -a -x hans | grep -q -- ' -v'")
+        client.succeed("pgrep -a -x hans | grep -q -- ' -v'")
   '';
 }
