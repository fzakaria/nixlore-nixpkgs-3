From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] wstunnel: move the command line options to generic modules
Date: Wed, 04 Nov 2026 22:10:59 +0000
Message-ID: <583340.patch.74c12421c0b3@nixpkgs.nixlore.dev>
In-Reply-To: <583340@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340/commits/74c12421c0b39b563bb613630b1749654507d9ca
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the options of `wstunnel server` and `wstunnel client` to
`modules/generic/pkgs/by-name/ws/wstunnel/commands`:
- `wstunnel.nix` has the shared options `package` and `settings`.
- `wstunnel/server.nix` has `listen` and the `restrict-to` setting.
- `wstunnel/client.nix` has `connectTo` and the `http-headers` setting.

`services.wstunnel.servers` and `services.wstunnel.clients` of NixOS use
these modules, and `ExecStart` is `portable.argv`. NixOS keeps the
options for systemd and ACME: `enable`, `autoStart`, `environmentFile`,
`useACMEHost` and `addNetBind`, and the default of `package`.

The option documentation and the arguments in `ExecStart` do not change.
Only the line breaks between the arguments are removed.

RFC 42 specifies that `settings` has the contents of a configuration file.
Here, `settings` has flags, so that every option keeps its path.

`wstunnel.nix` sets `portable.flagFormat` to the format of
`lib.cli.toCommandLineGNU`, and the subcommands use it to show `settings`.
Thus `portable.flags.foo` gives `--foo`, as `settings.foo` does.

Issue: https://github.com/NixOS/nixpkgs/issues/554965

Assisted-by: Claude:claude-opus-5-5
---
 .../by-name/ws/wstunnel/commands/wstunnel.nix |  80 ++++++++
 .../ws/wstunnel/commands/wstunnel/client.nix  |  57 ++++++
 .../ws/wstunnel/commands/wstunnel/server.nix  | 115 ++++++++++++
 .../modules/services/networking/wstunnel.nix  | 174 +-----------------
 pkgs/by-name/ws/wstunnel/package.nix          |   8 +
 5 files changed, 268 insertions(+), 166 deletions(-)
 create mode 100644 modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel.nix
 create mode 100644 modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/client.nix
 create mode 100644 modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/server.nix

diff --git a/modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel.nix b/modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel.nix
new file mode 100644
index 000000000000..fe148dadc522
--- /dev/null
+++ b/modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel.nix
@@ -0,0 +1,80 @@
+# The options of `wstunnel` that all of its subcommands share, in a module that
+# is not specific to a module class. `wstunnel` requires a subcommand, thus this
+# module does not give a complete command line. The module of each subcommand,
+# for example `wstunnel/server.nix`, imports this module.
+# `passthru.commandModules.wstunnel` of `pkgs.wstunnel` exposes it, thus a
+# consumer can add a subcommand that does not have a module. See "Modules of a
+# package" in the Nixpkgs manual for why it is in this directory.
+#
+# The consumer sets `package`. The module of each subcommand adds `settings`
+# to `portable.argv`, because a subcommand can change how a setting is shown.
+# `settings` and `portable.flags` use the same `portable.flagFormat`, thus
+# `portable.flags.foo` gives `--foo`, as `settings.foo` does.
+
+{
+  lib,
+  config,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mkOption
+    types
+    ;
+in
+{
+  imports = [
+    # Not `lib.genericModules`: the `lib` module argument may come from a
+    # different Nixpkgs version than this file.
+    (lib.modules.importApply ../../../../../../../lib/modules/generic/command-line.nix {
+      prefix = [ "portable" ];
+    })
+  ];
+
+  options = {
+    package = mkOption {
+      description = "The wstunnel package to use.";
+      type = types.package;
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf (
+          types.oneOf [
+            types.bool
+            types.int
+            types.str
+            (types.listOf types.str)
+          ]
+        );
+      };
+      default = { };
+      description = ''
+        Command line arguments to pass to `wstunnel`.
+        Attributes of the form `argName = true;` will be translated to `--argName`,
+        and `argName = \"value\"` to `--argName value`.
+      '';
+      example = {
+        "someNewOption" = true;
+        "someNewOptionWithValue" = "someValue";
+      };
+    };
+  };
+
+  config.portable = {
+    executable = getExe config.package;
+
+    # The format of `lib.cli.toCommandLineGNU`.
+    flagFormat =
+      flag:
+      let
+        isLong = lib.stringLength flag > 1;
+      in
+      {
+        option = if isLong then "--${flag}" else "-${flag}";
+        sep = if isLong then "=" else "";
+        explicitBool = false;
+      };
+  };
+}
diff --git a/modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/client.nix b/modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/client.nix
new file mode 100644
index 000000000000..d2e52d293362
--- /dev/null
+++ b/modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/client.nix
@@ -0,0 +1,57 @@
+# Command line of `wstunnel client`, in a module that is not specific to a
+# module class. The NixOS module `services.wstunnel` and
+# `passthru.commandModules.wstunnel.commands.client` of `pkgs.wstunnel` use it.
+# The options that all subcommands share are in `../wstunnel.nix`. See "Modules
+# of a package" in the Nixpkgs manual for why it is in this directory.
+
+{
+  lib,
+  config,
+  ...
+}:
+let
+  inherit (lib)
+    mkAfter
+    mkMerge
+    mkOption
+    mkOrder
+    types
+    ;
+in
+{
+  imports = [ ../wstunnel.nix ];
+
+  options = {
+    connectTo = mkOption {
+      description = "Server address and port to connect to.";
+      type = types.str;
+      example = "https://wstunnel.server.com:8443";
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        options = {
+          http-headers = mkOption {
+            type = types.coercedTo (types.attrsOf types.str) (lib.mapAttrsToList (n: v: "${n}:${v}")) (
+              types.listOf types.str
+            );
+            default = { };
+            example = {
+              "X-Some-Header" = "some-value";
+            };
+            description = ''
+              Custom headers to send in the upgrade request
+            '';
+          };
+        };
+      };
+    };
+  };
+
+  config.portable.argv = mkMerge [
+    [ "client" ]
+    # The flags of the subcommand come after it.
+    (mkOrder 1250 (lib.cli.toCommandLine config.portable.flagFormat config.settings))
+    (mkAfter [ config.connectTo ])
+  ];
+}
diff --git a/modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/server.nix b/modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/server.nix
new file mode 100644
index 000000000000..1f7e4c1e7ba6
--- /dev/null
+++ b/modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/server.nix
@@ -0,0 +1,115 @@
+# Command line of `wstunnel server`, in a module that is not specific to a
+# module class. The NixOS module `services.wstunnel` and
+# `passthru.commandModules.wstunnel.commands.server` of `pkgs.wstunnel` use it.
+# The options that all subcommands share are in `../wstunnel.nix`. See "Modules
+# of a package" in the Nixpkgs manual for why it is in this directory.
+
+{
+  lib,
+  config,
+  ...
+}:
+let
+  inherit (lib)
+    mkAfter
+    mkMerge
+    mkOption
+    mkOrder
+    types
+    ;
+  hostPortToString = { host, port, ... }: "${host}:${toString port}";
+in
+{
+  imports = [ ../wstunnel.nix ];
+
+  options = {
+    listen = mkOption {
+      description = ''
+        Address and port to listen on.
+        Setting the port to a value below 1024 will also give the process
+        the required `CAP_NET_BIND_SERVICE` capability.
+      '';
+      type = types.submodule {
+        options = {
+          host = mkOption {
+            description = "The hostname.";
+            type = types.str;
+          };
+          port = mkOption {
+            description = "The port.";
+            type = types.port;
+          };
+          enableHTTPS = mkOption {
+            description = "Use HTTPS for the tunnel server.";
+            type = types.bool;
+            default = true;
+          };
+        };
+      };
+      default =
+        { config, ... }:
+        {
+          host = "0.0.0.0";
+          port = if config.enableHTTPS then 443 else 80;
+        };
+      defaultText = lib.literalExpression ''
+        { config, ... }:
+        {
+          host = "0.0.0.0";
+          port = if config.enableHTTPS then 443 else 80;
+        }
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        options = {
+          restrict-to = mkOption {
+            type = types.listOf (
+              types.submodule {
+                options = {
+                  host = mkOption {
+                    description = "The hostname.";
+                    type = types.str;
+                  };
+                  port = mkOption {
+                    description = "The port.";
+                    type = types.port;
+                  };
+                };
+              }
+            );
+            default = [ ];
+            example = [
+              {
+                host = "127.0.0.1";
+                port = 51820;
+              }
+            ];
+            description = ''
+              Restrictions on the connections that the server will accept.
+              For more flexibility, and the possibility to also allow reverse tunnels,
+              look into the `restrict-config` option that takes a path to a yaml file.
+            '';
+          };
+        };
+      };
+    };
+  };
+
+  config.portable.argv = mkMerge [
+    [ "server" ]
+    # The flags of the subcommand come after it.
+    (mkOrder 1250 (
+      lib.cli.toCommandLine config.portable.flagFormat (
+        config.settings
+        // {
+          restrict-to = map hostPortToString config.settings.restrict-to;
+        }
+      )
+    ))
+    (mkAfter [
+      "${if config.listen.enableHTTPS then "wss" else "ws"}://${hostPortToString config.listen}"
+    ])
+  ];
+}
diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
index 8d20b37eeea8..0178454e7cda 100644
--- a/nixos/modules/services/networking/wstunnel.nix
+++ b/nixos/modules/services/networking/wstunnel.nix
@@ -8,35 +8,15 @@
 let
   cfg = config.services.wstunnel;
 
-  argsFormat = {
-    type =
-      let
-        inherit (lib.types)
-          attrsOf
-          listOf
-          oneOf
-          bool
-          int
-          str
-          ;
-      in
-      attrsOf (oneOf [
-        bool
-        int
-        str
-        (listOf str)
-      ]);
-    generate = lib.cli.toCommandLineShellGNU { };
-  };
-
-  hostPortToString = { host, port, ... }: "${host}:${toString port}";
-
   commonOptions = {
     enable = lib.mkEnableOption "this `wstunnel` instance" // {
       default = true;
     };
 
-    package = lib.mkPackageOption pkgs "wstunnel" { };
+    package = lib.mkOption {
+      default = pkgs.wstunnel;
+      defaultText = lib.literalExpression "pkgs.wstunnel";
+    };
 
     autoStart = lib.mkEnableOption "starting this wstunnel instance automatically" // {
       default = true;
@@ -67,6 +47,7 @@ let
     in
     {
       imports = [
+        ../../../../modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/server.nix
         ../../misc/assertions.nix
 
         (lib.mkRenamedOptionModule
@@ -98,44 +79,6 @@ let
           ];
 
       options = commonOptions // {
-        listen = lib.mkOption {
-          description = ''
-            Address and port to listen on.
-            Setting the port to a value below 1024 will also give the process
-            the required `CAP_NET_BIND_SERVICE` capability.
-          '';
-          type = lib.types.submodule {
-            options = {
-              host = lib.mkOption {
-                description = "The hostname.";
-                type = lib.types.str;
-              };
-              port = lib.mkOption {
-                description = "The port.";
-                type = lib.types.port;
-              };
-              enableHTTPS = lib.mkOption {
-                description = "Use HTTPS for the tunnel server.";
-                type = lib.types.bool;
-                default = true;
-              };
-            };
-          };
-          default =
-            { config, ... }:
-            {
-              host = "0.0.0.0";
-              port = if config.enableHTTPS then 443 else 80;
-            };
-          defaultText = lib.literalExpression ''
-            { config, ... }:
-            {
-              host = "0.0.0.0";
-              port = if config.enableHTTPS then 443 else 80;
-            }
-          '';
-        };
-
         useACMEHost = lib.mkOption {
           description = ''
             Use a certificate generated by the NixOS ACME module for the given host.
@@ -145,53 +88,6 @@ let
           default = null;
           example = "example.com";
         };
-
-        settings = lib.mkOption {
-          type = lib.types.submodule {
-            freeformType = argsFormat.type;
-
-            options = {
-              restrict-to = lib.mkOption {
-                type = lib.types.listOf (
-                  lib.types.submodule {
-                    options = {
-                      host = lib.mkOption {
-                        description = "The hostname.";
-                        type = lib.types.str;
-                      };
-                      port = lib.mkOption {
-                        description = "The port.";
-                        type = lib.types.port;
-                      };
-                    };
-                  }
-                );
-                default = [ ];
-                example = [
-                  {
-                    host = "127.0.0.1";
-                    port = 51820;
-                  }
-                ];
-                description = ''
-                  Restrictions on the connections that the server will accept.
-                  For more flexibility, and the possibility to also allow reverse tunnels,
-                  look into the `restrict-config` option that takes a path to a yaml file.
-                '';
-              };
-            };
-          };
-          default = { };
-          description = ''
-            Command line arguments to pass to `wstunnel`.
-            Attributes of the form `argName = true;` will be translated to `--argName`,
-            and `argName = \"value\"` to `--argName value`.
-          '';
-          example = {
-            "someNewOption" = true;
-            "someNewOptionWithValue" = "someValue";
-          };
-        };
       };
 
       config = {
@@ -206,6 +102,7 @@ let
     { config, ... }:
     {
       imports = [
+        ../../../../modules/generic/pkgs/by-name/ws/wstunnel/commands/wstunnel/client.nix
         ../../misc/assertions.nix
       ]
       ++
@@ -233,44 +130,7 @@ let
           ];
 
       options = commonOptions // {
-        connectTo = lib.mkOption {
-          description = "Server address and port to connect to.";
-          type = lib.types.str;
-          example = "https://wstunnel.server.com:8443";
-        };
-
         addNetBind = lib.mkEnableOption "Whether add CAP_NET_BIND_SERVICE to the tunnel service, this should be enabled if you want to bind port < 1024";
-
-        settings = lib.mkOption {
-          type = lib.types.submodule {
-            freeformType = argsFormat.type;
-
-            options = {
-              http-headers = lib.mkOption {
-                type = lib.types.coercedTo (lib.types.attrsOf lib.types.str) (lib.mapAttrsToList (
-                  n: v: "${n}:${v}"
-                )) (lib.types.listOf lib.types.str);
-                default = { };
-                example = {
-                  "X-Some-Header" = "some-value";
-                };
-                description = ''
-                  Custom headers to send in the upgrade request
-                '';
-              };
-            };
-          };
-          default = { };
-          description = ''
-            Command line arguments to pass to `wstunnel`.
-            Attributes of the form `argName = true;` will be translated to `--argName`,
-            and `argName = \"value\"` to `--argName value`.
-          '';
-          example = {
-            "someNewOption" = true;
-            "someNewOptionWithValue" = "someValue";
-          };
-        };
       };
     };
 
@@ -320,20 +180,7 @@ let
           RestartSteps = 20;
           RestartMaxDelaySec = "5min";
 
-          ExecStart =
-            let
-              convertedSettings = serverCfg.settings // {
-                restrict-to = lib.map hostPortToString serverCfg.settings.restrict-to;
-              };
-            in
-            ''
-              ${lib.getExe serverCfg.package} \
-                server \
-                ${argsFormat.generate convertedSettings} \
-                ${lib.escapeShellArg "${
-                  if serverCfg.listen.enableHTTPS then "wss" else "ws"
-                }://${hostPortToString serverCfg.listen}"}
-            '';
+          ExecStart = lib.escapeShellArgs serverCfg.portable.argv;
         };
       };
   };
@@ -381,12 +228,7 @@ let
         RestartSteps = 20;
         RestartMaxDelaySec = "5min";
 
-        ExecStart = ''
-          ${lib.getExe clientCfg.package} \
-            client \
-            ${argsFormat.generate clientCfg.settings} \
-            ${lib.escapeShellArg clientCfg.connectTo}
-        '';
+        ExecStart = lib.escapeShellArgs clientCfg.portable.argv;
       };
     };
   };
diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
index 1845cf99da0d..bea88ba55f49 100644
--- a/pkgs/by-name/ws/wstunnel/package.nix
+++ b/pkgs/by-name/ws/wstunnel/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   nix-update-script,
   versionCheckHook,
+  path,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -44,6 +45,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tests = {
       nixosTest = nixosTests.wstunnel;
     };
+    commandModules = lib.modules.commandTree {
+      # In `modules`, not in this directory, so that the sandbox that builds the
+      # option documentation contains it. See "Modules of a package" in the
+      # Nixpkgs manual.
+      directory = path + "/modules/generic/pkgs/by-name/ws/wstunnel/commands";
+      package = finalAttrs.finalPackage;
+    };
   };
 
   meta = {
