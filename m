From: "Kruemmelspalter" <kruemmelspalter@kruemmelspalter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Thu, 10 Dec 2026 20:29:55 +0000
Message-ID: <600487.patch.e060a0b0f5cf@nixpkgs.nixlore.dev>
In-Reply-To: <600487@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487/commits/e060a0b0f5cf30c569dbf51e61b481f26c992cf6
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also warn and replace old config names so that existing configs do not break
see https://matrix-construct.github.io/tuwunel/configuration/examples.html for the new config options
---
 doc/release-notes/rl-2705.section.md      |  2 +
 nixos/modules/services/matrix/tuwunel.nix | 89 ++++++++++++++++++++---
 nixos/tests/matrix/tuwunel.nix            | 11 +--
 3 files changed, 86 insertions(+), 16 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..e4f48e4efecd 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -83,6 +83,8 @@
 
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
 
+- `matrix-tuwunel` has been updated from 1.x to 2.x, where it changed its configuration from a flat set to a nested set, moving many options in the process. tuwunel currently still supports the old option names, which conflict with the new ones and will not be accepted starting version 3.x. The module defaults are now using the new option names. If both a new and an old option are set, the old option will take precedence. To update, look at the [new configuration reference](https://matrix-construct.github.io/tuwunel/configuration/examples.html) and update the config names accordingly.
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
index 6a17ac5f726d..725c4a5198f6 100644
--- a/nixos/modules/services/matrix/tuwunel.nix
+++ b/nixos/modules/services/matrix/tuwunel.nix
@@ -10,7 +10,67 @@ let
   defaultGroup = "tuwunel";
 
   format = pkgs.formats.toml { };
-  configFile = format.generate "tuwunel.toml" cfg.settings;
+  # renamed top-level options (tuwunel 1.x) to the nested options (tuwunel 2.x, see https://matrix-construct.github.io/tuwunel/configuration/examples.html)
+  # for each item of renames, if settings.global.${item.name} is set, then settings.global.<${item.value}...> will be removed so that the default doesn't conflict with it
+  # for example, if settings.global.address is set in a legacy config, then settings.global.http.listen.address, which would be set to a default by the submodule option definition and conflict with the former, will be removed from the settings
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
+  # values of `renames` if their respective name is set
+  pathsToRemove =
+    let
+      inherit (lib) attrsToList optionals hasAttr;
+      inherit (cfg.settings) global;
+    in
+    builtins.concatMap (item: optionals (hasAttr item.name global) [ ([ "global" ] ++ item.value) ]) (
+      attrsToList renames
+    );
+  removeAttrsNested =
+    paths: attrs:
+    lib.filterAttrsRecursive (_: v: v != null) (
+      lib.mapAttrsRecursive (path: value: if builtins.elem path paths then null else value) attrs
+    );
+  configFile = format.generate "tuwunel.toml" (removeAttrsNested pathsToRemove cfg.settings);
 in
 {
   meta.maintainers = with lib.maintainers; [
@@ -84,7 +144,7 @@ in
             example = "example.com";
             description = "The server_name is the name of this server. It is used as a suffix for user and room ids.";
           };
-          global.address = lib.mkOption {
+          global.http.listen.address = lib.mkOption {
             type = lib.types.nullOr (lib.types.listOf lib.types.nonEmptyStr);
             default = null;
             example = [
@@ -96,8 +156,8 @@ in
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
@@ -106,7 +166,7 @@ in
               instance running on this port.
             '';
           };
-          global.unix_socket_path = lib.mkOption {
+          global.http.listen.unix_socket_path = lib.mkOption {
             type = lib.types.nullOr lib.types.path;
             default = null;
             description = ''
@@ -116,17 +176,17 @@ in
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
@@ -139,19 +199,19 @@ in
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
@@ -193,6 +253,13 @@ in
       }
     ];
 
+    warnings = builtins.concatMap (
+      item:
+      lib.optionals (builtins.hasAttr item.name cfg.settings.global) [
+        "Option `services.tuwunel.settings.global.${item.name}` has been moved upstream to `<...>.settings.global.${builtins.concatStringsSep "." item.value}`"
+      ]
+    ) (lib.attrsToList renames);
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
