From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] nixos/movim: keep the data setup service after exit
Date: Sat, 21 Nov 2026 05:45:50 +0000
Message-ID: <591174.patch.b46c4cf664e0@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/b46c4cf664e05deaaa4cd7f1d9880c231f942e3b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054550.7po1NMzg2dU336TMJiX0EBClBh61UB6thcQsW7f-pyc@z>

---
 nixos/modules/services/web-apps/movim.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 1506c3dc734e..4df57d48e506 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -892,6 +892,7 @@ in
             cfg.logDir
             cfg.runtimeDir
           ];
+          RemainAfterExit = true;
         }
         // lib.optionalAttrs (cfg.secretFile != null) {
           LoadCredential = "env-secrets:${cfg.secretFile}";
