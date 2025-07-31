From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Update nixos/modules/services/security/fail2ban-dashboard.nix
Date: Thu, 31 Jul 2025 08:49:40 +0000
Message-ID: <429780.patch.94f79d239489@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/94f79d2394898bcffdf6a7de2d7ae101c33035b3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 .../services/security/fail2ban-dashboard.nix  | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
index 668be35f8e88..7cc65101b236 100644
--- a/nixos/modules/services/security/fail2ban-dashboard.nix
+++ b/nixos/modules/services/security/fail2ban-dashboard.nix
@@ -110,7 +110,26 @@ in
               socket = config.services.fail2ban.daemonSettings.Definition.socket;
             };
           in
-          "${lib.getExe cfg.package} ${args}";
+        ExecStartPre = let
+          authPasswordPlaceholder = "@AUTH_PASSWORD@";
+          configFile = settingsFormat.generate "fail2ban-dashboard-config.toml" (
+            if cfg.authPasswordFile != null then
+              cfg.settings // { auth-password = authPasswordPlaceholder; }
+            else
+              cfg.settings
+          );
+        in
+          [
+            "${lib.getExe' pkgs.coreutils "install"} -m 0600 '${configFile}' /run/fail2ban-dashboard/config.toml"
+          ]
+          ++ lib.optional (cfg.authPasswordFile != null) (
+            "${lib.getExe pkgs.replace-secret} '${authPasswordPlaceholder}' \${CREDENTIALS_DIRECTORY}/auth-password /run/fail2ban-dashboard/config.toml"
+          );
+        ExecStart = lib.getExe cfg.package;
+        
+        LoadCredential = lib.optional (
+          cfg.authPasswordFile != null
+        ) "auth-password:${cfg.authPasswordFile}";
 
         DynamicUser = true;
         User = "fail2ban-dashboard";
