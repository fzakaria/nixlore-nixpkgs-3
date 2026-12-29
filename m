From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pounce: init
Date: Tue, 29 Dec 2026 12:05:25 +0000
Message-ID: <608903.patch.fb667520f303@nixpkgs.nixlore.dev>
In-Reply-To: <608903@nixpkgs.nixlore.dev>
References: <608903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608903/commits/fb667520f3034be057aee2ceacbea6f621a61f46
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/pounce/default.nix    | 90 +++++++++++++++++++
 .../services/networking/pounce/format.nix     | 48 ++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/pounce.nix                        | 70 +++++++++++++++
 pkgs/by-name/po/pounce/package.nix            |  9 ++
 6 files changed, 219 insertions(+)
 create mode 100644 nixos/modules/services/networking/pounce/default.nix
 create mode 100644 nixos/modules/services/networking/pounce/format.nix
 create mode 100644 nixos/tests/pounce.nix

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
index 000000000000..92002d9be2bd
--- /dev/null
+++ b/nixos/modules/services/networking/pounce/default.nix
@@ -0,0 +1,90 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mapAttrsToList
+    mkEnableOption
+    mkIf
+    mkMerge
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
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 6697;
+      };
+
+      nick = mkOption {
+        type = types.str;
+      };
+    };
+  };
+
+  instanceModule = types.submodule {
+    options = {
+      name = mkOption {
+        type = types.str;
+      };
+      settings = mkOption {
+        type = instanceSettingsModule;
+        default = { };
+      };
+    };
+  };
+
+  cfg = config.services.pounce;
+in
+{
+  options.services.pounce = {
+    enable = mkEnableOption "pounce, IRC bouncer";
+
+    package = mkPackageOption pkgs "pounce" { };
+
+    instances = mkOption {
+      type = types.attrsOf instanceModule;
+      default = { };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.instances != { };
+        message = "pounce: Instances must be configured in services.pounce.instances";
+      }
+    ];
+
+    systemd.services = mkMerge (
+      mapAttrsToList (name: cfg': {
+        "pounce-${name}" = {
+          description = "Pounce, IRC bouncer; ${name}";
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            ExecStart = "${getExe cfg.package} ${format.generate "pounce-${name}.conf" cfg'.settings}";
+            StateDirectory = "pounce";
+            Environment = [ "HOME=/var/lib/pounce" ];
+            DynamicUser = true;
+            Restart = "on-failure";
+          };
+        };
+      }) cfg.instances
+    );
+  };
+}
diff --git a/nixos/modules/services/networking/pounce/format.nix b/nixos/modules/services/networking/pounce/format.nix
new file mode 100644
index 000000000000..179df52d17db
--- /dev/null
+++ b/nixos/modules/services/networking/pounce/format.nix
@@ -0,0 +1,48 @@
+{ lib, pkgs, ... }:
+let
+  inherit (lib)
+    concatLines
+    concatStringsSep
+    types
+    mapAttrsToList
+    pipe
+    ;
+
+  scalar =
+    with types;
+    oneOf [
+      str
+      path
+      int
+      bool
+    ];
+  type =
+    with types;
+    attrsOf (oneOf [
+      scalar
+      (listOf scalar)
+    ]);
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
index 000000000000..b0a57303f6c9
--- /dev/null
+++ b/nixos/tests/pounce.nix
@@ -0,0 +1,70 @@
+{ lib, pkgs, ... }:
+{
+  name = "pounce";
+
+  meta = with lib.maintainers; {
+    maintainers = [ Scrumplex ];
+  };
+
+  nodes = {
+    irc =
+      let
+        cert =
+          pkgs.runCommand "pounce-certs"
+            {
+              nativeBuildInputs = [
+                pkgs.pounce
+                pkgs.openssl
+              ];
+            }
+            ''
+              pounce -g $out
+            '';
+      in
+      {
+        networking.firewall.allowedTCPPorts = [ 6697 ];
+        services.inspircd = {
+          enable = true;
+          package = pkgs.inspircdMinimal;
+          config = ''
+            <bind address="" port="6697" type="clients" sslprofile="clients">
+            <connect name="main" allow="*" pingfreq="15">
+            <sslprofile name="clients" provider="openssl" certfile="${cert}" keyfile="${cert}">
+          '';
+        };
+      };
+    machine =
+      let
+        cert =
+          pkgs.runCommand "pounce-certs"
+            {
+              nativeBuildInputs = [
+                pkgs.pounce
+                pkgs.openssl
+              ];
+            }
+            ''
+              pounce -g $out
+            '';
+      in
+      {
+        services.pounce = {
+          enable = true;
+          instances.local.settings = {
+            host = "irc";
+            nick = "foo";
+            local-cert = cert;
+            local-priv = cert;
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    irc.start()
+    irc.wait_for_unit("inspircd.service")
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
