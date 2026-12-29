From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/pounce: init
Date: Tue, 29 Dec 2026 12:05:26 +0000
Message-ID: <608903.patch.5c08c6df4ccd@nixpkgs.nixlore.dev>
In-Reply-To: <608903@nixpkgs.nixlore.dev>
References: <608903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608903/commits/5c08c6df4ccd9bb117f625b90f72d32069147fd9
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 doc/manpage-urls.json                         |   1 +
 nixos/doc/manual/redirects.json               |   9 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/pounce/default.nix    | 162 ++++++++++++++++++
 .../services/networking/pounce/format.nix     |  60 +++++++
 .../services/networking/pounce/pounce.md      |  34 ++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/pounce.nix                        |  56 ++++++
 8 files changed, 324 insertions(+)
 create mode 100644 nixos/modules/services/networking/pounce/default.nix
 create mode 100644 nixos/modules/services/networking/pounce/format.nix
 create mode 100644 nixos/modules/services/networking/pounce/pounce.md
 create mode 100644 nixos/tests/pounce.nix

diff --git a/doc/manpage-urls.json b/doc/manpage-urls.json
index 4533ec2743f7..89c41c0c7c75 100644
--- a/doc/manpage-urls.json
+++ b/doc/manpage-urls.json
@@ -96,6 +96,7 @@
   "passwd(5)": "https://man.archlinux.org/man/passwd.5",
   "portablectl(1)": "https://www.freedesktop.org/software/systemd/man/portablectl.html",
   "portals.conf(5)": "https://github.com/flatpak/xdg-desktop-portal/blob/1.18.1/doc/portals.conf.rst.in",
+  "pounce(1)": "https://git.causal.agency/pounce/about/pounce.1",
   "poweroff(8)": "https://www.freedesktop.org/software/systemd/man/poweroff.html",
   "pstore.conf(5)": "https://www.freedesktop.org/software/systemd/man/pstore.conf.html",
   "pstore.conf.d(5)": "https://www.freedesktop.org/software/systemd/man/pstore.conf.d.html",
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 9eaec67a1492..9f787a3508c4 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -224,6 +224,15 @@
   "module-services-onedrive": [
     "index.html#module-services-onedrive"
   ],
+  "module-services-pounce": [
+    "index.html#module-services-pounce"
+  ],
+  "module-services-pounce-handling-secrets": [
+    "index.html#module-services-pounce-handling-secrets"
+  ],
+  "module-services-pounce-usage": [
+    "index.html#module-services-pounce-usage"
+  ],
   "module-services-rnsd": [
     "index.html#module-services-rnsd"
   ],
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..6a87f0661979 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1440,6 +1440,7 @@
   ./services/networking/pleroma.nix
   ./services/networking/portmaster.nix
   ./services/networking/porxie.nix
+  ./services/networking/pounce/default.nix
   ./services/networking/powerdns.nix
   ./services/networking/pppd.nix
   ./services/networking/pptpd.nix
diff --git a/nixos/modules/services/networking/pounce/default.nix b/nixos/modules/services/networking/pounce/default.nix
new file mode 100644
index 000000000000..ecf6c69ea4f7
--- /dev/null
+++ b/nixos/modules/services/networking/pounce/default.nix
@@ -0,0 +1,162 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    attrNames
+    genAttrs
+    getExe
+    intersectLists
+    mapAttrs'
+    mapAttrsToList
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  # local-cert is most likely not a secret, but it wouldn't hurt
+  # client-cert may be a certificate+private key bundle, so it definitely needs to be in this list
+  credentialPathFields = [
+    "local-cert"
+    "local-priv"
+    "client-cert"
+    "client-priv"
+  ];
+  credentialIdentifier = field: "auto-${field}";
+
+  format = import ./format.nix { inherit lib pkgs; };
+
+  instanceSettingsModule = types.submodule {
+    freeformType = format.type;
+    options = {
+      host = mkOption {
+        type = types.str;
+        description = ''
+          Connect to host.
+        '';
+      };
+      local-port = mkOption {
+        type = types.port;
+        default = 6697;
+        description = ''
+          Bind to port.
+        '';
+        example = 6767;
+      };
+    };
+  };
+
+  instanceModule = types.submodule {
+    options = {
+      openFirewall = mkOption {
+        default = false;
+        description = ''
+          Whether to open this instance's listen port on the firewall.
+        '';
+        example = true;
+        type = types.bool;
+      };
+
+      environmentFiles = mkOption {
+        default = [ ];
+        description = ''
+          Environment files loaded by the systemd service of this instance.
+        '';
+        example = true;
+        type = types.listOf types.path;
+      };
+
+      settings = mkOption {
+        default = { };
+        description = ''
+          Configuration for the pounce instance.
+
+          See {manpage}`pounce(1)` for available options.
+        '';
+        type = instanceSettingsModule;
+      };
+    };
+  };
+  cfg = config.services.pounce;
+in
+{
+  options.services.pounce = {
+    enable = mkEnableOption "pounce an IRC bouncer";
+
+    package = mkPackageOption pkgs "pounce" { };
+
+    instances = mkOption {
+      type = types.attrsOf instanceModule;
+      default = { };
+      description = ''
+        Attribute set of pounce instances.
+      '';
+      example = {
+        libera = {
+          settings = {
+            host = "irc.libera.chat";
+            port = 6697;
+            nick = "pouncer";
+          };
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.instances != { };
+        message = "pounce: Instances must be configured in services.pounce.instances";
+      }
+    ]
+    ++ mapAttrsToList (name: cfg': {
+      assertion = cfg'.settings ? host;
+      message = "pounce: services.pounce.instances.\"${name}\".settings.host is required but not set.";
+    }) cfg.instances;
+
+    networking.firewall.allowedTCPPorts = mkMerge (
+      mapAttrsToList (_: cfg': mkIf cfg'.openFirewall [ cfg'.settings.local-port ]) cfg.instances
+    );
+
+    systemd.services = mapAttrs' (
+      name: cfg':
+      let
+        inherit (cfg') settings;
+
+        # Handle file paths that tend to be outside of the Nix store
+        credentials = intersectLists (attrNames settings) credentialPathFields;
+        remapped =
+          settings // genAttrs credentials (field: "$CREDENTIALS_DIRECTORY/${credentialIdentifier field}");
+
+        configFile = format.generate "pounce-${name}.conf" remapped;
+      in
+      lib.nameValuePair "pounce-${name}" {
+        after = [ "network.target" ];
+        description = "Pounce, IRC bouncer; ${name}";
+        serviceConfig = {
+          DynamicUser = true;
+          Environment = [ "HOME=/var/lib/pounce/${name}" ];
+          EnvironmentFile = mkIf (cfg'.environmentFiles != [ ]) cfg'.environmentFiles;
+          ExecStart = [ "${getExe cfg.package} \${STATE_DIRECTORY}/config" ];
+          ExecStartPre = [ "${getExe pkgs.envsubst} -i ${configFile} -o \${STATE_DIRECTORY}/config" ];
+          LoadCredential = map (field: "${credentialIdentifier field}:${settings.${field}}") credentials;
+          Restart = "on-failure";
+          StateDirectory = "pounce/${name}";
+        };
+        wantedBy = [ "multi-user.target" ];
+      }
+    ) cfg.instances;
+  };
+
+  meta = {
+    doc = ./pounce.md;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+  };
+}
diff --git a/nixos/modules/services/networking/pounce/format.nix b/nixos/modules/services/networking/pounce/format.nix
new file mode 100644
index 000000000000..316a05ea532d
--- /dev/null
+++ b/nixos/modules/services/networking/pounce/format.nix
@@ -0,0 +1,60 @@
+{ lib, pkgs, ... }:
+let
+  inherit (lib)
+    concatLines
+    concatStringsSep
+    mapAttrsToList
+    pipe
+    types
+    ;
+  inherit (types)
+    attrsOf
+    bool
+    either
+    int
+    listOf
+    oneOf
+    path
+    str
+    ;
+
+  scalar =
+    oneOf [
+      str
+      path
+      int
+      bool
+    ]
+    // {
+      description = "pounce value (string, path, int or bool)";
+    };
+
+  vector = listOf scalar // {
+    description = "list of ${scalar.description}";
+  };
+
+  type = attrsOf (either scalar vector);
+
+  serializeBool = k: v: if v then k else null;
+  serializeList = k: v: serializeKeyVal k (concatStringsSep "," v);
+  serializeKeyVal = k: v: "${k} = ${toString v}";
+
+  generate =
+    name: attrs:
+    pipe attrs [
+      (mapAttrsToList (
+        k: v:
+        if builtins.isBool v then
+          serializeBool k v
+        else if builtins.isList v then
+          serializeList k v
+        else
+          serializeKeyVal k v
+      ))
+      concatLines
+      (pkgs.writeText name)
+    ];
+in
+{
+  inherit type generate;
+}
diff --git a/nixos/modules/services/networking/pounce/pounce.md b/nixos/modules/services/networking/pounce/pounce.md
new file mode 100644
index 000000000000..a282b6b8ac7a
--- /dev/null
+++ b/nixos/modules/services/networking/pounce/pounce.md
@@ -0,0 +1,34 @@
+# pounce {#module-services-pounce}
+
+[pounce](https://git.causal.agency/pounce/about/) is a multi-client, TLS-only IRC bouncer.
+
+## Usage {#module-services-pounce-usage}
+
+```nix
+{ ... }: {
+  services.pounce = {
+    enable = true;
+    instances.libera.settings = {
+      host = "irc.libera.chat"; # The IRC host to connect to
+      # port = 6697; # Port IRC TLS port to connect to. Defaults to 6697.
+      nick = "pouncer";
+
+      local-host = "pounce.local"; # The hostname pounce is listening on. May be an IP address.
+      # local-port = 6697; # The TLS port pounce is listening on. Defaults to 6697.
+
+      local-cert = /run/secrets/pounce.local.pem; # TLS certificate presented to clients. CN= should match value of local-host
+      local-priv = /run/secrets/pounce.local.key; # TLS private key used for communication with clients.
+    };
+  };
+}
+```
+
+## Handling Secrets {#module-services-pounce-handling-secrets}
+
+pounce instances are running using systemd `DynamicUser=`.
+Paths that may contain private keys configured in {option}`services.pounce.instances.<name>.settings` are automatically mapped to utilize systemd `LoadCredential=`.
+Other paths must be world accessible, for example by including them in `/nix/store`.
+
+The config file generated by the NixOS module supports environment variable substitution.
+You may specify environment variables or fields like `local-pass` or `pass` to avoid leaking credentials into the Nix store.
+Values for these environment variables may be provided using the {option}`services.pounce.instances.<name>.environmentFiles` option.
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e2249d8211a6..78089039c926 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1553,6 +1553,7 @@ in
     pkgs = pkgsLinux;
   };
   postgrest = runTest ./postgrest.nix;
+  pounce = runTest ./pounce.nix;
   power-profiles-daemon = runTest ./power-profiles-daemon.nix;
   powerdns = runTest ./powerdns.nix;
   powerdns-admin = handleTest ./powerdns-admin.nix { };
diff --git a/nixos/tests/pounce.nix b/nixos/tests/pounce.nix
new file mode 100644
index 000000000000..d93c3aadedca
--- /dev/null
+++ b/nixos/tests/pounce.nix
@@ -0,0 +1,56 @@
+{ lib, ... }:
+let
+  certs = import ./common/acme/server/snakeoil-certs.nix;
+  inherit (certs) domain;
+  inherit (certs."${domain}") cert key;
+in
+{
+  name = "pounce";
+
+  meta = with lib.maintainers; {
+    maintainers = [ Scrumplex ];
+  };
+
+  nodes = {
+    irc = {
+      networking.firewall.allowedTCPPorts = [ 6697 ];
+
+      services.ergochat = {
+        enable = true;
+        settings.server.listeners.":6697".tls = {
+          inherit cert key;
+        };
+      };
+    };
+    machine = { nodes, pkgs, ... }: {
+      networking.hosts."${nodes.irc.networking.primaryIPAddress}" = [ domain ];
+      security.pki.certificateFiles = [ certs.ca.cert ];
+
+      services.pounce = {
+        enable = true;
+        instances.local = {
+          openFirewall = true;
+          environmentFiles = [
+            (pkgs.writeText "pounce.env" ''
+              NICKNAME=foo
+            '')
+          ];
+          settings = {
+            host = domain;
+            nick = "$NICKNAME";
+            local-cert = cert;
+            local-priv = key;
+          };
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    irc.start()
+    irc.wait_for_unit("ergochat.service")
+
+    start_all()
+    machine.wait_for_unit("pounce-local.service")
+  '';
+}
