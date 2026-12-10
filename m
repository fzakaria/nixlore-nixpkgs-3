From: "Kruemmelspalter" <kruemmelspalter@kruemmelspalter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Thu, 10 Dec 2026 20:29:55 +0000
Message-ID: <600487.patch.56f3f269187e@nixpkgs.nixlore.dev>
In-Reply-To: <600487@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487/commits/56f3f269187e0ace5c2d85c6fde705dad9440994
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also warn and replace old config names so that existing configs do not break
see https://matrix-construct.github.io/tuwunel/configuration/examples.html for the new config options
---
 doc/release-notes/rl-2705.section.md      |   2 +
 nixos/modules/services/matrix/tuwunel.nix | 108 +++++++++++++++++++---
 nixos/tests/matrix/tuwunel.nix            |  11 ++-
 3 files changed, 103 insertions(+), 18 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 2f1cfcc0217f..c3702dc850ac 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -120,6 +120,8 @@
 
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
 
+- `matrix-tuwunel` has been updated from 1.x to 2.x, where it changed its configuration from a flat set to a nested set, moving many options in the process. tuwunel currently still supports the old option names, which conflict with the new ones and will not be accepted starting version 3.x. The module defaults are now using the new option names. If both a new and an old option are set, the old option will take precedence. To update, look at the [new configuration reference](https://matrix-construct.github.io/tuwunel/configuration/examples.html) and update the config names accordingly.
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 - `renode-bin` and `renode-unstable-bin` have been removed. Use `renode` and `renode-unstable`, which are built from source and also support `aarch64-linux`. The old names are deprecated aliases.
diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
index 6a17ac5f726d..ac9562d421a0 100644
--- a/nixos/modules/services/matrix/tuwunel.nix
+++ b/nixos/modules/services/matrix/tuwunel.nix
@@ -10,7 +10,88 @@ let
   defaultGroup = "tuwunel";
 
   format = pkgs.formats.toml { };
-  configFile = format.generate "tuwunel.toml" cfg.settings;
+  # renamed top-level options (tuwunel 1.x) to the nested options (tuwunel 2.x, see https://matrix-construct.github.io/tuwunel/configuration/examples.html)
+  # for each item of `renames`, settings.global.${item.name} will override the default of settings.global.<${item.value}...>. If both are set to different values, there will be an error. The old options will be removed, so that there aren't both options at the same time
+  renames = {
+    address = [
+      "http"
+      "listen"
+      "address"
+    ];
+    port = [
+      "http"
+      "listen"
+      "port"
+    ];
+    unix_socket_path = [
+      "http"
+      "listen"
+      "unix_socket_path"
+    ];
+    unix_socket_perms = [
+      "http"
+      "listen"
+      "unix_socket_perms"
+    ];
+    max_request_size = [
+      "http"
+      "max_request_size"
+    ];
+    allow_encryption = [
+      "encryption"
+      "allow"
+    ];
+    allow_federation = [
+      "federation"
+      "enable"
+    ];
+    allow_registration = [
+      "registration"
+      "enable"
+    ];
+    trusted_servers = [
+      "federation"
+      "keys"
+      "trusted_servers"
+    ];
+  };
+  renamedSettings =
+    builtins.foldl'
+      (
+        state@{ settings, warnings }:
+        rename:
+        if lib.hasAttr rename.name settings.global then
+          {
+            settings = lib.updateManyAttrsByPath [
+              {
+                path = [ "global" ] ++ rename.value;
+                update = _: settings.global.${rename.name};
+              }
+              {
+                path = [
+                  "global"
+                  rename.name
+                ];
+                update = _: null;
+              }
+            ] settings;
+            warnings = warnings ++ [
+              "Option `services.matrix-tuwunel.settings.global.${rename.name}` has been moved upstream to `<...>`.global.${builtins.concatStringsSep "." rename.value}"
+            ];
+          }
+        else
+          state
+      )
+      {
+        settings = cfg.settings;
+        warnings = [ ];
+      }
+      (lib.attrsToList renames);
+
+  configFile = format.generate "tuwunel.toml" (
+    # TOML does not allow null values, so we use null to omit those fields
+    lib.filterAttrsRecursive (_: v: v != null) renamedSettings.settings
+  );
 in
 {
   meta.maintainers = with lib.maintainers; [
@@ -84,7 +165,7 @@ in
             example = "example.com";
             description = "The server_name is the name of this server. It is used as a suffix for user and room ids.";
           };
-          global.address = lib.mkOption {
+          global.http.listen.address = lib.mkOption {
             type = lib.types.nullOr (lib.types.listOf lib.types.nonEmptyStr);
             default = null;
             example = [
@@ -96,8 +177,8 @@ in
               If set to `null`, tuwunel will listen on IPv4 and IPv6 localhost.
             '';
           };
-          global.port = lib.mkOption {
-            type = lib.types.listOf lib.types.port;
+          global.http.listen.port = lib.mkOption {
+            type = lib.types.either lib.types.port (lib.types.listOf lib.types.port);
             default = [ 6167 ];
             description = ''
               The port(s) tuwunel will be running on.
@@ -106,7 +187,7 @@ in
               instance running on this port.
             '';
           };
-          global.unix_socket_path = lib.mkOption {
+          global.http.listen.unix_socket_path = lib.mkOption {
             type = lib.types.nullOr lib.types.path;
             default = null;
             description = ''
@@ -116,17 +197,17 @@ in
               be set to a group your reverse proxy is part of.
             '';
           };
-          global.unix_socket_perms = lib.mkOption {
+          global.http.listen.unix_socket_perms = lib.mkOption {
             type = lib.types.ints.positive;
             default = 660;
             description = "The default permissions (in octal) to create the UNIX socket with.";
           };
-          global.max_request_size = lib.mkOption {
+          global.http.max_request_size = lib.mkOption {
             type = lib.types.ints.positive;
             default = 20000000;
             description = "Max request size in bytes. Don't forget to also change it in the proxy.";
           };
-          global.allow_registration = lib.mkOption {
+          global.registration.enable = lib.mkOption {
             type = lib.types.bool;
             default = false;
             description = ''
@@ -139,19 +220,19 @@ in
               is set to true, users can freely register.
             '';
           };
-          global.allow_encryption = lib.mkOption {
+          global.encryption.allow = lib.mkOption {
             type = lib.types.bool;
             default = true;
             description = "Whether new encrypted rooms can be created. Note: existing rooms will continue to work.";
           };
-          global.allow_federation = lib.mkOption {
+          global.federation.enable = lib.mkOption {
             type = lib.types.bool;
             default = true;
             description = ''
               Whether this server federates with other servers.
             '';
           };
-          global.trusted_servers = lib.mkOption {
+          global.federation.keys.trusted_servers = lib.mkOption {
             type = lib.types.listOf lib.types.nonEmptyStr;
             default = [ "matrix.org" ];
             description = ''
@@ -167,8 +248,7 @@ in
         };
       };
       default = { };
-      # TOML does not allow null values, so we use null to omit those fields
-      apply = lib.filterAttrsRecursive (_: v: v != null);
+
       description = ''
         Generates the tuwunel.toml configuration file. Refer to
         <https://matrix-construct.github.io/tuwunel/configuration.html>
@@ -193,6 +273,8 @@ in
       }
     ];
 
+    warnings = renamedSettings.warnings;
+
     users.users = lib.mkIf (cfg.user == defaultUser) {
       ${defaultUser} = {
         group = cfg.group;
diff --git a/nixos/tests/matrix/tuwunel.nix b/nixos/tests/matrix/tuwunel.nix
index b3d4e0105cf5..8177d9987005 100644
--- a/nixos/tests/matrix/tuwunel.nix
+++ b/nixos/tests/matrix/tuwunel.nix
@@ -12,9 +12,9 @@ in
         enable = true;
         settings.global = {
           server_name = name;
-          address = [ "0.0.0.0" ];
-          allow_registration = true;
-          yes_i_am_very_very_sure_i_want_an_open_registration_server_prone_to_abuse = true;
+          http.listen.address = [ "0.0.0.0" ];
+          registration.enable = true;
+          registration.yes_i_am_very_very_sure_i_want_an_open_registration_server_prone_to_abuse = true;
         };
         extraEnvironment.RUST_BACKTRACE = "yes";
       };
@@ -35,6 +35,7 @@ in
         group = "conduit";
         stateDirectory = "matrix-conduit";
         settings.global = {
+          # test if legacy 1.* options are still read correctly by tuwunel 2.* and no options are doubled
           server_name = name;
           address = [ "0.0.0.0" ];
           allow_registration = true;
@@ -121,8 +122,8 @@ in
           host1.wait_for_open_port(6167)
 
     with subtest("start tuwunel on host2"):
-          host1.wait_for_unit("tuwunel.service")
-          host1.wait_for_open_port(6167)
+          host2.wait_for_unit("tuwunel.service")
+          host2.wait_for_open_port(6167)
 
     with subtest("ensure messages can be sent to servers"):
           client.succeed("do_test host1 >&2")
