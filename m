From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] nixos/movim: make new .env atomic
Date: Sat, 21 Nov 2026 05:45:48 +0000
Message-ID: <591174.patch.daf20226d909@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/daf20226d909d5522730bff4b40e5348f811f18b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054548.Torfti3IXXEm9dgLw0zRaEedpKMp5xPbkXJAkLzFAZw@z>

rather than rm then write, write then mv
---
 nixos/modules/services/web-apps/movim.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index b5c6a6d465b4..f1f69a503cf5 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -895,13 +895,13 @@ in
         script = # sh
         ''
           # Env vars
-          rm -f ${cfg.dataDir}/.env
-          cp --no-preserve=all ${configFile} ${cfg.dataDir}/.env
-          echo -e '\n' >> ${cfg.dataDir}/.env
+          cp --no-preserve=all ${configFile} ${cfg.dataDir}/.env.tmp
+          echo -e '\n' >> ${cfg.dataDir}/.env.tmp
           if [[ -f "$CREDENTIALS_DIRECTORY/env-secrets"  ]]; then
-            cat "$CREDENTIALS_DIRECTORY/env-secrets" >> ${cfg.dataDir}/.env
-            echo -e '\n' >> ${cfg.dataDir}/.env
+            cat "$CREDENTIALS_DIRECTORY/env-secrets" >> ${cfg.dataDir}/.env.tmp
+            echo -e '\n' >> ${cfg.dataDir}/.env.tmp
           fi
+          mv ${cfg.dataDir}/.env.tmp ${cfg.dataDir}/.env
 
           # Caches, logs
           mkdir -p ${cfg.dataDir}/public/{cache,images} ${cfg.logDir} ${cfg.runtimeDir}/cache
