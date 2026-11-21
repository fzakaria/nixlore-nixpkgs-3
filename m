From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] nixos/movim: make sure the required fs directories are mounted
Date: Sat, 21 Nov 2026 05:45:49 +0000
Message-ID: <591174.patch.f04872a80007@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/f04872a80007a264e381f8ccf03882de61bee223
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054549.QoIIEJ6K8E81uOIo-TerPLGEWRwwi1fMF6Ehh8uQryo@z>

---
 nixos/modules/services/web-apps/movim.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index f1f69a503cf5..1506c3dc734e 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -880,13 +880,18 @@ in
         before = [ "${phpExecutionUnit}.service" ];
         wants = [ "local-fs.target" ];
         requires = lib.optional cfg.database.createLocally dbUnit;
-        after = lib.optional cfg.database.createLocally dbUnit;
+        after = [ "local-fs.target" ] ++ lib.optional cfg.database.createLocally dbUnit;
 
         serviceConfig = {
           Type = "oneshot";
           User = cfg.user;
           Group = cfg.group;
           UMask = "077";
+          RequiresMountsFor = [
+            cfg.dataDir
+            cfg.logDir
+            cfg.runtimeDir
+          ];
         }
         // lib.optionalAttrs (cfg.secretFile != null) {
           LoadCredential = "env-secrets:${cfg.secretFile}";
