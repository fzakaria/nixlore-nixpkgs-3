From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cfssl: module improvements
Date: Sun, 15 Sep 2019 10:58:42 +0000
Message-ID: <68834.patch.ca1a9ac471f8@nixpkgs.nixlore.dev>
In-Reply-To: <68834@nixpkgs.nixlore.dev>
References: <68834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68834/commits/ca1a9ac471f876767f941b0e51774389f1c6f354
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- support for initializing of API werbserver TLS cert and key with
  provided csr
- support for initializing of CA with user provided csr
- explicit cfssl configuration reusable by other nixos modules
- support for auto generating of cfssl auth keys
- improved and simplified tests, testing authentication using cfssl with auth
  key
---
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/services/security/cfssl.nix     | 209 ----------
 .../services/security/cfssl/cfssl-config.nix  | 182 +++++++++
 .../services/security/cfssl/default.nix       | 358 ++++++++++++++++++
 nixos/tests/cfssl.nix                         | 110 +++---
 5 files changed, 603 insertions(+), 258 deletions(-)
 delete mode 100644 nixos/modules/services/security/cfssl.nix
 create mode 100644 nixos/modules/services/security/cfssl/cfssl-config.nix
 create mode 100644 nixos/modules/services/security/cfssl/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fb8453f1d537..6613bb101bdb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -744,7 +744,7 @@
   ./services/search/solr.nix
   ./services/security/bitwarden_rs/default.nix
   ./services/security/certmgr.nix
-  ./services/security/cfssl.nix
+  ./services/security/cfssl
   ./services/security/clamav.nix
   ./services/security/fail2ban.nix
   ./services/security/fprintd.nix
diff --git a/nixos/modules/services/security/cfssl.nix b/nixos/modules/services/security/cfssl.nix
deleted file mode 100644
index ee6d5d91fe15..000000000000
--- a/nixos/modules/services/security/cfssl.nix
+++ /dev/null
@@ -1,209 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.cfssl;
-in {
-  options.services.cfssl = {
-    enable = mkEnableOption "the CFSSL CA api-server";
-
-    dataDir = mkOption {
-      default = "/var/lib/cfssl";
-      type = types.path;
-      description = "Cfssl work directory.";
-    };
-
-    address = mkOption {
-      default = "127.0.0.1";
-      type = types.str;
-      description = "Address to bind.";
-    };
-
-    port = mkOption {
-      default = 8888;
-      type = types.ints.u16;
-      description = "Port to bind.";
-    };
-
-    ca = mkOption {
-      defaultText = "\${cfg.dataDir}/ca.pem";
-      type = types.str;
-      description = "CA used to sign the new certificate -- accepts '[file:]fname' or 'env:varname'.";
-    };
-
-    caKey = mkOption {
-      defaultText = "file:\${cfg.dataDir}/ca-key.pem";
-      type = types.str;
-      description = "CA private key -- accepts '[file:]fname' or 'env:varname'.";
-    };
-
-    caBundle = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "Path to root certificate store.";
-    };
-
-    intBundle = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "Path to intermediate certificate store.";
-    };
-
-    intDir = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "Intermediates directory.";
-    };
-
-    metadata = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = ''
-        Metadata file for root certificate presence.
-        The content of the file is a json dictionary (k,v): each key k is
-        a SHA-1 digest of a root certificate while value v is a list of key
-        store filenames.
-      '';
-    };
-
-    remote = mkOption {
-      default = null;
-      type = types.nullOr types.str;
-      description = "Remote CFSSL server.";
-    };
-
-    configFile = mkOption {
-      default = null;
-      type = types.nullOr types.str;
-      description = "Path to configuration file. Do not put this in nix-store as it might contain secrets.";
-    };
-
-    responder = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "Certificate for OCSP responder.";
-    };
-
-    responderKey = mkOption {
-      default = null;
-      type = types.nullOr types.str;
-      description = "Private key for OCSP responder certificate. Do not put this in nix-store.";
-    };
-
-    tlsKey = mkOption {
-      default = null;
-      type = types.nullOr types.str;
-      description = "Other endpoint's CA private key. Do not put this in nix-store.";
-    };
-
-    tlsCert = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "Other endpoint's CA to set up TLS protocol.";
-    };
-
-    mutualTlsCa = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "Mutual TLS - require clients be signed by this CA.";
-    };
-
-    mutualTlsCn = mkOption {
-      default = null;
-      type = types.nullOr types.str;
-      description = "Mutual TLS - regex for whitelist of allowed client CNs.";
-    };
-
-    tlsRemoteCa = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "CAs to trust for remote TLS requests.";
-    };
-
-    mutualTlsClientCert = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "Mutual TLS - client certificate to call remote instance requiring client certs.";
-    };
-
-    mutualTlsClientKey = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "Mutual TLS - client key to call remote instance requiring client certs. Do not put this in nix-store.";
-    };
-
-    dbConfig = mkOption {
-      default = null;
-      type = types.nullOr types.path;
-      description = "Certificate db configuration file. Path must be writeable.";
-    };
-
-    logLevel = mkOption {
-      default = 1;
-      type = types.enum [ 0 1 2 3 4 5 ];
-      description = "Log level (0 = DEBUG, 5 = FATAL).";
-    };
-  };
-
-  config = mkIf cfg.enable {
-    users.extraGroups.cfssl = {
-      gid = config.ids.gids.cfssl;
-    };
-
-    users.extraUsers.cfssl = {
-      description = "cfssl user";
-      createHome = true;
-      home = cfg.dataDir;
-      group = "cfssl";
-      uid = config.ids.uids.cfssl;
-    };
-
-    systemd.services.cfssl = {
-      description = "CFSSL CA API server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-
-      serviceConfig = {
-        WorkingDirectory = cfg.dataDir;
-        StateDirectory = cfg.dataDir;
-        StateDirectoryMode = 700;
-        Restart = "always";
-        User = "cfssl";
-
-        ExecStart = with cfg; let
-          opt = n: v: optionalString (v != null) ''-${n}="${v}"'';
-        in
-          lib.concatStringsSep " \\\n" [
-            "${pkgs.cfssl}/bin/cfssl serve"
-            (opt "address" address)
-            (opt "port" (toString port))
-            (opt "ca" ca)
-            (opt "ca-key" caKey)
-            (opt "ca-bundle" caBundle)
-            (opt "int-bundle" intBundle)
-            (opt "int-dir" intDir)
-            (opt "metadata" metadata)
-            (opt "remote" remote)
-            (opt "config" configFile)
-            (opt "responder" responder)
-            (opt "responder-key" responderKey)
-            (opt "tls-key" tlsKey)
-            (opt "tls-cert" tlsCert)
-            (opt "mutual-tls-ca" mutualTlsCa)
-            (opt "mutual-tls-cn" mutualTlsCn)
-            (opt "mutual-tls-client-key" mutualTlsClientKey)
-            (opt "mutual-tls-client-cert" mutualTlsClientCert)
-            (opt "tls-remote-ca" tlsRemoteCa)
-            (opt "db-config" dbConfig)
-            (opt "loglevel" (toString logLevel))
-          ];
-      };
-    };
-
-    services.cfssl = {
-      ca = mkDefault "${cfg.dataDir}/ca.pem";
-      caKey = mkDefault "${cfg.dataDir}/ca-key.pem";
-    };
-  };
-}
diff --git a/nixos/modules/services/security/cfssl/cfssl-config.nix b/nixos/modules/services/security/cfssl/cfssl-config.nix
new file mode 100644
index 000000000000..5d4cea102627
--- /dev/null
+++ b/nixos/modules/services/security/cfssl/cfssl-config.nix
@@ -0,0 +1,182 @@
+{ config, lib, ... }:
+
+with lib;
+
+let
+  validCertUsages = [
+    "signing"
+    "digital signature"
+    "key encipherment"
+    "server auth"
+    "client auth"
+    "cert sign"
+    "crl sign"
+  ];
+
+  enabledProfiles = filterAttrs (_: profile: profile.enable) config.signing.profiles;
+  enabledAuthKeys = filterAttrs (_: profile: profile.enable) config.authKeys;
+
+  validAuthKeys = mapAttrsToList (_: key: key.name) enabledAuthKeys;
+
+  profileOptions = { config, name, ... }: {
+    options = {
+      expiry = mkOption {
+        description = "Certificate expiration time in hours.";
+        type = types.nullOr types.str;
+        default = null;
+        example = "8760h";
+      };
+
+      usages = mkOption {
+        description = "Cert usages";
+        type = types.nullOr (types.listOf (types.enum validCertUsages));
+        default = null;
+        example = "server";
+      };
+
+      caConstraint = {
+        isCA = mkOption {
+          description = "Whether certificate is CA.";
+          type = types.nullOr types.bool;
+          default = null;
+        };
+
+        maxPathLength = mkOption {
+          description = "Certificate max path length";
+          type = types.nullOr types.int;
+          default = null;
+        };
+
+        maxPathLenZero = mkOption {
+          description = "Certificate max path zero length";
+          type = types.nullOr types.bool;
+          default = null;
+        };
+      };
+
+      nameWhitelist = mkOption {
+        description = "Regular expression for premitted SANs.";
+        type = types.nullOr types.str;
+        default = null;
+      };
+
+      authKey = mkOption {
+        description = "Name of the cfssl authentication key to use.";
+        type = types.nullOr (types.enum validAuthKeys);
+        default = null;
+      };
+    };
+  };
+
+  authKeyOptions = { config, name, ... }: {
+    options = {
+      name = mkOption {
+        description = "Name of the auth key";
+        type = types.str;
+        default = name;
+      };
+
+      enable = mkOption {
+        description = "Whether to enable auth key";
+        type = types.bool;
+        default = true;
+      };
+
+      type = mkOption {
+        description = "Auth key type";
+        type = types.enum ["standard"];
+        default = "standard";
+      };
+
+      key = mkOption {
+        description = "Auth key value";
+        type = types.str;
+      };
+    };
+  };
+
+  filterEmpty = filterAttrsRecursive (_: v: v != null && v != {} && v != []);
+
+  toSigningProfile = profile: filterEmpty {
+    usages = profile.usages;
+    expiry = profile.expiry;
+    auth_key = profile.authKey;
+    ca_constraint = {
+      is_ca = profile.caConstraint.isCA;
+      max_path_len = profile.caConstraint.maxPathLength;
+      max_path_len_zero = profile.caConstraint.maxPathLenZero;
+    };
+    name_whitelist = profile.nameWhitelist;
+  };
+
+  toAuthKey = key: filterEmpty {
+    inherit (key) type key;
+  };
+
+in {
+  options = {
+    signing = {
+      profiles = mkOption {
+        description = "Attribute set of cert signing profiles.";
+        type = types.attrsOf (types.submodule ({ name, ...}: {
+          imports = [ profileOptions ];
+
+          options = {
+            enable = mkOption {
+              description = "Whether to enable profile.";
+              type = types.bool;
+              default = true;
+            };
+
+            name = mkOption {
+              description = "Name of the profile.";
+              type = types.str;
+              default = name;
+            };
+          };
+        }));
+        default = {};
+      };
+
+      default = mkOption {
+        description = "Default signing options.";
+        type = types.submodule profileOptions;
+        default = {};
+      };
+    };
+
+    authKeys = mkOption {
+      description = "Attribute set of auth keys.";
+      type = types.attrsOf (types.submodule authKeyOptions);
+      default = {};
+    };
+
+    generated = mkOption {
+      description = "Generated CFSSL configuration";
+      type = types.attrs;
+      internal = true;
+    };
+
+    file = mkOption {
+      description = "Generated config file";
+      type = types.package;
+      internal = true;
+    };
+  };
+
+  config = {
+    generated = filterEmpty {
+      signing = {
+        default = toSigningProfile config.signing.default;
+        profiles = mapAttrs' (_: p:
+          nameValuePair p.name (toSigningProfile p)
+        ) enabledProfiles;
+      };
+      auth_keys = mapAttrs' (_: k:
+        nameValuePair k.name (toAuthKey k)
+      ) enabledAuthKeys;
+    };
+
+    file = builtins.toFile "cfssl-config.json" (builtins.toJSON config.generated);
+  };
+}
diff --git a/nixos/modules/services/security/cfssl/default.nix b/nixos/modules/services/security/cfssl/default.nix
new file mode 100644
index 000000000000..1e614382ffa3
--- /dev/null
+++ b/nixos/modules/services/security/cfssl/default.nix
@@ -0,0 +1,358 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.cfssl;
+
+  csrCA = pkgs.writeText "cfssl-cacert-csr.json" (builtins.toJSON cfg.initca.csr);
+  csrCfssl = pkgs.writeText "cfssl-cert-csr.json" (builtins.toJSON cfg.initssl.csr);
+
+  # list of auth keys that require generation
+  generateAuthKeys =
+    filterAttrs (_: key: key.enable && key.generate) cfg.configuration.authKeys;
+
+in {
+  options.services.cfssl = {
+    enable = mkEnableOption "the CFSSL CA api-server";
+
+    dataDir = mkOption {
+      default = "/var/lib/cfssl";
+      type = types.path;
+      description = "Cfssl work directory.";
+    };
+
+    address = mkOption {
+      default = "127.0.0.1";
+      type = types.str;
+      description = "Address to bind.";
+    };
+
+    port = mkOption {
+      default = 8888;
+      type = types.ints.u16;
+      description = "Port to bind.";
+    };
+
+    ca = mkOption {
+      defaultText = "\${cfg.dataDir}/ca.pem";
+      type = types.str;
+      description = "CA used to sign the new certificate -- accepts '[file:]fname' or 'env:varname'.";
+    };
+
+    caKey = mkOption {
+      defaultText = "file:\${cfg.dataDir}/ca-key.pem";
+      type = types.str;
+      description = "CA private key -- accepts '[file:]fname' or 'env:varname'.";
+    };
+
+    caBundle = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Path to root certificate store.";
+    };
+
+    intBundle = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Path to intermediate certificate store.";
+    };
+
+    intDir = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Intermediates directory.";
+    };
+
+    metadata = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = ''
+        Metadata file for root certificate presence.
+        The content of the file is a json dictionary (k,v): each key k is
+        a SHA-1 digest of a root certificate while value v is a list of key
+        store filenames.
+      '';
+    };
+
+    remote = mkOption {
+      default = null;
+      type = types.nullOr types.str;
+      description = "Remote CFSSL server.";
+    };
+
+    configFile = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Path to configuration file. Do not put this in nix-store as it might contain secrets.";
+    };
+
+    configuration = mkOption {
+      default = {};
+      type = types.submodule {
+        imports = [ ./cfssl-config.nix ];
+
+        options = {
+          authKeys = mkOption {
+            type = types.attrsOf (types.submodule ({ config, ... }:{
+              options = {
+                generate = mkOption {
+                  description = "Whether to automatically generate auth key";
+                  type = types.bool;
+                  default = false;
+                };
+
+                length = mkOption {
+                  description = "Generated auth key length";
+                  type = types.int;
+                  default = 22;
+                };
+
+                file = mkOption {
+                  description = "Auth key file path.";
+                  type = types.nullOr types.path;
+                  default =
+                    if config.generate
+                    then "${cfg.dataDir}/${config.name}-key.secret" else null;
+                };
+              };
+
+              config = mkIf (config.file != null) {
+                key = "file:${config.file}";
+              };
+            }));
+          };
+        };
+      };
+      description = "CFSSL configuration.";
+    };
+
+    responder = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Certificate for OCSP responder.";
+    };
+
+    responderKey = mkOption {
+      default = null;
+      type = types.nullOr types.str;
+      description = "Private key for OCSP responder certificate. Do not put this in nix-store.";
+    };
+
+    tlsKey = mkOption {
+      default = null;
+      type = types.nullOr types.str;
+      description = "Other endpoint's CA private key. Do not put this in nix-store.";
+    };
+
+    tlsCert = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Other endpoint's CA to set up TLS protocol.";
+    };
+
+    mutualTlsCa = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Mutual TLS - require clients be signed by this CA.";
+    };
+
+    mutualTlsCn = mkOption {
+      default = null;
+      type = types.nullOr types.str;
+      description = "Mutual TLS - regex for whitelist of allowed client CNs.";
+    };
+
+    tlsRemoteCa = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "CAs to trust for remote TLS requests.";
+    };
+
+    mutualTlsClientCert = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Mutual TLS - client certificate to call remote instance requiring client certs.";
+    };
+
+    mutualTlsClientKey = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Mutual TLS - client key to call remote instance requiring client certs. Do not put this in nix-store.";
+    };
+
+    dbConfig = mkOption {
+      default = null;
+      type = types.nullOr types.path;
+      description = "Certificate db configuration file. Path must be writeable.";
+    };
+
+    initca = {
+      enable = mkOption {
+        default = true;
+        type = types.bool;
+        description = ''
+          Whether to automatically generate cfssl CA certificate and key,
+          if they don't exist.
+        '';
+      };
+
+      csr = mkOption {
+        description = "CSR spec for cfssl CA cert.";
+        type = types.attrs;
+        default = {
+          key = {
+            algo = "rsa";
+            size = 2048;
+          };
+          names = singleton {
+            CN = "CA";
+            O = "NixOS";
+            L = "auto-generated";
+          };
+        };
+      };
+    };
+
+    initssl = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Whether to automatically generate cfssl API webserver TLS cert and key,
+          if they don't exist.
+        '';
+      };
+
+      csr = mkOption {
+        description = "CSR spec for cfssl API cert.";
+        type = types.attrs;
+        default = {
+          key = {
+            algo = "rsa";
+            size = 2048;
+          };
+          CN = "cfssl";
+          hosts = [ cfg.address ];
+        };
+      };
+    };
+
+    logLevel = mkOption {
+      default = 1;
+      type = types.enum [ 0 1 2 3 4 5 ];
+      description = "Log level (0 = DEBUG, 5 = FATAL).";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.extraGroups.cfssl = {
+      gid = config.ids.gids.cfssl;
+    };
+
+    users.extraUsers.cfssl = {
+      description = "cfssl user";
+      createHome = true;
+      home = cfg.dataDir;
+      group = "cfssl";
+      uid = config.ids.uids.cfssl;
+    };
+
+    systemd.services.cfssl-bootstrap = mkIf (cfg.initca.enable || cfs.initssl.enable || generateAuthKeys != {}) {
+      description = "Kubernetes CFSSL bootstrap";
+      wantedBy = [ "cfssl.service" ];
+      before = [ "cfssl.service" ];
+      path = [ pkgs.cfssl ];
+      script = ''
+        ${optionalString cfg.initca.enable ''
+        if [ ! -f "${cfg.ca}" ]; then
+          cfssl genkey -initca ${csrCA} | \
+            cfssljson -bare ${cfg.dataDir}/ca
+        fi
+        ''}
+
+        ${optionalString cfg.initssl.enable ''
+          if [ ! -f "${cfg.tlsCert}" ]; then
+            cfssl gencert -ca "${cfg.ca}" -ca-key "${cfg.caKey}" ${csrCfssl} | \
+              cfssljson -bare ${cfg.dataDir}/cfssl
+          fi
+        ''}
+
+        ${concatMapStrings (key: ''
+          if [ ! -f "${key.file}" ]; then
+            head -c ${toString (key.length / 2)} /dev/urandom | \
+              od -An -t x | tr -d ' ' > "${key.file}"
+          fi
+        '') (attrValues generateAuthKeys)}
+      '';
+      serviceConfig = {
+        Type = "oneshot";
+        User = "cfssl";
+      };
+    };
+
+    systemd.services.cfssl = {
+      description = "CFSSL CA API server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      path = [ pkgs.curl ];
+
+      postStart = let
+        remote = "${if cfg.tlsCert != null then "https" else "http"}://${cfg.address}:${toString cfg.port}";
+      in ''
+        until curl --fail-early -fsk ${remote}/api/v1/cfssl/health -o /dev/null; do
+          echo "health check failed"
+          sleep 2
+        done
+      '';
+
+      serviceConfig = {
+        WorkingDirectory = cfg.dataDir;
+        StateDirectory = cfg.dataDir;
+        StateDirectoryMode = 700;
+        Restart = "always";
+        User = "cfssl";
+
+        ExecStart = with cfg; let
+          opt = n: v: optionalString (v != null) ''-${n}="${v}"'';
+        in lib.concatStringsSep " \\\n" [
+          "${pkgs.cfssl}/bin/cfssl serve"
+          (opt "address" address)
+          (opt "port" (toString port))
+          (opt "ca" ca)
+          (opt "ca-key" caKey)
+          (opt "ca-bundle" caBundle)
+          (opt "int-bundle" intBundle)
+          (opt "int-dir" intDir)
+          (opt "metadata" metadata)
+          (opt "remote" remote)
+          (opt "config" configFile)
+          (opt "responder" responder)
+          (opt "responder-key" responderKey)
+          (opt "tls-key" tlsKey)
+          (opt "tls-cert" tlsCert)
+          (opt "mutual-tls-ca" mutualTlsCa)
+          (opt "mutual-tls-cn" mutualTlsCn)
+          (opt "mutual-tls-client-key" mutualTlsClientKey)
+          (opt "mutual-tls-client-cert" mutualTlsClientCert)
+          (opt "tls-remote-ca" tlsRemoteCa)
+          (opt "db-config" dbConfig)
+          (opt "loglevel" (toString logLevel))
+        ];
+      };
+    };
+
+    services.cfssl = {
+      configFile = mkIf (cfg.configuration != {}) (mkDefault cfg.configuration.file);
+      ca = mkDefault "${cfg.dataDir}/ca.pem";
+      caKey = mkDefault "${cfg.dataDir}/ca-key.pem";
+      tlsCert = mkIf cfg.initssl.enable (mkDefault "${cfg.dataDir}/cfssl.pem");
+      tlsKey = mkIf cfg.initssl.enable (mkDefault "${cfg.dataDir}/cfssl-key.pem");
+
+      configuration.signing.default = mkDefault {
+        expiry = "8760h";
+        usages = ["signing" "key encipherment" "client auth" "server auth"];
+      };
+    };
+  };
+}
diff --git a/nixos/tests/cfssl.nix b/nixos/tests/cfssl.nix
index 513ed8c45741..4686e753c995 100644
--- a/nixos/tests/cfssl.nix
+++ b/nixos/tests/cfssl.nix
@@ -1,67 +1,81 @@
-import ./make-test.nix ({ pkgs, ...} : {
+import ./make-test.nix ({ pkgs, lib, ...}: with lib; {
   name = "cfssl";
 
-  machine = { config, lib, pkgs, ... }:
-  {
+  machine = { config, lib, pkgs, ... }: {
     networking.firewall.allowedTCPPorts = [ config.services.cfssl.port ];
 
-    services.cfssl.enable = true;
-    systemd.services.cfssl.after = [ "cfssl-init.service" ];
-
-    systemd.services.cfssl-init = {
-      description = "Initialize the cfssl CA";
-      wantedBy    = [ "multi-user.target" ];
-      serviceConfig = {
-        User             = "cfssl";
-        Type             = "oneshot";
-        WorkingDirectory = config.services.cfssl.dataDir;
+    services.cfssl = {
+      enable = true;
+      dataDir = "/var/lib/cfssl";
+      configuration = {
+        signing = {
+          profiles = {
+            test = {
+              usages = ["digital signature"];
+              authKey = "default";
+              expiry = "720h";
+            };
+          };
+        };
+        authKeys = {
+          default.generate = true;
+        };
       };
-      script = with pkgs; ''
-        ${cfssl}/bin/cfssl genkey -initca ${pkgs.writeText "ca.json" (builtins.toJSON {
+      initca = {
+        enable = true;
+        csr = {
           hosts = [ "ca.example.com" ];
           key = {
-            algo = "rsa"; size = 4096; };
-            names = [
-              {
-                C = "US";
-                L = "San Francisco";
-                O = "Internet Widgets, LLC";
-                OU = "Certificate Authority";
-                ST = "California";
-              }
-            ];
-        })} | ${cfssl}/bin/cfssljson -bare ca
-      '';
+            algo = "rsa";
+            size = 4096;
+          };
+          names = singleton {
+            C = "US";
+            L = "San Francisco";
+            O = "Internet Widgets, LLC";
+            OU = "Certificate Authority";
+            ST = "California";
+          };
+        };
+      };
+      initssl.enable = true;
     };
   };
 
-  testScript =
-  let
-    cfsslrequest = with pkgs; writeScript "cfsslrequest" ''
-      curl -X POST -H "Content-Type: application/json" -d @${csr} \
-        http://localhost:8888/api/v1/cfssl/newkey | ${cfssl}/bin/cfssljson /tmp/certificate
+  testScript = let
+    cfsslrequest = req: with pkgs; writeScript "cfsslrequest" ''
+      auth_key=$(cat /var/lib/cfssl/default-key.secret)
+      auth_token=$(cat ${req} | ${openssl}/bin/openssl dgst -sha256 -mac HMAC -macopt hexkey:$auth_key -binary | base64 -w0)
+      req_base64=$(cat ${req} | base64 -w0)
+      newkey_req="{\"token\": \"$auth_token\", \"request\": \"$req_base64\"}"
+      ${curl}/bin/curl -X POST -k -H "Content-Type: application/json" -d "$newkey_req" \
+        https://localhost:8888/api/v1/cfssl/newkey | ${cfssl}/bin/cfssljson /tmp/certificate
+
+      sign_request=$(echo "{\"certificate_request\": \"$(cat /tmp/certificate.csr)\", \"profile\": \"test\"}" | sed ':a;N;$!ba;s/\n/\\n/g')
+      auth_token=$(echo "$sign_request" | ${openssl}/bin/openssl dgst -sha256 -mac HMAC -macopt hexkey:$auth_key -binary | base64 -w0)
+      req_base64=$(echo "$sign_request" | base64 -w0)
+      newkey_req="{\"token\": \"$auth_token\", \"request\": \"$req_base64\"}"
+      ${curl}/bin/curl -X POST -k -H "Content-Type: application/json" -d "$newkey_req" \
+        https://localhost:8888/api/v1/cfssl/authsign | ${cfssl}/bin/cfssljson /tmp/certificate
     '';
-    csr = pkgs.writeText "csr.json" (builtins.toJSON {
+    req = pkgs.writeText "csr.json" (builtins.toJSON {
       CN = "www.example.com";
       hosts = [ "example.com" "www.example.com" ];
       key = {
         algo = "rsa";
         size = 2048;
       };
-      names = [
-        {
-          C = "US";
-          L = "San Francisco";
-          O = "Example Company, LLC";
-          OU = "Operations";
-          ST = "California";
-        }
-      ];
+      names = singleton {
+        C = "US";
+        L = "San Francisco";
+        O = "Example Company, LLC";
+        OU = "Operations";
+        ST = "California";
+      };
     });
-  in
-    ''
-      $machine->waitForUnit('cfssl.service');
-      $machine->waitUntilSucceeds('${cfsslrequest}');
-      $machine->succeed('ls /tmp/certificate-key.pem');
-    '';
+  in ''
+    $machine->waitForUnit('cfssl.service');
+    $machine->succeed('${cfsslrequest req}');
+    $machine->succeed('${pkgs.openssl}/bin/openssl verify -CAfile /var/lib/cfssl/ca.pem /tmp/certificate.pem');
+  '';
 })
