From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/lazaret: init
Date: Sat, 26 Dec 2026 14:27:39 +0000
Message-ID: <607655.patch.19a6fac995ca@nixpkgs.nixlore.dev>
In-Reply-To: <607655@nixpkgs.nixlore.dev>
References: <607655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607655/commits/19a6fac995cad5f512097cc4cf5f9078de0cb3c6
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226142739.WhGTt2gq1B2fAXhQBcIjnWxd2ltB_zO31W3xxiSfkQw@z>

Assisted-by: Claude Code (claude-fable-5-2)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/security/lazaret.nix   | 240 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/lazaret.nix                       |  44 ++++
 5 files changed, 288 insertions(+)
 create mode 100644 nixos/modules/services/security/lazaret.nix
 create mode 100644 nixos/tests/lazaret.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..f64c080add52 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [Lazaret](https://lazaret.app), a GTK desktop front-end for ClamAV that scans files, quarantines detections and raises alerts for detections found in the background. Available as [services.lazaret](#opt-services.lazaret.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..23d06a743122 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1606,6 +1606,7 @@
   ./services/security/intune.nix
   ./services/security/jitterentropy-rngd.nix
   ./services/security/kanidm.nix
+  ./services/security/lazaret.nix
   ./services/security/munge.nix
   ./services/security/nginx-sso.nix
   ./services/security/oauth2-proxy-nginx.nix
diff --git a/nixos/modules/services/security/lazaret.nix b/nixos/modules/services/security/lazaret.nix
new file mode 100644
index 000000000000..c1403e9fea8d
--- /dev/null
+++ b/nixos/modules/services/security/lazaret.nix
@@ -0,0 +1,240 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  lazaretSettings = config.services.lazaret;
+  liveTuning = lazaretSettings.liveTuning;
+  apiKeyFileSettings = lib.filterAttrs (settingName: keyFilePath: keyFilePath != null) {
+    virustotal-key-file = lazaretSettings.apiKeyFiles.virustotal;
+    abuse-ch-key-file = lazaretSettings.apiKeyFiles.abuseCh;
+  };
+  isOutsideStore =
+    keyFilePath: lib.hasPrefix "/" keyFilePath && !lib.hasPrefix builtins.storeDir keyFilePath;
+  fangfrischUrlhausKeyFile =
+    let
+      configuredKeyFile = lib.attrByPath [
+        "services"
+        "clamav"
+        "fangfrisch"
+        "urlhaus"
+        "authKeyFile"
+      ] null config;
+    in
+    if configuredKeyFile != null && isOutsideStore (toString configuredKeyFile) then
+      toString configuredKeyFile
+    else
+      null;
+  declaredSecretsByPath =
+    let
+      secretsWithPaths =
+        secretTool: declaredSecrets:
+        lib.mapAttrsToList (secretName: secretSettings: {
+          inherit secretName secretTool;
+          secretPath = toString (secretSettings.path or "");
+          secretOwner = secretSettings.owner or "root";
+          secretGroup = secretSettings.group or "root";
+          secretMode = secretSettings.mode or "0400";
+        }) declaredSecrets;
+    in
+    secretsWithPaths "age.secrets" (lib.attrByPath [ "age" "secrets" ] { } config)
+    ++ secretsWithPaths "sops.secrets" (lib.attrByPath [ "sops" "secrets" ] { } config);
+  modeLetsOthersRead =
+    secretMode:
+    let
+      modeDigits = lib.stringToCharacters secretMode;
+      groupAndOtherDigits = lib.drop (builtins.length modeDigits - 2) modeDigits;
+      digitHasReadBit = modeDigit: lib.toInt modeDigit >= 4;
+    in
+    builtins.any digitHasReadBit groupAndOtherDigits;
+  rootOnlySecretWarnings = lib.concatMap (
+    keyFilePath:
+    map
+      (
+        declaredSecret:
+        "services.lazaret.apiKeyFiles: ${keyFilePath} is the ${declaredSecret.secretTool}.${declaredSecret.secretName} secret, which only root can read, so Lazaret can't use it for online lookups. Set ${declaredSecret.secretTool}.${declaredSecret.secretName}.group = \"users\" and mode = \"0440\", or owner = your user."
+      )
+      (
+        builtins.filter (
+          declaredSecret:
+          declaredSecret.secretPath == keyFilePath
+          && builtins.elem declaredSecret.secretOwner [
+            "root"
+            "0"
+          ]
+          && !modeLetsOthersRead declaredSecret.secretMode
+        ) declaredSecretsByPath
+      )
+  ) (builtins.attrValues apiKeyFileSettings);
+  clamavSettings = config.services.clamav;
+  mergedConfigPath = "/run/lazaret/clamd.conf";
+
+  tunableSettingNames = [
+    "OnAccessPrevention"
+    "OnAccessExtraScanning"
+    "ScanPE"
+    "ScanELF"
+    "ScanOLE2"
+    "ScanPDF"
+    "ScanHTML"
+    "ScanMail"
+    "ScanArchive"
+    "ScanSWF"
+    "ScanXMLDOCS"
+    "ScanHWP3"
+    "AlertBrokenExecutables"
+    "AlertEncrypted"
+    "AlertEncryptedArchive"
+    "AlertEncryptedDoc"
+    "AlertOLE2Macros"
+    "AlertExceedsMax"
+    "DetectPUA"
+    "HeuristicAlerts"
+    "Bytecode"
+    "MaxScanTime"
+    "MaxRecursion"
+    "MaxFiles"
+    "MaxDirectoryRecursion"
+    "MaxEmbeddedPE"
+    "MaxScanSize"
+    "MaxFileSize"
+    "OnAccessMaxFileSize"
+    "PCREMaxFileSize"
+    "OnAccessIncludePath"
+    "OnAccessExcludePath"
+    "ExcludePath"
+    "ExcludePUA"
+    "OnAccessExcludeRootUID"
+    "MaxThreads"
+  ];
+  liveTuningBind = [ "-${mergedConfigPath}:/etc/clamav/clamd.conf" ];
+
+in
+{
+  options.services.lazaret = {
+    enable = lib.mkEnableOption "Lazaret in the background for every graphical user session, so detections raise alerts";
+    package = lib.mkPackageOption pkgs "lazaret" { };
+    apiKeyFiles = {
+      virustotal = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = lib.literalExpression "config.age.secrets.virustotal-key.path";
+        description = ''
+          Runtime path of a file holding the VirusTotal API key, for example an agenix or
+          sops-nix secret owned by the desktop user. Only the path is stored, as a system-wide
+          dconf default, never the key. When set, Lazaret uses this file and doesn't offer to
+          paste a key.
+        '';
+      };
+      abuseCh = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = fangfrischUrlhausKeyFile;
+        defaultText = lib.literalExpression "config.services.clamav.fangfrisch.urlhaus.authKeyFile";
+        example = lib.literalExpression "config.age.secrets.abuse-ch-key.path";
+        description = ''
+          Runtime path of a file holding the abuse.ch Auth-Key used for MalwareBazaar lookups.
+          Only the path is stored, never the key. Defaults to the key fangfrisch uses for URLhaus
+          signature downloads, which the desktop user must be able to read.
+        '';
+      };
+    };
+    liveTuning = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = lazaretSettings.enable && clamavSettings.daemon.enable;
+        defaultText = lib.literalExpression "config.services.lazaret.enable && config.services.clamav.daemon.enable";
+        description = ''
+          Whether Lazaret may change the allowed clamd settings at runtime. Each change asks for
+          administrator authorization. Changes are stored outside the Nix configuration, so they
+          drift from it until you copy them over or reset them. Changes that reduce protection
+          end on their own after `reductionLifetime`.
+        '';
+      };
+      allowedSettings = lib.mkOption {
+        type = lib.types.listOf (lib.types.enum tunableSettingNames);
+        default = [
+          "DetectPUA"
+          "HeuristicAlerts"
+          "AlertOLE2Macros"
+          "AlertEncrypted"
+          "ScanArchive"
+          "AlertExceedsMax"
+        ];
+        example = [
+          "OnAccessMaxFileSize"
+          "OnAccessIncludePath"
+        ];
+        description = ''
+          The clamd settings that may change at runtime. Only settings whose value type Lazaret
+          knows can be listed; settings that run commands or change identity, such as VirusEvent
+          or User, are never among them.
+        '';
+      };
+      reductionLifetime = lib.mkOption {
+        type = lib.types.ints.positive;
+        default = 86400;
+        description = "Seconds after which a runtime change that reduces protection ends on its own.";
+      };
+    };
+  };
+
+  config = lib.mkMerge [
+    (lib.mkIf lazaretSettings.enable {
+      services.clamav.daemon.enable = lib.mkDefault true;
+      services.clamav.updater.enable = lib.mkDefault true;
+      environment.systemPackages = [ lazaretSettings.package ];
+      systemd.packages = [ lazaretSettings.package ];
+      systemd.user.services.lazaret = {
+        wantedBy = [ "graphical-session.target" ];
+        path = [ "/run/current-system/sw" ];
+      };
+    })
+    (lib.mkIf (apiKeyFileSettings != { }) {
+      assertions = lib.mapAttrsToList (settingName: keyFilePath: {
+        assertion = isOutsideStore keyFilePath;
+        message = "services.lazaret.apiKeyFiles: ${keyFilePath} must be an absolute path outside the Nix store, so the key never ends up in it";
+      }) apiKeyFileSettings;
+      warnings = rootOnlySecretWarnings;
+      programs.dconf = {
+        enable = true;
+        profiles.user.databases = [
+          { settings."page/codeberg/wvhulle/Lazaret" = apiKeyFileSettings; }
+        ];
+      };
+    })
+    (lib.mkIf liveTuning.enable {
+      assertions = [
+        {
+          assertion = clamavSettings.daemon.enable;
+          message = "services.lazaret.liveTuning needs services.clamav.daemon.enable";
+        }
+      ];
+
+      environment.etc."lazaret/tunable-settings".text = lib.concatLines liveTuning.allowedSettings;
+      environment.etc."lazaret/reduction-lifetime".text = toString liveTuning.reductionLifetime;
+      environment.systemPackages = [ lazaretSettings.package ];
+      services.dbus.packages = [ lazaretSettings.package ];
+      security.polkit.enable = true;
+
+      systemd.tmpfiles.rules = [ "d /var/lib/lazaret 0755 root root -" ];
+
+      systemd.packages = [ lazaretSettings.package ];
+      systemd.services.lazaret-settings-merge.requiredBy = [
+        "clamav-daemon.service"
+      ]
+      ++ lib.optional clamavSettings.clamonacc.enable "clamav-clamonacc.service";
+      systemd.timers.lazaret-reduction-expiry.wantedBy = [ "timers.target" ];
+
+      systemd.services.clamav-daemon.serviceConfig = {
+        BindReadOnlyPaths = liveTuningBind;
+        RuntimeDirectoryPreserve = true;
+      };
+      systemd.services.clamav-clamonacc.serviceConfig.BindReadOnlyPaths =
+        lib.mkIf clamavSettings.clamonacc.enable liveTuningBind;
+    })
+  ];
+
+  meta.maintainers = with lib.maintainers; [ wvhulle ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..0b4d5882d7ce 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1032,6 +1032,7 @@ in
   };
   lauti = runTest ./lauti.nix;
   lavalink = runTest ./lavalink.nix;
+  lazaret = runTest ./lazaret.nix;
   leaps = runTest ./leaps.nix;
   legit = runTest ./legit.nix;
   lemmy = runTest ./lemmy.nix;
diff --git a/nixos/tests/lazaret.nix b/nixos/tests/lazaret.nix
new file mode 100644
index 000000000000..964c17dbc7a6
--- /dev/null
+++ b/nixos/tests/lazaret.nix
@@ -0,0 +1,44 @@
+{ lib, pkgs, ... }:
+{
+  name = "lazaret";
+  meta.maintainers = with lib.maintainers; [ wvhulle ];
+
+  nodes.machine = {
+    services.lazaret.enable = true;
+    services.clamav.updater.enable = false;
+
+    systemd.tmpfiles.settings."10-clamav-test-signature"."/var/lib/clamav/test.hdb".L.argument = "${
+      pkgs.runCommand
+        "test.hdb"
+        { }
+        ''
+          echo CLAMAVTEST > testfile
+          ${lib.getExe' pkgs.clamav "sigtool"} --sha256 testfile > $out
+        ''
+    }";
+  };
+
+  testScript = ''
+    admin_bus_name = "page.codeberg.wvhulle.Lazaret.ClamavAdmin"
+    admin_object_path = "/page/codeberg/wvhulle/Lazaret/ClamavAdmin1"
+
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("lazaret --version")
+
+    with subtest("clamd runs on the configuration merged by Lazaret"):
+        machine.wait_for_unit("lazaret-settings-merge.service")
+        machine.wait_for_unit("clamav-daemon.service")
+        machine.succeed("test -s /run/lazaret/clamd.conf")
+        machine.wait_for_unit("lazaret-reduction-expiry.timer")
+
+    with subtest("allowed settings reach the admin service"):
+        machine.succeed("grep -x DetectPUA /etc/lazaret/tunable-settings")
+
+    with subtest("the admin service is activated over the system bus"):
+        machine.succeed(f"busctl introspect {admin_bus_name} {admin_object_path} | grep ClamavAdmin1")
+        machine.wait_for_unit("lazaret-clamav-admin.service")
+
+    with subtest("the alert service is installed for graphical sessions"):
+        machine.succeed("test -e /etc/systemd/user/graphical-session.target.wants/lazaret.service")
+  '';
+}
