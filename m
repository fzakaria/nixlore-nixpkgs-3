From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/certmgr: module improvements
Date: Sun, 15 Sep 2019 11:27:59 +0000
Message-ID: <68835.patch.3e9092674fd2@nixpkgs.nixlore.dev>
In-Reply-To: <68835@nixpkgs.nixlore.dev>
References: <68835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68835/commits/3e9092674fd28b1b4312d0c72f53ae088a785dc6
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- more explicit configuration options
- support for trusting selfsigned cfssl certs on bootstrap
- support for ensuring certs are generated before startup, so other
  services depending on certmgr can be sure certs are already in place
---
 .../services/cluster/kubernetes/pki.nix       |   8 +-
 nixos/modules/services/security/certmgr.nix   | 277 +++++++++++++-----
 nixos/tests/certmgr.nix                       | 159 ++++++----
 3 files changed, 313 insertions(+), 131 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index 733479e24c97..222f129b390b 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -200,7 +200,7 @@ in
 
     services.certmgr = {
       enable = true;
-      package = pkgs.certmgr-selfsigned;
+      package = pkgs.certmgr;
       svcManager = "command";
       specs =
         let
@@ -209,14 +209,14 @@ in
             authority = {
               inherit remote;
               file.path = cert.caCert;
-              root_ca = cert.caCert;
+              rootCA = cert.caCert;
               profile = "default";
-              auth_key_file = certmgrAPITokenPath;
+              authKeyFile = certmgrAPITokenPath;
             };
             certificate = {
               path = cert.cert;
             };
-            private_key = cert.privateKeyOptions;
+            privateKey = cert.privateKeyOptions;
             request = {
               inherit (cert) CN hosts;
               key = {
diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
index e89078883ebe..88ba414ea58f 100644
--- a/nixos/modules/services/security/certmgr.nix
+++ b/nixos/modules/services/security/certmgr.nix
@@ -5,9 +5,26 @@ with lib;
 let
   cfg = config.services.certmgr;
 
+  mkFileMeta = file: {
+    inherit (file) path owner group mode;
+  };
+
+  mkSpec = spec: {
+    inherit (spec) service action request;
+    authority = {
+      inherit (spec.authority) name remote label profile;
+      root_ca = spec.authority.rootCA;
+      auth_key = spec.authority.authKey;
+      auth_key_file = spec.authority.authKeyFile;
+      file = mkFileMeta spec.authority.file;
+    };
+    certificate = mkFileMeta spec.certificate;
+    private_key = mkFileMeta spec.privateKey;
+  };
+
   specs = mapAttrsToList (n: v: rec {
-    name = n + ".json";
-    path = if isAttrs v then pkgs.writeText name (builtins.toJSON v) else v;
+    name = "${if isAttrs v then v.name else n}.json";
+    path = if isAttrs v then pkgs.writeText name (builtins.toJSON (mkSpec v)) else v;
   }) cfg.specs;
 
   allSpecs = pkgs.linkFarm "certmgr.d" specs;
@@ -28,12 +45,143 @@ let
       [ spec ]
   ) (attrValues cfg.specs));
 
-  preStart = ''
-    ${concatStringsSep " \\\n" (["mkdir -p"] ++ map escapeShellArg specPaths)}
-    ${cfg.package}/bin/certmgr -f ${certmgrYaml} check
-  '';
-in
-{
+  trustOnBootstrapAuthorities =
+    unique (map (spec: { inherit (spec.authority) rootCA remote; })
+      (filter
+        (spec: isAttrs spec && spec.authority.trustOnBootstrap)
+        (attrValues cfg.specs)));
+
+  fileOptions = {
+    options = {
+      path = mkOption {
+        type = types.path;
+        description = "Generated certmgr file path.";
+      };
+
+      owner = mkOption {
+        type = types.str;
+        default = "root";
+        description = "Generated certmgr file owner.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "root";
+        description = "Generated certmgr file group.";
+      };
+
+      mode = mkOption {
+        type = types.str;
+        default = "0600";
+        description = "Generated certmgr file mode.";
+      };
+    };
+  };
+
+  specOptions = { name, ... }: {
+    options = {
+      name = mkOption {
+        type = types.str;
+        default = name;
+        description = "Certmgr spec name";
+      };
+
+      service = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "The service on which to perform &lt;action&gt; after fetching.";
+      };
+
+      action = mkOption {
+        type = with types; addCheck str (x: cfg.svcManager == "command" || elem x ["restart" "reload" "nop"]);
+        default = "nop";
+        description = "The action to take after fetching.";
+      };
+
+      # These ought all to be specified according to certmgr spec def.
+      authority = mkOption {
+        type = types.submodule {
+          options = {
+            name = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = "Name of the global CA as defined in config file";
+            };
+
+            remote = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = "CFSSL remote address";
+            };
+
+            label = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = "CA label";
+            };
+
+            profile = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = "Name of the cfssl profile to use";
+            };
+
+            authKey = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = "Authentication key to use for cfssl authentication";
+            };
+
+            authKeyFile = mkOption {
+              type = types.nullOr types.path;
+              default = null;
+              description = "Authentication key file path";
+            };
+
+            file = mkOption {
+              type = types.nullOr (types.submodule fileOptions);
+              default = null;
+              description = "File where to output certificate authority.";
+            };
+
+            rootCA = mkOption {
+              type = types.nullOr types.path;
+              default = null;
+              description = "Path to rootca used for verification of selfsigned certs.";
+            };
+
+            trustOnBootstrap = mkOption {
+              type = types.bool;
+              default = false;
+              description = "Whether to trust CA on bootstrap";
+            };
+          };
+        };
+        default = {};
+        description = "certmgr spec authority object.";
+      };
+
+      certificate = mkOption {
+        type = types.nullOr (types.submodule fileOptions);
+        default = null;
+        description = "certmgr spec ceritificate file metadata.";
+      };
+
+      privateKey = mkOption {
+        type = types.nullOr (types.submodule fileOptions);
+        default = null;
+        description = "certmgr spec private key file metadata.";
+      };
+
+      request = mkOption {
+        type = types.nullOr types.attrs;
+        default = null;
+        description = "certmgr spec request object.";
+      };
+    };
+  };
+
+in {
   options.services.certmgr = {
     enable = mkEnableOption "certmgr";
 
@@ -45,7 +193,7 @@ in
     };
 
     defaultRemote = mkOption {
-      type = types.str;
+      type = types.nullOr types.str;
       default = "127.0.0.1:8888";
       description = "The default CA host:port to use.";
     };
@@ -57,7 +205,7 @@ in
     };
 
     renewInterval = mkOption {
-      default = "30m";
+      default = "2m";
       type = types.str;
       description = "How often to check certificate expirations and how often to update the cert_next_expires metric.";
     };
@@ -81,21 +229,28 @@ in
         exampleCert =
         let
           domain = "example.com";
-          secret = name: "/var/lib/secrets/''${name}.pem";
+          secretsPath = "/var/lib/secrets";
         in {
           service = "nginx";
           action = "reload";
           authority = {
-            file.path = secret "ca";
+            remote = "ca.example.net:8888",
+            authKeyFile = "''${secretsPath}/auth-key.secret";
+            label = "www_ca";
+            profile = "three-month";
+            file.path = "''${secretsPath}/ca.pem";
+            trustOnBootstrap = true;
           };
           certificate = {
-            path = secret domain;
+            path = "''${secretsPath}/nginx.crt";
+            owner = "nginx";
+            group = "nginx";
           };
-          private_key = {
-            owner = "root";
-            group = "root";
+          privateKey = {
+            path = "''${secretsPath}/nginx.key";
+            owner = "nginx";
+            group = "nginx";
             mode = "0600";
-            path = secret "''${domain}-key";
           };
           request = {
             CN = domain;
@@ -113,42 +268,7 @@ in
         otherCert = "/var/certmgr/specs/other-cert.json";
       }
       '';
-      type = with types; attrsOf (either (submodule {
-        options = {
-          service = mkOption {
-            type = nullOr str;
-            default = null;
-            description = "The service on which to perform &lt;action&gt; after fetching.";
-          };
-
-          action = mkOption {
-            type = addCheck str (x: cfg.svcManager == "command" || elem x ["restart" "reload" "nop"]);
-            default = "nop";
-            description = "The action to take after fetching.";
-          };
-
-          # These ought all to be specified according to certmgr spec def.
-          authority = mkOption {
-            type = attrs;
-            description = "certmgr spec authority object.";
-          };
-
-          certificate = mkOption {
-            type = nullOr attrs;
-            description = "certmgr spec certificate object.";
-          };
-
-          private_key = mkOption {
-            type = nullOr attrs;
-            description = "certmgr spec private_key object.";
-          };
-
-          request = mkOption {
-            type = nullOr attrs;
-            description = "certmgr spec request object.";
-          };
-        };
-    }) path);
+      type = with types; attrsOf (either (submodule specOptions) path);
       description = ''
         Certificate specs as described by:
         <link xlink:href="https://github.com/cloudflare/certmgr#certificate-specs" />
@@ -167,29 +287,50 @@ in
       '';
     };
 
+    ensurePreStart = mkOption {
+      default = true;
+      type = types.bool;
+      description = "Whether to ensure that certs are present before starting service.";
+    };
   };
 
   config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = cfg.specs != {};
-        message = "Certmgr specs cannot be empty.";
-      }
-      {
-        assertion = !any (hasAttrByPath [ "authority" "auth_key" ]) (attrValues cfg.specs);
-        message = ''
-          Inline services.certmgr.specs are added to the Nix store rendering them world readable.
-          Specify paths as specs, if you want to use include auth_key - or use the auth_key_file option."
-        '';
-      }
+    warnings = [
+      (mkIf (any (spec: isAttrs spec && spec.authority.authKey != null) (attrValues cfg.specs)) ''
+        Inline services.certmgr.specs are added to the Nix store rendering them world readable.
+        Specify paths as specs, if you want to use include authKey - or use the authKeyFile option.
+      '')
     ];
 
+    services.cfssl.enable = mkDefault true;
+
     systemd.services.certmgr = {
       description = "certmgr";
-      path = mkIf (cfg.svcManager == "command") [ pkgs.bash ];
-      after = [ "network-online.target" ];
+      path = with pkgs; [ cfg.package curl cfssl ] ++
+        (optional (cfg.svcManager == "command") pkgs.bash);
+      after = [ "network-online.target" "cfssl.service" ];
       wantedBy = [ "multi-user.target" ];
-      inherit preStart;
+      preStart = ''
+        ${concatStringsSep " \\\n" (["mkdir -p"] ++ map escapeShellArg (unique specPaths))}
+
+        ${optionalString (trustOnBootstrapAuthorities != []) (concatMapStrings (authority: ''
+        if [ ! -f ${authority.rootCA} ]; then
+          authority_json=$(mktemp --tmpdir certmgr-XXXX)
+          until curl --fail-early -fskd '{}' ${authority.remote}/api/v1/cfssl/info -o $authority_json; do
+            echo "error fetching root ca '${authority.rootCA}' from '${authority.remote}/api/v1/cfssl/info'"
+            sleep 2
+          done
+          cfssljson -f $authority_json -stdout >${authority.rootCA}
+          rm $authority_json
+        fi
+        '') trustOnBootstrapAuthorities)}
+
+        ${if cfg.ensurePreStart then ''
+        certmgr -f ${certmgrYaml} ensure --enableActions
+        '' else ''
+        certmgr -f ${certmgrYaml} check
+        ''}
+      '';
 
       serviceConfig = {
         Restart = "always";
diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
index fe67833808ce..a437a2b354a2 100644
--- a/nixos/tests/certmgr.nix
+++ b/nixos/tests/certmgr.nix
@@ -1,32 +1,77 @@
 { system ? builtins.currentSystem,
   config ? {},
-  pkgs ? import ../.. { inherit system config; }
+  pkgs ? import ../.. { inherit system config; },
+  lib ? pkgs.lib
 }:
 
+with lib;
 with import ../lib/testing.nix { inherit system pkgs; };
+
 let
   mkSpec = { host, service ? null, action }: {
-    inherit action;
+    inherit service action;
     authority = {
       file = {
         group = "nobody";
         owner = "nobody";
         path = "/tmp/${host}-ca.pem";
       };
-      label = "www_ca";
-      profile = "three-month";
-      remote = "localhost:8888";
+      remote = "https://127.0.0.1:8888";
+      profile = "default";
+      rootCA = "/tmp/certmgr-ca.pem";
+      trustOnBootstrap = true;
+      authKeyFile = "/var/lib/cfssl/default-key.secret";
     };
     certificate = {
+      path = "/tmp/${host}-cert.pem";
       group = "nobody";
       owner = "nobody";
-      path = "/tmp/${host}-cert.pem";
     };
-    private_key = {
+    privateKey = {
+      path = "/tmp/${host}-key.pem";
+      owner = "nobody";
       group = "nobody";
       mode = "0600";
+    };
+    request = {
+      CN = host;
+      hosts = [ host "www.${host}" ];
+      key = {
+        algo = "rsa";
+        size = 2048;
+      };
+      names = singleton {
+        C = "US";
+        L = "San Francisco";
+        O = "Example, LLC";
+        ST = "CA";
+      };
+    };
+  };
+
+  mkSpecImp = { host, service ? null, action }: toString (pkgs.writeText "test.json" (builtins.toJSON {
+    inherit service action;
+    authority = {
+      file = {
+        group = "nobody";
+        owner = "nobody";
+        path = "/tmp/${host}-ca.pem";
+      };
+      remote = "https://127.0.0.1:8888";
+      profile = "default";
+      root_ca = "/tmp/certmgr-ca.pem";
+      auth_key_file = "/var/lib/cfssl/default-key.secret";
+    };
+    certificate = {
+      path = "/tmp/${host}-cert.pem";
+      group = "nobody";
       owner = "nobody";
+    };
+    private_key = {
       path = "/tmp/${host}-key.pem";
+      owner = "nobody";
+      group = "nobody";
+      mode = "0600";
     };
     request = {
       CN = host;
@@ -35,52 +80,52 @@ let
         algo = "rsa";
         size = 2048;
       };
-      names = [
-        {
-          C = "US";
-          L = "San Francisco";
-          O = "Example, LLC";
-          ST = "CA";
-        }
-      ];
+      names = singleton {
+        C = "US";
+        L = "San Francisco";
+        O = "Example, LLC";
+        ST = "CA";
+      };
     };
-    inherit service;
-  };
+  }));
 
   mkCertmgrTest = { svcManager, specs, testScript }: makeTest {
     name = "certmgr-" + svcManager;
     nodes = {
       machine = { config, lib, pkgs, ... }: {
-        networking.firewall.allowedTCPPorts = with config.services; [ cfssl.port certmgr.metricsPort ];
         networking.extraHosts = "127.0.0.1 imp.example.org decl.example.org";
 
-        services.cfssl.enable = true;
-        systemd.services.cfssl.after = [ "cfssl-init.service" "networking.target" ];
-
-        systemd.services.cfssl-init = {
-          description = "Initialize the cfssl CA";
-          wantedBy    = [ "multi-user.target" ];
-          serviceConfig = {
-            User             = "cfssl";
-            Type             = "oneshot";
-            WorkingDirectory = config.services.cfssl.dataDir;
-          };
-          script = ''
-            ${pkgs.cfssl}/bin/cfssl genkey -initca ${pkgs.writeText "ca.json" (builtins.toJSON {
+        services.cfssl = {
+          enable = true;
+          logLevel = 0;
+          initssl.enable = true;
+          initca = {
+            enable = true;
+            csr = {
               hosts = [ "ca.example.com" ];
               key = {
-                algo = "rsa"; size = 4096; };
-                names = [
-                  {
-                    C = "US";
-                    L = "San Francisco";
-                    O = "Internet Widgets, LLC";
-                    OU = "Certificate Authority";
-                    ST = "California";
-                  }
-                ];
-            })} | ${pkgs.cfssl}/bin/cfssljson -bare ca
-          '';
+                algo = "rsa";
+                size = 4096;
+              };
+              names = singleton {
+                C = "US";
+                L = "San Francisco";
+                O = "Internet Widgets, LLC";
+                OU = "Certificate Authority";
+                ST = "California";
+              };
+            };
+          };
+          configuration = {
+            authKeys = {
+              default.generate = true;
+            };
+            signing.default = {
+              expiry = "8760h";
+              usages = [ "signing" "key encipherment" "server auth" ];
+              authKey = "default";
+            };
+          };
         };
 
         services.nginx = {
@@ -101,35 +146,32 @@ let
 
         systemd.services.nginx.wantedBy = lib.mkForce [];
 
-        systemd.services.certmgr.after = [ "cfssl.service" ];
         services.certmgr = {
           enable = true;
           inherit svcManager;
           inherit specs;
         };
-
       };
     };
     inherit testScript;
   };
-in
-{
+
+in {
   systemd = mkCertmgrTest {
     svcManager = "systemd";
     specs = {
       decl = mkSpec { host = "decl.example.org"; service = "nginx"; action ="restart"; };
-      imp = toString (pkgs.writeText "test.json" (builtins.toJSON (
-        mkSpec { host = "imp.example.org"; service = "nginx"; action = "restart"; }
-      )));
+      imp = mkSpecImp { host = "imp.example.org"; service = "nginx"; action = "restart"; };
     };
     testScript = ''
-      $machine->waitForUnit('cfssl.service');
-      $machine->waitUntilSucceeds('ls /tmp/decl.example.org-ca.pem');
-      $machine->waitUntilSucceeds('ls /tmp/decl.example.org-key.pem');
-      $machine->waitUntilSucceeds('ls /tmp/decl.example.org-cert.pem');
-      $machine->waitUntilSucceeds('ls /tmp/imp.example.org-ca.pem');
-      $machine->waitUntilSucceeds('ls /tmp/imp.example.org-key.pem');
-      $machine->waitUntilSucceeds('ls /tmp/imp.example.org-cert.pem');
+      $machine->waitForUnit('certmgr.service');
+      $machine->succeed('ls /tmp/decl.example.org-ca.pem');
+      $machine->succeed('ls /tmp/decl.example.org-key.pem');
+      $machine->succeed('ls /tmp/decl.example.org-cert.pem');
+      $machine->succeed('ls /tmp/imp.example.org-ca.pem');
+      $machine->succeed('ls /tmp/imp.example.org-key.pem');
+      $machine->succeed('ls /tmp/imp.example.org-cert.pem');
+
       $machine->waitForUnit('nginx.service');
       $machine->succeed('[ "1" -lt "$(journalctl -u nginx | grep "Starting Nginx" | wc -l)" ]');
       $machine->succeed('curl --cacert /tmp/imp.example.org-ca.pem https://imp.example.org');
@@ -143,9 +185,8 @@ in
       test = mkSpec { host = "command.example.org"; action = "touch /tmp/command.executed"; };
     };
     testScript = ''
-      $machine->waitForUnit('cfssl.service');
+      $machine->waitForUnit('certmgr.service');
       $machine->waitUntilSucceeds('stat /tmp/command.executed');
     '';
   };
-
 }
