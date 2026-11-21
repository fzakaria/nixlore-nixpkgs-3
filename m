From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nixos/movim: keep the data setup service after exit
Date: Sat, 21 Nov 2026 05:45:50 +0000
Message-ID: <591174.patch.b1a36a633adc@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/b1a36a633adc8bc9cc42c52bb7f39e79a3d67fa3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054550.bxYIf6CT53UxWWF7iGW1DKLOH7fQoQt3uGHYxdrdAyA@z>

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
