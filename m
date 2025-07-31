From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! fail2ban-dashboard: Add service module
Date: Thu, 31 Jul 2025 08:49:35 +0000
Message-ID: <429780.patch.88d70c44e1b1@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/88d70c44e1b1b5501daaba04720ac5ac5f36f722
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084935.RPOD0MeuSUFKkBXySffQOSWx6a4oY3Qm_06B1fGubDA@z>

---
 nixos/modules/services/security/fail2ban-dashboard.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
index f1d6b457968c..9e2b3acbc1cd 100644
--- a/nixos/modules/services/security/fail2ban-dashboard.nix
+++ b/nixos/modules/services/security/fail2ban-dashboard.nix
@@ -131,9 +131,9 @@ in
           [
             "${lib.getExe' pkgs.coreutils "install"} -m 0600 '${configFile}' /run/fail2ban-dashboard/config.toml"
           ]
-          ++ lib.optional (cfg.authPasswordFile != null) (
-            "${lib.getExe pkgs.replace-secret} '${authPasswordPlaceholder}' \${CREDENTIALS_DIRECTORY}/auth-password /run/fail2ban-dashboard/config.toml"
-          );
+          ++
+            lib.optional (cfg.authPasswordFile != null)
+              "${lib.getExe pkgs.replace-secret} '${authPasswordPlaceholder}' \${CREDENTIALS_DIRECTORY}/auth-password /run/fail2ban-dashboard/config.toml";
 
         LoadCredential = lib.optional (
           cfg.authPasswordFile != null
