From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pounce: init
Date: Tue, 29 Dec 2026 12:05:25 +0000
Message-ID: <608903.patch.2f7e28d37276@nixpkgs.nixlore.dev>
In-Reply-To: <608903@nixpkgs.nixlore.dev>
References: <608903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608903/commits/2f7e28d3727670ba5ec5e25076391184379eece9
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229120525.pZdl421ufXa8owWjRtJsw2IdRzoiiwmkYoBHK9bRfM8@z>

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 doc/manpage-urls.json                         |   1 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/pounce/default.nix    | 122 ++++++++++++++++++
 .../services/networking/pounce/format.nix     |  60 +++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/pounce.nix                        |  54 ++++++++
 pkgs/by-name/po/pounce/package.nix            |   9 ++
 7 files changed, 248 insertions(+)
 create mode 100644 nixos/modules/services/networking/pounce/default.nix
 create mode 100644 nixos/modules/services/networking/pounce/format.nix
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
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5dfde97958cf..78e63bf2e187 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1440,6 +1440,7 @@
   ./services/networking/portmaster.nix
   ./services/networking/porxie.nix
   ./services/networking/powerdns.nix
+  ./services/networking/pounce/default.nix
   ./services/networking/pppd.nix
   ./services/networking/pptpd.nix
   ./services/networking/privoxy.nix
diff --git a/nixos/modules/services/networking/pounce/default.nix b/nixos/modules/services/networking/pounce/default.nix
new file mode 100644
index 000000000000..2f4397273712
--- /dev/null
+++ b/nixos/modules/services/networking/pounce/default.nix
@@ -0,0 +1,122 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mapAttrs'
+    mapAttrsToList
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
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
+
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
+    networking.firewall.allowedTCPPorts = mapAttrsToList (
+      _: cfg': mkIf cfg'.openFirewall cfg'.settings.local-port
+    ) cfg.instances;
+
+    systemd.services = mapAttrs' (
+      name: cfg':
+      lib.nameValuePair "pounce-${name}" {
+        description = "Pounce, IRC bouncer; ${name}";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStart = "${getExe cfg.package} ${format.generate "pounce-${name}.conf" cfg'.settings}";
+          StateDirectory = "pounce";
+          Environment = [ "HOME=/var/lib/pounce" ];
+          DynamicUser = true;
+          Restart = "on-failure";
+        };
+      }
+    ) cfg.instances;
+  };
+}
diff --git a/nixos/modules/services/networking/pounce/format.nix b/nixos/modules/services/networking/pounce/format.nix
new file mode 100644
index 000000000000..a04fdcb8fd71
--- /dev/null
+++ b/nixos/modules/services/networking/pounce/format.nix
@@ -0,0 +1,60 @@
+{ lib, pkgs, ... }:
+let
+  inherit (lib)
+    concatLines
+    concatStringsSep
+    types
+    mapAttrsToList
+    pipe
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
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c0a66aec395a..307bb77b73e2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1551,6 +1551,7 @@ in
     pkgs = pkgsLinux;
   };
   postgrest = runTest ./postgrest.nix;
+  pounce = runTest ./pounce.nix;
   power-profiles-daemon = runTest ./power-profiles-daemon.nix;
   powerdns = runTest ./powerdns.nix;
   powerdns-admin = handleTest ./powerdns-admin.nix { };
diff --git a/nixos/tests/pounce.nix b/nixos/tests/pounce.nix
new file mode 100644
index 000000000000..796cba8fca78
--- /dev/null
+++ b/nixos/tests/pounce.nix
@@ -0,0 +1,54 @@
+{ lib, ... }:
+let
+  certs = import ./common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+  # import certificate and key into store to allow impure builds to work
+  cert = builtins.path {
+    path = certs."${domain}".cert;
+  };
+  key = builtins.path {
+    path = certs."${domain}".key;
+  };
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
+    machine = { nodes, ... }: {
+      networking.hosts."${nodes.irc.networking.primaryIPAddress}" = [ domain ];
+      security.pki.certificateFiles = [ certs.ca.cert ];
+
+      services.pounce = {
+        enable = true;
+        instances.local.settings = {
+          host = domain;
+          nick = "foo";
+          local-cert = cert;
+          local-priv = key;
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
diff --git a/pkgs/by-name/po/pounce/package.nix b/pkgs/by-name/po/pounce/package.nix
index 71709003900e..a75a20d04953 100644
--- a/pkgs/by-name/po/pounce/package.nix
+++ b/pkgs/by-name/po/pounce/package.nix
@@ -25,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  # instead of using pkg-config to discover openssl, we need to force it to use openssl.bin, and not openssl.lib
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail \
+        "defvar OPENSSL_BIN openssl exec_prefix /bin/openssl" \
+        "defstr OPENSSL_BIN ${lib.getExe openssl}"
+  '';
+
   buildFlags = [ "all" ];
 
   makeFlags = [
@@ -36,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple multi-client TLS-only IRC bouncer";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
+    mainProgram = "pounce";
     maintainers = with lib.maintainers; [ edef ];
   };
 })
