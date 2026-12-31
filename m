From: "Tim Zechmeister" <tim.zechmeister03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pangolin: fix ACME cert sync permissions
Date: Thu, 31 Dec 2026 00:03:34 +0000
Message-ID: <609625.patch.f3ad08205032@nixpkgs.nixlore.dev>
In-Reply-To: <609625@nixpkgs.nixlore.dev>
References: <609625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609625/commits/f3ad08205032aad12c8197bab205e7e7fe1667b0
X-GitHub-Login: zimtechmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pangolin enables flags.enable_acme_cert_sync by default and polls
config/letsencrypt/acme.json every 5 seconds. In the NixOS module,
pangolin.service runs as user 'pangolin' while traefik.service runs as
user 'traefik' with 0700 directory permissions on config/letsencrypt and
enforces 0600 permissions on acme.json (including rejecting POSIX ACLs,
whose mask sets the group mode bits).

Add an unprivileged pangolin-acme-sync.path and oneshot service running
as traefik:fossorial that atomically mirrors acme.json into
/run/pangolin-acme-sync/acme.json (0640 traefik:fossorial, initialized
to '{}' until Traefik populates it) and point Pangolin's default
acme.acme_json_path there. The sync units are only enabled when
flags.enable_acme_cert_sync is active and acme_json_path uses the
default synced path without acme_http_endpoint.

Assisted-by: Antigravity (Gemini 4 Neon)
---
 .../modules/services/networking/pangolin.nix  | 72 +++++++++++++++++++
 nixos/tests/pangolin.nix                      | 13 +++-
 2 files changed, 83 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index c0f905c19342..f3dd0946aba5 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -11,6 +11,12 @@ let
   format = pkgs.formats.yaml { };
   finalSettings = lib.attrsets.recursiveUpdate options.services.pangolin.settings.default cfg.settings;
   cfgFile = format.generate "config.yml" finalSettings;
+  acmeSyncDir = "/run/pangolin-acme-sync";
+  acmeSyncPath = "${acmeSyncDir}/acme.json";
+  enableAcmeCertSync =
+    (finalSettings.flags.enable_acme_cert_sync or true)
+    && (finalSettings.acme.acme_http_endpoint or null) == null
+    && (finalSettings.acme.acme_json_path or null) == acmeSyncPath;
   # override the type to allow for optionality
   nullOrOpt = t: lib.types.nullOr t // { _optional = true; };
 
@@ -44,6 +50,7 @@ in
         inherit (format) type;
         default = {
           app.dashboard_url = "https://${cfg.dashboardDomain}";
+          acme.acme_json_path = acmeSyncPath;
           domains.domain1 = {
             base_domain = cfg.baseDomain;
             prefer_wildcard_cert = false;
@@ -66,6 +73,7 @@ in
         defaultText = lib.literalExpression ''
           {
             app.dashboard_url = "https://''${config.services.pangolin.dashboardDomain}";
+            acme.acme_json_path = "/run/pangolin-acme-sync/acme.json";
             domains.domain1 = {
               base_domain = cfg.baseDomain;
               prefer_wildcard_cert = false;
@@ -260,6 +268,28 @@ in
           group = "fossorial";
           mode = "0700";
         };
+      }
+      // lib.optionalAttrs enableAcmeCertSync {
+        "${acmeSyncDir}".d = {
+          user = "traefik";
+          group = "fossorial";
+          mode = "0750";
+        };
+        "${acmeSyncPath}".f = {
+          user = "traefik";
+          group = "fossorial";
+          mode = "0640";
+          argument = "{}";
+        };
+      };
+      paths = lib.mkIf enableAcmeCertSync {
+        pangolin-acme-sync = {
+          description = "Watch Traefik ACME storage for Pangolin certificate sync";
+          wantedBy = [ "multi-user.target" ];
+          pathConfig = {
+            PathChanged = "${cfg.dataDir}/config/letsencrypt/acme.json";
+          };
+        };
       };
       services = {
         pangolin = {
@@ -453,6 +483,48 @@ in
           requires = [ "gerbil.service" ];
           partOf = [ "gerbil.service" ];
         };
+      }
+      // lib.optionalAttrs enableAcmeCertSync {
+        pangolin-acme-sync = {
+          description = "Sync Traefik ACME certificates for Pangolin";
+          wantedBy = [ "pangolin.service" ];
+          before = [ "pangolin.service" ];
+          after = [ "systemd-tmpfiles-setup.service" ];
+          startLimitIntervalSec = 0;
+          serviceConfig = {
+            Type = "oneshot";
+            User = "traefik";
+            Group = "fossorial";
+            UMask = "0027";
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            PrivateTmp = true;
+            PrivateDevices = true;
+            PrivateNetwork = true;
+            NoNewPrivileges = true;
+            CapabilityBoundingSet = "";
+            ReadOnlyPaths = [ "-${cfg.dataDir}/config/letsencrypt" ];
+            ReadWritePaths = [ acmeSyncDir ];
+            ExecStart = lib.getExe (
+              pkgs.writeShellApplication {
+                name = "pangolin-acme-sync";
+                runtimeInputs = [ pkgs.coreutils ];
+                text = ''
+                  src=${lib.escapeShellArg "${cfg.dataDir}/config/letsencrypt/acme.json"}
+                  dst=${lib.escapeShellArg acmeSyncPath}
+                  tmp=${lib.escapeShellArg "${acmeSyncDir}/.acme.json.tmp"}
+                  if [ -s "$src" ]; then
+                    install -m 0640 "$src" "$tmp"
+                  else
+                    printf '{}' > "$tmp"
+                    chmod 0640 "$tmp"
+                  fi
+                  mv -f "$tmp" "$dst"
+                '';
+              }
+            );
+          };
+        };
       };
     };
 
diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
index 43f9c844672f..700613496dc0 100644
--- a/nixos/tests/pangolin.nix
+++ b/nixos/tests/pangolin.nix
@@ -132,8 +132,17 @@ in
       VPS.wait_for_open_port(80)
       VPS.wait_for_open_port(443)
 
-    with subtest("check traefik certs}"):
+    with subtest("check traefik certs"):
       download_ca_certs(VPS, "acme.test")
-
+      VPS.wait_until_succeeds("curl --cacert /tmp/ca.crt -fsS https://pangolin.nixos.eu >/dev/null")
+
+    with subtest("check ACME cert sync"):
+      VPS.wait_until_succeeds(
+        "su -s /bin/sh pangolin -c 'grep -q pangolin.nixos.eu /run/pangolin-acme-sync/acme.json'"
+      )
+      logs = VPS.succeed("journalctl -u pangolin.service --no-pager")
+      assert "acmeCertSync: cannot stat path" not in logs, f"Unexpected acmeCertSync stat error in logs:\n{logs}"
+      assert "acmeCertSync: could not read" not in logs, f"Unexpected acmeCertSync read error in logs:\n{logs}"
+      assert "acmeCertSync: could not parse" not in logs, f"Unexpected acmeCertSync parse error in logs:\n{logs}"
   '';
 }
