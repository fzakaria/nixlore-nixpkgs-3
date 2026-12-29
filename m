From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librespeed: fix secrets option
Date: Tue, 29 Dec 2026 17:11:11 +0000
Message-ID: <609019.patch.4084c0494c58@nixpkgs.nixlore.dev>
In-Reply-To: <609019@nixpkgs.nixlore.dev>
References: <609019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609019/commits/4084c0494c58d408e43d0db8dc77342cc076f0c7
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../modules/services/web-apps/librespeed.nix  | 64 +++++++++++--------
 1 file changed, 36 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
index 57274d278509..ad4527eede37 100644
--- a/nixos/modules/services/web-apps/librespeed.nix
+++ b/nixos/modules/services/web-apps/librespeed.nix
@@ -11,7 +11,10 @@ let
 
   settingsFormat = pkgs.formats.toml { };
 
-  configFile = settingsFormat.generate "librespeed-rust-config.toml" cfg.settings;
+  # Keys provided by `secrets` are appended at runtime and TOML forbids duplicate keys.
+  configFile = settingsFormat.generate "librespeed-rust-config.toml" (
+    removeAttrs cfg.settings (lib.attrNames cfg.secrets)
+  );
 
   librespeedAssets =
     pkgs.runCommand "librespeed-assets"
@@ -347,31 +350,32 @@ in
       librespeed-secrets = lib.mkIf (cfg.secrets != { }) {
         description = "LibreSpeed secret helper";
 
-        ExecStart = lib.getExe (
-          pkgs.writeShellApplication {
-            name = "librespeed-secrets";
-            runtimeInputs = [ pkgs.coreutils ];
-            text = ''
-              cp ${configFile} ''${RUNTIME_DIRECTORY%%:*}/config.toml
-            ''
-            + lib.pipe cfg.secrets [
-              (lib.mapAttrs (
-                name: file: ''
-                  cat >>''${RUNTIME_DIRECTORY%%:*}/config.toml <<EOF
-                  ${name}="$(<${lib.escapeShellArg file})"
-                  EOF
-                ''
-              ))
-              (lib.concatLines lib.attrValues)
-            ];
-          }
-        );
-
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = true;
-          RuntimeDirectory = "librespeed";
-          UMask = "u=rw";
+          RuntimeDirectory = "librespeed-secrets";
+          UMask = "0077";
+
+          ExecStart = lib.getExe (
+            pkgs.writeShellApplication {
+              name = "librespeed-secrets";
+              runtimeInputs = [ pkgs.coreutils ];
+              text = ''
+                cp ${configFile} "$RUNTIME_DIRECTORY/config.toml"
+              ''
+              + lib.pipe cfg.secrets [
+                (lib.mapAttrs (
+                  name: file: ''
+                    cat >>"$RUNTIME_DIRECTORY/config.toml" <<EOF
+                    ${name}="$(<${lib.escapeShellArg file})"
+                    EOF
+                  ''
+                ))
+                lib.attrValues
+                lib.concatLines
+              ];
+            }
+          );
         };
       };
 
@@ -401,14 +405,18 @@ in
 
           DynamicUser = true;
 
-          LoadCredential = lib.mkIf (cfg.tlsCertificate != null && cfg.tlsKey != null) [
-            "cert.pem:${cfg.tlsCertificate}"
-            "key.pem:${cfg.tlsKey}"
-          ];
+          LoadCredential =
+            lib.optionals (cfg.tlsCertificate != null && cfg.tlsKey != null) [
+              "cert.pem:${cfg.tlsCertificate}"
+              "key.pem:${cfg.tlsKey}"
+            ]
+            ++ lib.optionals (cfg.secrets != { }) [
+              "config.toml:/run/librespeed-secrets/config.toml"
+            ];
 
           ExecStartPre = lib.mkIf cfg.downloadIPDB "${lib.getExe cfg.package} --update-ipdb";
           ExecStart = "${lib.getExe cfg.package} -c ${
-            if (cfg.secrets == { }) then configFile else "\${RUNTIME_DIRECTORY%%:*}/config.toml"
+            if (cfg.secrets == { }) then configFile else "%d/config.toml"
           }";
           WorkingDirectory = "/var/cache/librespeed";
           RuntimeDirectory = "librespeed";
