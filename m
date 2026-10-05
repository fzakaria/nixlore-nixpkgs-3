From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oikb: init at 0.6.0
Date: Mon, 05 Oct 2026 18:56:54 +0000
Message-ID: <570582.patch.959036fa8f58@nixpkgs.nixlore.dev>
In-Reply-To: <570582@nixpkgs.nixlore.dev>
References: <570582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570582/commits/959036fa8f584bff36cfea89f9f6bec2901fcb45
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted-by: claude Sonnet 5
---
 nixos/modules/module-list.nix        |   1 +
 nixos/modules/services/misc/oikb.nix | 188 +++++++++++++++++++++++++++
 nixos/tests/all-tests.nix            |   1 +
 nixos/tests/oikb.nix                 |  47 +++++++
 pkgs/by-name/oi/oikb/package.nix     |  97 ++++++++++++++
 5 files changed, 334 insertions(+)
 create mode 100644 nixos/modules/services/misc/oikb.nix
 create mode 100644 nixos/tests/oikb.nix
 create mode 100644 pkgs/by-name/oi/oikb/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cec0b41d2ca9..ee3bfcba2ba1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -987,6 +987,7 @@
   ./services/misc/nzbget.nix
   ./services/misc/nzbhydra2.nix
   ./services/misc/octoprint.nix
+  ./services/misc/oikb.nix
   ./services/misc/ollama.nix
   ./services/misc/ollaya.nix
   ./services/misc/ombi.nix
diff --git a/nixos/modules/services/misc/oikb.nix b/nixos/modules/services/misc/oikb.nix
new file mode 100644
index 000000000000..68137c6eadee
--- /dev/null
+++ b/nixos/modules/services/misc/oikb.nix
@@ -0,0 +1,188 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.oikb;
+  inherit (cfg) daemonConfig;
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    mkPackageOption
+    types
+    mkIf
+    getExe
+    optionalAttrs
+    optional
+    optionalString
+    ;
+in
+{
+  options.services.oikb = {
+    enable = mkEnableOption "oikb Open WebUI Knowledge Base sync service";
+
+    package = mkPackageOption pkgs "oikb" {
+      extraDescription = ''
+        Can be overridden to add optional dependencies, e.g.
+        `pkgs.oikb.overridePythonAttrs (old: { dependencies = old.dependencies ++ old.optional-dependencies.s3; })`.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      description = "Port opened by the daemon";
+      default = 8080;
+    };
+
+    openFirewall = mkEnableOption "Open the the daemon port in the firewall";
+
+    configPath = mkOption {
+      type = types.str;
+      description = "Path of the config file to be used by the daemon. Generate a config with `oikb init`";
+      default = "/etc/oikb/config.yaml";
+    };
+
+    openWebUiUrl = mkOption {
+      type = types.str;
+      description = "Base URL of the Open WebUI instance";
+      example = "http://localhost:3000";
+    };
+
+    environment = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      description = ''
+        Additional environment variables, such as:
+          - SHAREPOINT_TENANT_ID
+          - SHAREPOINT_CLIENT_ID
+          - SHAREPOINT_CERTIFICATE_PATH
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Path to an EnvironmentFile providing OPEN_WEBUI_API_KEY
+        and optionally:
+        - SHAREPOINT_CLIENT_SECRET
+        - SHAREPOINT_CERTIFICATE_PASSWORD
+      '';
+    };
+
+    apiKeyFile = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = "Path to a file containing the API key that needs to be passed in web requests header `Authorization: Bearer your-secret-key`";
+    };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = "Extra CLI arguments passed to `oikb daemon`";
+    };
+
+    daemonConfig = mkOption {
+      type = types.str;
+      description = "The daemon's yaml config file contents. Generate one with `oikb init`.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = lib.hasPrefix "/etc/" cfg.configPath;
+        message = "services.oikb.configPath must be under /etc.";
+      }
+      {
+        assertion = config.services.open-webui.enable;
+        message = "services.oikb requires services.open-webui to be enabled.";
+      }
+    ];
+
+    environment = {
+      etc.${lib.removePrefix "/etc/" cfg.configPath} = {
+        mode = "0444";
+        text = daemonConfig;
+      };
+      systemPackages =
+        let
+          oikbWrapper = pkgs.symlinkJoin {
+            name = "oikb";
+            paths = [
+              (pkgs.writeShellScriptBin "oikb" ''
+                exec systemd-run \
+                  --user \
+                  --quiet \
+                  --pty \
+                  --wait \
+                  --collect \
+                  --pipe \
+                  --property=StateDirectory="oikb" \
+                  --property=StateDirectoryMode="0750" \
+                  --property=ConfigurationDirectory="oikb" \
+                  --property=ConfigurationDirectoryMode="0750" \
+                  --setenv=OPEN_WEBUI_URL="${cfg.openWebUiUrl}" \
+                  --setenv=HOME="%S/oikb" \
+                  ${
+                    builtins.concatStringsSep " " (
+                      map (name: "--property=Environment=${name}=${cfg.environment.${name}}") (
+                        builtins.attrNames cfg.environment
+                      )
+                    )
+                  } \
+                  ${optionalString (
+                    cfg.environmentFile != null
+                  ) "--property=EnvironmentFile=${cfg.environmentFile} \\"}
+                  -- \
+                  ${getExe cfg.package} "$@"
+              '')
+            ];
+          };
+        in
+        [
+          oikbWrapper
+        ];
+    };
+
+    systemd.services.oikb = {
+      description = "oikb Open WebUI Knowledge Base sync (daemon mode)";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      environment = {
+        OPEN_WEBUI_URL = cfg.openWebUiUrl;
+        HOME = "%S/oikb";
+      };
+
+      serviceConfig = {
+        ExecStart = "${getExe cfg.package} daemon --port ${toString cfg.port} --config ${cfg.configPath} ${lib.concatStringsSep " " cfg.extraArgs}";
+        Restart = "on-failure";
+        RestartSec = 5;
+        DynamicUser = true;
+        StateDirectory = "oikb";
+        StateDirectoryMode = "0750";
+        ConfigurationDirectory = "oikb";
+        ConfigurationDirectoryMode = "0750";
+      }
+      // (optionalAttrs (cfg.environmentFile != null || cfg.apiKeyFile != null) {
+        EnvironmentFile =
+          (optional (cfg.environmentFile != null) cfg.environmentFile)
+          ++ (optional (cfg.apiKeyFile != null) cfg.apiKeyFile);
+      });
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [
+        cfg.port
+      ];
+      allowedUDPPorts = [
+        cfg.port
+      ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b884ac60b3b6..3116dfde0a7c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1392,6 +1392,7 @@ in
     _module.args.package = pkgs.odoo19;
   };
   oh-my-zsh = runTest ./oh-my-zsh.nix;
+  oikb = runTest ./oikb.nix;
   oku = runTest ./oku.nix;
   olivetin = runTest ./olivetin.nix;
   ollama = runTest ./ollama.nix;
diff --git a/nixos/tests/oikb.nix b/nixos/tests/oikb.nix
new file mode 100644
index 000000000000..0770fe4e43bc
--- /dev/null
+++ b/nixos/tests/oikb.nix
@@ -0,0 +1,47 @@
+{ lib, pkgs, ... }:
+
+let
+  # Exercise the documented override path: add the optional S3 dependencies.
+  oikb = pkgs.oikb.overridePythonAttrs (old: {
+    dependencies = old.dependencies ++ old.optional-dependencies.s3;
+  });
+in
+{
+  name = "oikb";
+  meta.maintainers = [ lib.maintainers.gaelj ];
+
+  nodes.machine = {
+    # The oikb module requires Open WebUI. Enabling the option satisfies that
+    # assertion; disabling the unit avoids running the heavy service in the test.
+    services.open-webui.enable = true;
+    systemd.services.open-webui.enable = false;
+
+    services.oikb = {
+      enable = true;
+      package = oikb;
+      openWebUiUrl = "http://127.0.0.1:3000";
+      configPath = "/etc/oikb/daemon.yaml";
+      daemonConfig = ''
+        sources:
+          - source: /srv/oikb
+            kb-id: test-kb
+            interval: 1h
+      '';
+    };
+
+    systemd.tmpfiles.rules = [ "d /srv/oikb 0755 root root -" ];
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("oikb.service")
+    machine.wait_for_open_port(8080)
+
+    machine.succeed("curl -fsS http://localhost:8080/health/ready | grep -q ready")
+
+    exec_start = machine.succeed("systemctl show -p ExecStart --value oikb.service")
+    assert "${oikb}/bin/oikb" in exec_start, exec_start
+    assert "/etc/oikb/daemon.yaml" in exec_start, exec_start
+  '';
+}
diff --git a/pkgs/by-name/oi/oikb/package.nix b/pkgs/by-name/oi/oikb/package.nix
new file mode 100644
index 000000000000..98891a2aaef2
--- /dev/null
+++ b/pkgs/by-name/oi/oikb/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "oikb";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "open-webui";
+    repo = "oikb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zh8BtAurJH8lKhlPywqlMI6dw12iuYJ0uU81ARXDArQ=";
+  };
+
+  build-system = with python3Packages; [
+    uv-build
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"uv_build>=0.8.0,<0.9"' '"uv_build"'
+  '';
+
+  dependencies = with python3Packages; [
+    click
+    croniter
+    httpx
+    prometheus-client
+    pyyaml
+    rich
+    watchdog
+    fastapi
+    uvicorn
+    # uvicorn[standard] extras from the Dockerfile
+    httptools
+    uvloop
+    watchfiles
+    websockets
+    python-dotenv
+  ];
+
+  # Matches [project.optional-dependencies] in pyproject.toml.
+  # Not installed by default: pull in what you need via
+  # oikb.optional-dependencies.<name> when overriding, e.g.:
+  #   oikb.overridePythonAttrs (old: {
+  #     dependencies = old.dependencies ++ oikb.optional-dependencies.s3;
+  #   })
+  optional-dependencies = with python3Packages; {
+    s3 = [ boto3 ];
+    r2 = [ boto3 ];
+    gcs = [ google-cloud-storage ];
+    azure = [ azure-storage-blob ];
+    dropbox = [ dropbox ];
+    gdrive = [
+      google-api-python-client
+      google-auth
+    ];
+    gmail = [
+      google-api-python-client
+      google-auth
+    ];
+    gsites = [
+      google-api-python-client
+      google-auth
+    ];
+    web = [ beautifulsoup4 ];
+    oracle = [ oci ];
+    sharepoint-cert = [
+      cryptography
+      pyjwt
+    ];
+  };
+
+  # The upstream test suite hits network / external services (Confluence,
+  # Slack, S3, ...) via respx-mocked httpx clients
+  doCheck = false;
+
+  pythonImportsCheck = [ "oikb" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Sync anything to Open WebUI Knowledge Bases";
+    homepage = "https://github.com/open-webui/oikb";
+    changelog = "https://github.com/open-webui/oikb/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    mainProgram = "oikb";
+    maintainers = with lib.maintainers; [ gaelj ];
+  };
+})
