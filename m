From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ghostunnel: move the command line options to generic modules
Date: Wed, 04 Nov 2026 22:10:58 +0000
Message-ID: <583340.patch.427a5835e1ed@nixpkgs.nixlore.dev>
In-Reply-To: <583340@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340/commits/427a5835e1ed01f5009cfa82465480d21fdc94ac
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the options of `ghostunnel server` to
`modules/generic/pkgs/by-name/gh/ghostunnel/commands`:
- `ghostunnel.nix` has the options that all subcommands share:
  `package`, `keystore`, `cert`, `key` and `cacert`. It puts
  `--disable-landlock` before the subcommand, and sets `credentials` to
  the files that are not `null`.
- `ghostunnel/server.nix` has the options of `ghostunnel server` and the
  access control assertion.

The modular service and `services.ghostunnel` of NixOS both use
`ghostunnel/server.nix`. Each keeps `extraArguments` and the delivery of
`credentials` as systemd credentials, because these are different in
each. NixOS gets the new option
`services.ghostunnel.servers.<name>.package`, with the default
`services.ghostunnel.package`.

The credential flags and `LoadCredential` entries are now in
alphabetical order. In NixOS, the credential flags now come after
`server`, as in the modular service. `ghostunnel` accepts them there.

Issue: https://github.com/NixOS/nixpkgs/issues/554965

Assisted-by: Claude:claude-opus-5-5
---
 .../gh/ghostunnel/commands/ghostunnel.nix     | 116 ++++++++++
 .../ghostunnel/commands/ghostunnel/server.nix | 149 ++++++++++++
 .../services/networking/ghostunnel.nix        | 195 ++--------------
 pkgs/by-name/gh/ghostunnel/package.nix        |  14 +-
 pkgs/by-name/gh/ghostunnel/service.nix        | 217 +++---------------
 5 files changed, 328 insertions(+), 363 deletions(-)
 create mode 100644 modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel.nix
 create mode 100644 modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel/server.nix

diff --git a/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel.nix b/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel.nix
new file mode 100644
index 000000000000..11d6271b497f
--- /dev/null
+++ b/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel.nix
@@ -0,0 +1,116 @@
+# The options of `ghostunnel` that all of its subcommands share, in a module
+# that is not specific to a module class. `ghostunnel` requires a subcommand,
+# thus this module does not give a complete command line. The module of each
+# subcommand, for example `ghostunnel/server.nix`, imports this module.
+# `passthru.commandModules.ghostunnel` of `pkgs.ghostunnel` exposes it, thus a
+# consumer can add a subcommand that does not have a module. See "Modules of a
+# package" in the Nixpkgs manual for why it is in this directory.
+#
+# The consumer sets `package` and gives `assertions` and `warnings` to the root
+# of its configuration. The consumer also gives the files in
+# `credentials` to the program, for example as systemd credentials. Thus this
+# module does not add them to `portable.argv`.
+
+{
+  lib,
+  config,
+  ...
+}:
+let
+  inherit (lib)
+    filterAttrs
+    getExe'
+    mkBefore
+    mkOption
+    types
+    ;
+in
+{
+  imports = [
+    # Not `lib.genericModules`: the `lib` module argument may come from a
+    # different Nixpkgs version than this file.
+    ../../../../../../../lib/modules/generic/assertions.nix
+    (lib.modules.importApply ../../../../../../../lib/modules/generic/command-line.nix {
+      prefix = [ "portable" ];
+    })
+  ];
+
+  options = {
+    package = mkOption {
+      description = "Package to use for ghostunnel.";
+      type = types.package;
+    };
+
+    keystore = mkOption {
+      description = ''
+        Path to keystore (combined PEM with cert/key, or PKCS12 keystore).
+
+        NB: storepass is not supported because it would expose credentials via `/proc/*/cmdline`.
+
+        Specify this or `cert` and `key`.
+      '';
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    cert = mkOption {
+      description = ''
+        Path to certificate (PEM with certificate chain).
+
+        Not required if `keystore` is set.
+      '';
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    key = mkOption {
+      description = ''
+        Path to certificate private key (PEM with private key).
+
+        Not required if `keystore` is set.
+      '';
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    cacert = mkOption {
+      description = ''
+        Path to CA bundle file (PEM/X509). Uses system trust store if `null`.
+      '';
+      type = types.nullOr types.str;
+    };
+
+    credentials = mkOption {
+      description = ''
+        Files to give to the program, by the name of the flag.
+        For each `name = path`, the consumer makes `path` available to the
+        program and adds `--name=<location>` to the command line.
+
+        This option is set from `keystore`, `cert`, `key` and `cacert`.
+      '';
+      type = types.attrsOf types.str;
+      readOnly = true;
+      internal = true;
+    };
+  };
+
+  config = {
+    credentials = filterAttrs (_: path: path != null) {
+      inherit (config)
+        keystore
+        cert
+        key
+        cacert
+        ;
+    };
+
+    portable.executable = getExe' config.package "ghostunnel";
+
+    # The flags of `ghostunnel` come before the subcommand.
+    portable.argv = mkBefore [
+      # ghostunnel's landlock rules don't like reading the CA certs from /etc
+      # because they are links to /nix/store, which isn't part of its rules
+      "--disable-landlock"
+    ];
+  };
+}
diff --git a/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel/server.nix b/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel/server.nix
new file mode 100644
index 000000000000..62c3106a8775
--- /dev/null
+++ b/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel/server.nix
@@ -0,0 +1,149 @@
+# Command line of `ghostunnel server`, in a module that is not specific to a
+# module class. `pkgs/by-name/gh/ghostunnel/service.nix`, the NixOS module
+# `services.ghostunnel` and `passthru.commandModules.ghostunnel.commands.server`
+# of `pkgs.ghostunnel` use it. The options that all subcommands share are in
+# `../ghostunnel.nix`. See "Modules of a package" in the Nixpkgs manual for why
+# it is in this directory.
+#
+# The consumer sets `package` and gives `assertions` and `warnings` to the root
+# of its configuration. The consumer also gives the files in
+# `credentials` to the program, for example as systemd credentials. Thus this
+# module does not add them to `portable.argv`.
+
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib)
+    mkDefault
+    mkIf
+    mkOption
+    types
+    ;
+in
+{
+  imports = [ ../ghostunnel.nix ];
+
+  options = {
+    listen = mkOption {
+      description = ''
+        Address and port to listen on (can be HOST:PORT, unix:PATH).
+      '';
+      type = types.str;
+    };
+
+    target = mkOption {
+      description = ''
+        Address to forward connections to (can be HOST:PORT or unix:PATH).
+      '';
+      type = types.str;
+    };
+
+    disableAuthentication = mkOption {
+      description = ''
+        Disable client authentication, no client certificate will be required.
+      '';
+      type = types.bool;
+      default = false;
+    };
+
+    allowAll = mkOption {
+      description = ''
+        If true, allow all clients, do not check client cert subject.
+      '';
+      type = types.bool;
+      default = false;
+    };
+
+    allowCN = mkOption {
+      description = ''
+        Allow client if common name appears in the list.
+      '';
+      type = types.listOf types.str;
+      default = [ ];
+    };
+
+    allowOU = mkOption {
+      description = ''
+        Allow client if organizational unit name appears in the list.
+      '';
+      type = types.listOf types.str;
+      default = [ ];
+    };
+
+    allowDNS = mkOption {
+      description = ''
+        Allow client if DNS subject alternative name appears in the list.
+      '';
+      type = types.listOf types.str;
+      default = [ ];
+    };
+
+    allowURI = mkOption {
+      description = ''
+        Allow client if URI subject alternative name appears in the list.
+      '';
+      type = types.listOf types.str;
+      default = [ ];
+    };
+
+    unsafeTarget = mkOption {
+      description = ''
+        If set, does not limit target to localhost, 127.0.0.1, [::1], or UNIX sockets.
+
+        This is meant to protect against accidental unencrypted traffic on
+        untrusted networks.
+      '';
+      type = types.bool;
+      default = false;
+    };
+  };
+
+  config = {
+    assertions = [
+      {
+        message = ''
+          At least one access control flag is required.
+          Set at least one of:
+            - ${options.disableAuthentication}
+            - ${options.allowAll}
+            - ${options.allowCN}
+            - ${options.allowOU}
+            - ${options.allowDNS}
+            - ${options.allowURI}
+        '';
+        assertion =
+          config.disableAuthentication
+          || config.allowAll
+          || config.allowCN != [ ]
+          || config.allowOU != [ ]
+          || config.allowDNS != [ ]
+          || config.allowURI != [ ];
+      }
+    ];
+
+    # Clients should not be authenticated with the public root certificates
+    # (afaict, it doesn't make sense), so we only provide that default when
+    # client cert auth is disabled.
+    cacert = mkIf config.disableAuthentication (mkDefault null);
+
+    portable.argv = [ "server" ];
+
+    portable.flags = [
+      { "--listen" = config.listen; }
+      { "--target" = config.target; }
+      { "--allow-all" = config.allowAll; }
+    ]
+    ++ map (v: { "--allow-cn" = v; }) config.allowCN
+    ++ map (v: { "--allow-ou" = v; }) config.allowOU
+    ++ map (v: { "--allow-dns" = v; }) config.allowDNS
+    ++ map (v: { "--allow-uri" = v; }) config.allowURI
+    ++ [
+      { "--disable-authentication" = config.disableAuthentication; }
+      { "--unsafe-target" = config.unsafeTarget; }
+    ];
+  };
+}
diff --git a/nixos/modules/services/networking/ghostunnel.nix b/nixos/modules/services/networking/ghostunnel.nix
index 815118ac3d38..ab115786454f 100644
--- a/nixos/modules/services/networking/ghostunnel.nix
+++ b/nixos/modules/services/networking/ghostunnel.nix
@@ -8,13 +8,13 @@ let
   inherit (lib)
     attrValues
     concatStringsSep
-    escapeShellArg
-    mkDefault
+    escapeShellArgs
+    literalExpression
+    mapAttrsToList
     mkEnableOption
     mkPackageOption
     mkIf
     mkOption
-    optional
     types
     ;
 
@@ -24,106 +24,9 @@ let
     { config, name, ... }:
     {
       options = {
-
-        listen = mkOption {
-          description = ''
-            Address and port to listen on (can be HOST:PORT, unix:PATH).
-          '';
-          type = types.str;
-        };
-
-        target = mkOption {
-          description = ''
-            Address to forward connections to (can be HOST:PORT or unix:PATH).
-          '';
-          type = types.str;
-        };
-
-        keystore = mkOption {
-          description = ''
-            Path to keystore (combined PEM with cert/key, or PKCS12 keystore).
-
-            NB: storepass is not supported because it would expose credentials via `/proc/*/cmdline`.
-
-            Specify this or `cert` and `key`.
-          '';
-          type = types.nullOr types.str;
-          default = null;
-        };
-
-        cert = mkOption {
-          description = ''
-            Path to certificate (PEM with certificate chain).
-
-            Not required if `keystore` is set.
-          '';
-          type = types.nullOr types.str;
-          default = null;
-        };
-
-        key = mkOption {
-          description = ''
-            Path to certificate private key (PEM with private key).
-
-            Not required if `keystore` is set.
-          '';
-          type = types.nullOr types.str;
-          default = null;
-        };
-
-        cacert = mkOption {
-          description = ''
-            Path to CA bundle file (PEM/X509). Uses system trust store if `null`.
-          '';
-          type = types.nullOr types.str;
-        };
-
-        disableAuthentication = mkOption {
-          description = ''
-            Disable client authentication, no client certificate will be required.
-          '';
-          type = types.bool;
-          default = false;
-        };
-
-        allowAll = mkOption {
-          description = ''
-            If true, allow all clients, do not check client cert subject.
-          '';
-          type = types.bool;
-          default = false;
-        };
-
-        allowCN = mkOption {
-          description = ''
-            Allow client if common name appears in the list.
-          '';
-          type = types.listOf types.str;
-          default = [ ];
-        };
-
-        allowOU = mkOption {
-          description = ''
-            Allow client if organizational unit name appears in the list.
-          '';
-          type = types.listOf types.str;
-          default = [ ];
-        };
-
-        allowDNS = mkOption {
-          description = ''
-            Allow client if DNS subject alternative name appears in the list.
-          '';
-          type = types.listOf types.str;
-          default = [ ];
-        };
-
-        allowURI = mkOption {
-          description = ''
-            Allow client if URI subject alternative name appears in the list.
-          '';
-          type = types.listOf types.str;
-          default = [ ];
+        package = mkOption {
+          default = mainCfg.package;
+          defaultText = literalExpression "config.services.ghostunnel.package";
         };
 
         extraArguments = mkOption {
@@ -132,51 +35,13 @@ let
           default = "";
         };
 
-        unsafeTarget = mkOption {
-          description = ''
-            If set, does not limit target to localhost, 127.0.0.1, [::1], or UNIX sockets.
-
-            This is meant to protect against accidental unencrypted traffic on
-            untrusted networks.
-          '';
-          type = types.bool;
-          default = false;
-        };
-
         # Definitions to apply at the root of the NixOS configuration.
         atRoot = mkOption {
           internal = true;
         };
       };
 
-      # Clients should not be authenticated with the public root certificates
-      # (afaict, it doesn't make sense), so we only provide that default when
-      # client cert auth is disabled.
-      config.cacert = mkIf config.disableAuthentication (mkDefault null);
-
       config.atRoot = {
-        assertions = [
-          {
-            message = ''
-              services.ghostunnel.servers.${name}: At least one access control flag is required.
-              Set at least one of:
-                - services.ghostunnel.servers.${name}.disableAuthentication
-                - services.ghostunnel.servers.${name}.allowAll
-                - services.ghostunnel.servers.${name}.allowCN
-                - services.ghostunnel.servers.${name}.allowOU
-                - services.ghostunnel.servers.${name}.allowDNS
-                - services.ghostunnel.servers.${name}.allowURI
-            '';
-            assertion =
-              config.disableAuthentication
-              || config.allowAll
-              || config.allowCN != [ ]
-              || config.allowOU != [ ]
-              || config.allowDNS != [ ]
-              || config.allowURI != [ ];
-          }
-        ];
-
         systemd.services."ghostunnel-server-${name}" = {
           after = [ "network.target" ];
           wants = [ "network.target" ];
@@ -185,35 +50,11 @@ let
             Restart = "always";
             AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
             DynamicUser = true;
-            LoadCredential =
-              optional (config.keystore != null) "keystore:${config.keystore}"
-              ++ optional (config.cert != null) "cert:${config.cert}"
-              ++ optional (config.key != null) "key:${config.key}"
-              ++ optional (config.cacert != null) "cacert:${config.cacert}";
+            LoadCredential = mapAttrsToList (name: path: "${name}:${path}") config.credentials;
           };
           script = concatStringsSep " " (
-            [
-              "${mainCfg.package}/bin/ghostunnel"
-              # ghostunnel's landlock rules don't like reading the CA certs from /etc
-              # because they are links to /nix/store, which isn't part of its rules
-              "--disable-landlock"
-            ]
-            ++ optional (config.keystore != null) "--keystore=$CREDENTIALS_DIRECTORY/keystore"
-            ++ optional (config.cert != null) "--cert=$CREDENTIALS_DIRECTORY/cert"
-            ++ optional (config.key != null) "--key=$CREDENTIALS_DIRECTORY/key"
-            ++ optional (config.cacert != null) "--cacert=$CREDENTIALS_DIRECTORY/cacert"
-            ++ [
-              "server"
-              "--listen ${config.listen}"
-              "--target ${config.target}"
-            ]
-            ++ optional config.allowAll "--allow-all"
-            ++ map (v: "--allow-cn=${escapeShellArg v}") config.allowCN
-            ++ map (v: "--allow-ou=${escapeShellArg v}") config.allowOU
-            ++ map (v: "--allow-dns=${escapeShellArg v}") config.allowDNS
-            ++ map (v: "--allow-uri=${escapeShellArg v}") config.allowURI
-            ++ optional config.disableAuthentication "--disable-authentication"
-            ++ optional config.unsafeTarget "--unsafe-target"
+            [ (escapeShellArgs config.portable.argv) ]
+            ++ mapAttrsToList (name: _: "--${name}=$CREDENTIALS_DIRECTORY/${name}") config.credentials
             ++ [ config.extraArguments ]
           );
         };
@@ -232,17 +73,25 @@ in
       description = ''
         Server mode ghostunnels (TLS listener -> plain TCP/UNIX target)
       '';
-      type = types.attrsOf (types.submodule module);
+      type = types.attrsOf (
+        types.submodule [
+          ../../../../modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel/server.nix
+          module
+        ]
+      );
       default = { };
     };
   };
 
   config = mkIf mainCfg.enable {
-    assertions = lib.mkMerge (map (v: v.atRoot.assertions) (attrValues mainCfg.servers));
+    assertions = lib.concatMap (v: v.assertions) (attrValues mainCfg.servers);
+    warnings = lib.concatMap (v: v.warnings) (attrValues mainCfg.servers);
     systemd = lib.mkMerge (map (v: v.atRoot.systemd) (attrValues mainCfg.servers));
   };
 
-  meta.maintainers = with lib.maintainers; [
-    roberth
-  ];
+  meta = {
+    maintainers = with lib.maintainers; [
+      roberth
+    ];
+  };
 }
diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 4ba21d359ce3..3bfca9667e7c 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -3,8 +3,15 @@
   fetchFromGitHub,
   lib,
   nixosTests,
+  path,
 }:
 
+let
+  # In `modules`, not in this directory, so that the sandbox that builds the
+  # option documentation contains it. See "Modules of a package" in the Nixpkgs
+  # manual.
+  commands = path + "/modules/generic/pkgs/by-name/gh/ghostunnel/commands";
+in
 buildGo127Module (finalAttrs: {
   pname = "ghostunnel";
   version = "1.11.5";
@@ -38,11 +45,16 @@ buildGo127Module (finalAttrs: {
 
   passthru.services.default = {
     imports = [
-      (lib.modules.importApply ./service.nix { })
+      (lib.modules.importApply ./service.nix { command = commands + "/ghostunnel/server.nix"; })
     ];
     ghostunnel.package = finalAttrs.finalPackage;
   };
 
+  passthru.commandModules = lib.modules.commandTree {
+    directory = commands;
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "TLS proxy with mutual authentication support for securing non-TLS backend applications";
     homepage = "https://github.com/ghostunnel/ghostunnel#readme";
diff --git a/pkgs/by-name/gh/ghostunnel/service.nix b/pkgs/by-name/gh/ghostunnel/service.nix
index 67e2ba60add4..40df9dc49d82 100644
--- a/pkgs/by-name/gh/ghostunnel/service.nix
+++ b/pkgs/by-name/gh/ghostunnel/service.nix
@@ -1,5 +1,8 @@
 # Non-module dependencies (`importApply`)
-{ }:
+{
+  # `modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel/server.nix`.
+  command,
+}:
 
 # Service module
 {
@@ -11,11 +14,8 @@
 let
   inherit (lib)
     concatStringsSep
-    getExe
-    mkDefault
-    mkIf
+    mapAttrsToList
     mkOption
-    optional
     types
     ;
   cfg = config.ghostunnel;
@@ -25,196 +25,39 @@ in
   # https://nixos.org/manual/nixos/unstable/#modular-services
   _class = "service";
   options = {
-    ghostunnel = {
-      package = mkOption {
-        description = "Package to use for ghostunnel";
-        defaultText = "The ghostunnel package that provided this module.";
-        type = types.package;
-      };
-
-      listen = mkOption {
-        description = ''
-          Address and port to listen on (can be HOST:PORT, unix:PATH).
-        '';
-        type = types.str;
-      };
-
-      target = mkOption {
-        description = ''
-          Address to forward connections to (can be HOST:PORT or unix:PATH).
-        '';
-        type = types.str;
-      };
-
-      keystore = mkOption {
-        description = ''
-          Path to keystore (combined PEM with cert/key, or PKCS12 keystore).
-
-          NB: storepass is not supported because it would expose credentials via `/proc/*/cmdline`.
-
-          Specify this or `cert` and `key`.
-        '';
-        type = types.nullOr types.str;
-        default = null;
-      };
-
-      cert = mkOption {
-        description = ''
-          Path to certificate (PEM with certificate chain).
-
-          Not required if `keystore` is set.
-        '';
-        type = types.nullOr types.str;
-        default = null;
-      };
-
-      key = mkOption {
-        description = ''
-          Path to certificate private key (PEM with private key).
-
-          Not required if `keystore` is set.
-        '';
-        type = types.nullOr types.str;
-        default = null;
-      };
-
-      cacert = mkOption {
-        description = ''
-          Path to CA bundle file (PEM/X509). Uses system trust store if `null`.
-        '';
-        type = types.nullOr types.str;
-      };
-
-      disableAuthentication = mkOption {
-        description = ''
-          Disable client authentication, no client certificate will be required.
-        '';
-        type = types.bool;
-        default = false;
-      };
-
-      allowAll = mkOption {
-        description = ''
-          If true, allow all clients, do not check client cert subject.
-        '';
-        type = types.bool;
-        default = false;
-      };
-
-      allowCN = mkOption {
-        description = ''
-          Allow client if common name appears in the list.
-        '';
-        type = types.listOf types.str;
-        default = [ ];
-      };
-
-      allowOU = mkOption {
-        description = ''
-          Allow client if organizational unit name appears in the list.
-        '';
-        type = types.listOf types.str;
-        default = [ ];
-      };
-
-      allowDNS = mkOption {
-        description = ''
-          Allow client if DNS subject alternative name appears in the list.
-        '';
-        type = types.listOf types.str;
-        default = [ ];
-      };
-
-      allowURI = mkOption {
-        description = ''
-          Allow client if URI subject alternative name appears in the list.
-        '';
-        type = types.listOf types.str;
-        default = [ ];
-      };
-
-      extraArguments = mkOption {
-        description = "Extra arguments to pass to `ghostunnel server`";
-        type = types.listOf types.str;
-        default = [ ];
-      };
-
-      unsafeTarget = mkOption {
-        description = ''
-          If set, does not limit target to localhost, 127.0.0.1, [::1], or UNIX sockets.
-
-          This is meant to protect against accidental unencrypted traffic on
-          untrusted networks.
-        '';
-        type = types.bool;
-        default = false;
-      };
+    ghostunnel = mkOption {
+      description = "Configuration of ghostunnel.";
+      default = { };
+      type = types.submodule [
+        command
+        {
+          options = {
+            package = mkOption {
+              defaultText = "The ghostunnel package that provided this module.";
+            };
+
+            extraArguments = mkOption {
+              description = "Extra arguments to pass to `ghostunnel server`";
+              type = types.listOf types.str;
+              default = [ ];
+            };
+          };
+        }
+      ];
     };
   };
 
   config = {
-    assertions = [
-      {
-        message = ''
-          At least one access control flag is required.
-          Set at least one of:
-            - ${options.ghostunnel.disableAuthentication}
-            - ${options.ghostunnel.allowAll}
-            - ${options.ghostunnel.allowCN}
-            - ${options.ghostunnel.allowOU}
-            - ${options.ghostunnel.allowDNS}
-            - ${options.ghostunnel.allowURI}
-        '';
-        assertion =
-          cfg.disableAuthentication
-          || cfg.allowAll
-          || cfg.allowCN != [ ]
-          || cfg.allowOU != [ ]
-          || cfg.allowDNS != [ ]
-          || cfg.allowURI != [ ];
-      }
-    ];
-
-    ghostunnel = {
-      # Clients should not be authenticated with the public root certificates
-      # (afaict, it doesn't make sense), so we only provide that default when
-      # client cert auth is disabled.
-      cacert = mkIf cfg.disableAuthentication (mkDefault null);
-    };
+    inherit (cfg) assertions warnings;
 
-    # TODO assertions
-
-    process = {
-      argv = [
-        (getExe cfg.package)
-        # ghostunnel's landlock rules don't like reading the CA certs from /etc
-        # because they are links to /nix/store, which isn't part of its rules
-        "--disable-landlock"
-        "server"
-        "--listen"
-        cfg.listen
-        "--target"
-        cfg.target
-      ]
-      ++ optional cfg.allowAll "--allow-all"
-      ++ map (v: "--allow-cn=${v}") cfg.allowCN
-      ++ map (v: "--allow-ou=${v}") cfg.allowOU
-      ++ map (v: "--allow-dns=${v}") cfg.allowDNS
-      ++ map (v: "--allow-uri=${v}") cfg.allowURI
-      ++ optional cfg.disableAuthentication "--disable-authentication"
-      ++ optional cfg.unsafeTarget "--unsafe-target"
-      ++ cfg.extraArguments;
-    };
+    process.argv = cfg.portable.argv ++ cfg.extraArguments;
   }
   # Refine the service for systemd
   // lib.optionalAttrs (options ? systemd) (
     let
       # Build credential flags with systemd variable substitution
       credentialFlags = concatStringsSep " " (
-        optional (cfg.keystore != null) "--keystore=\${CREDENTIALS_DIRECTORY}/keystore"
-        ++ optional (cfg.cert != null) "--cert=\${CREDENTIALS_DIRECTORY}/cert"
-        ++ optional (cfg.key != null) "--key=\${CREDENTIALS_DIRECTORY}/key"
-        ++ optional (cfg.cacert != null) "--cacert=\${CREDENTIALS_DIRECTORY}/cacert"
+        mapAttrsToList (name: _: "--${name}=\${CREDENTIALS_DIRECTORY}/${name}") cfg.credentials
       );
     in
     {
@@ -231,11 +74,7 @@ in
           Restart = "always";
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
           DynamicUser = true;
-          LoadCredential =
-            optional (cfg.keystore != null) "keystore:${cfg.keystore}"
-            ++ optional (cfg.cert != null) "cert:${cfg.cert}"
-            ++ optional (cfg.key != null) "key:${cfg.key}"
-            ++ optional (cfg.cacert != null) "cacert:${cfg.cacert}";
+          LoadCredential = mapAttrsToList (name: path: "${name}:${path}") cfg.credentials;
         };
       };
     }
