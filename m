From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/hans: clean up the options
Date: Tue, 15 Dec 2026 18:48:27 +0000
Message-ID: <602901.patch.1d617f648dce@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/1d617f648dce4a2e0952ffee911a1f510517c235
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215184827.BYLa3sY-KrAEfsyI9s6KhrMRYpt2MDlOXxEKylMREmY@z>

- Adds a package option.
- Renames server.ip to server.network, as it refers to the allocated network,
  not the server IP address.
- Renames server.respondToSystemPings to server.respondToPings.
- Moves away from taking additional command line arguments as a string in
  server.extraConfig and clients.<name>.extraConfig. Takes them as a list of
  strings in server.extraArgs and clients.<name>.extraArgs instead.

The old options still work while emitting a warning.

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/modules/services/networking/hans.nix | 137 +++++++++++++--------
 1 file changed, 87 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index a229fcdb3605..c80a5fb5933d 100644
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
+            Network address of the tunnel, ending in .0. The network is a /24;
+            the server uses .1 and assigns clients addresses starting at .100.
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
