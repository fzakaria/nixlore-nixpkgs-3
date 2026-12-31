From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/zitadel: add the login application
Date: Thu, 31 Dec 2026 20:53:47 +0000
Message-ID: <609953.patch.6a9cbc418640@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/6a9cbc418640d652d3cf43408ac67b4319421b50
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205347.hW-NEYgBOVey7EarBYXyuELRuKrYZvRqH40arwYJABs@z>

Assisted-by: Claude Code (Claude Fable 5.2)
---
 nixos/modules/services/web-apps/zitadel.nix | 155 +++++++++++++++++++-
 1 file changed, 150 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
index 178f27346766..b68b215ef6bf 100644
--- a/nixos/modules/services/web-apps/zitadel.nix
+++ b/nixos/modules/services/web-apps/zitadel.nix
@@ -182,6 +182,83 @@ in
           keep sensitive secrets out of the Nix store.
         '';
       };
+
+      login = {
+        enable = mkEnableOption ''
+          the ZITADEL login application (Login V2).
+
+          It serves the login pages under `/ui/v2/login` and has to be
+          reachable there on the same host name as ZITADEL itself, so the
+          reverse proxy in front of ZITADEL must send that path to
+          [](#opt-services.zitadel.login.port).
+
+          On a new instance the module creates the service user that the
+          login application needs and enables Login V2. An existing instance
+          keeps its login: create a service user with the role
+          `IAM_LOGIN_CLIENT` and a personal access token for it, put the token
+          into [](#opt-services.zitadel.login.tokenFile), and switch the
+          instance to Login V2 in its feature settings
+        '';
+
+        package = mkPackageOption pkgs "zitadel-login" { };
+
+        listenAddress = mkOption {
+          type = types.str;
+          default = "127.0.0.1";
+          example = "0.0.0.0";
+          description = "The address the login application listens on.";
+        };
+
+        port = mkOption {
+          type = types.port;
+          default = 3000;
+          example = 3001;
+          description = "The port the login application listens on.";
+        };
+
+        apiUrl = mkOption {
+          type = types.str;
+          default = "${
+            if cfg.tlsMode == "enabled" then "https" else "http"
+          }://localhost:${toString cfg.settings.Port}";
+          defaultText = lib.literalExpression ''
+            "http://localhost:''${toString config.services.zitadel.settings.Port}"
+          '';
+          example = "http://127.0.0.1:8080";
+          description = ''
+            The URL under which the login application reaches the ZITADEL API.
+            The default is `https` if
+            [](#opt-services.zitadel.tlsMode) is `enabled`.
+          '';
+        };
+
+        tokenFile = mkOption {
+          type = types.path;
+          default = "/var/lib/zitadel/login-client.pat";
+          example = "/run/secrets/zitadel-login-client.pat";
+          description = ''
+            Path to a file with the personal access token of the service user
+            that the login application uses. The file must be readable by
+            [](#opt-services.zitadel.user).
+
+            A new instance writes this token to the default path during its
+            first start.
+          '';
+        };
+
+        environment = mkOption {
+          type = types.attrsOf types.str;
+          default = { };
+          example = {
+            EMAIL_VERIFICATION = "true";
+          };
+          description = ''
+            Additional environment variables for the login application. See
+            <https://github.com/zitadel/zitadel/tree/main/apps/login> for
+            what it reads.
+          '';
+        };
+      };
     };
 
   config = lib.mkIf cfg.enable {
@@ -201,10 +278,24 @@ in
     ];
 
     # Since 4.0.0, new instances use Login V2 by default, which is a separate
-    # application that is not packaged. Keep them on the Login V1 that is
-    # built into the zitadel binary. This only affects instances created after
-    # it is set.
-    services.zitadel.settings.DefaultInstance.Features.LoginV2.Required = lib.mkDefault false;
+    # application. Keep them on the Login V1 that is built into the zitadel
+    # binary unless that application is enabled here. This only affects
+    # instances created after it is set.
+    services.zitadel.settings.DefaultInstance.Features.LoginV2.Required =
+      lib.mkDefault cfg.login.enable;
+
+    # The service user of the login application and its token, which a new
+    # instance creates during its first start.
+    services.zitadel.steps.FirstInstance = lib.mkIf cfg.login.enable {
+      LoginClientPatPath = lib.mkDefault cfg.login.tokenFile;
+      Org.LoginClient = {
+        Machine = {
+          Username = lib.mkDefault "login-client";
+          Name = lib.mkDefault "Login Client";
+        };
+        Pat.ExpirationDate = lib.mkDefault "2099-01-01T00:00:00Z";
+      };
+    };
 
     # Since 4.0.0, ZITADEL sends anonymized usage data to zitadel.com by
     # default.
@@ -234,6 +325,60 @@ in
         User = cfg.user;
         Group = cfg.group;
         Restart = "on-failure";
+        # ZITADEL writes the token of the login application here.
+        StateDirectory = lib.mkIf cfg.login.enable "zitadel";
+        StateDirectoryMode = lib.mkIf cfg.login.enable "0750";
+      };
+    };
+
+    systemd.services.zitadel-login = lib.mkIf cfg.login.enable {
+      description = "ZITADEL login application";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "zitadel.service" ];
+      requires = [ "zitadel.service" ];
+
+      environment = {
+        HOSTNAME = cfg.login.listenAddress;
+        PORT = toString cfg.login.port;
+        ZITADEL_API_URL = cfg.login.apiUrl;
+      }
+      # ZITADEL finds the instance by the host name of the request, and with
+      # TLS terminated at a reverse proxy it wants to be told that the request
+      # arrived over HTTPS.
+      // lib.optionalAttrs (cfg.settings ? ExternalDomain) {
+        CUSTOM_REQUEST_HEADERS =
+          "Host:${cfg.settings.ExternalDomain}"
+          + lib.optionalString (cfg.tlsMode == "external") ",X-Forwarded-Proto:https";
+      }
+      // cfg.login.environment;
+
+      serviceConfig = {
+        Type = "simple";
+        # On a new instance ZITADEL writes the token only once its setup has
+        # run, which is after its unit counts as started.
+        ExecStartPre = pkgs.writeShellScript "zitadel-login-wait-for-token" ''
+          for _ in $(seq 180); do
+            [ -s ${lib.escapeShellArg cfg.login.tokenFile} ] && exit 0
+            sleep 1
+          done
+          echo "no token in ${cfg.login.tokenFile}" >&2
+          exit 1
+        '';
+        ExecStart = pkgs.writeShellScript "zitadel-login-start" ''
+          ZITADEL_SERVICE_USER_TOKEN="$(< ${lib.escapeShellArg cfg.login.tokenFile})"
+          export ZITADEL_SERVICE_USER_TOKEN
+          exec ${lib.getExe cfg.login.package}
+        '';
+        TimeoutStartSec = "4min";
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "on-failure";
+        RestartSec = "5s";
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectSystem = "strict";
       };
     };
 
@@ -244,5 +389,5 @@ in
     users.groups.zitadel = lib.mkIf (cfg.group == "zitadel") { };
   };
 
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ fraggerfox ];
 }
