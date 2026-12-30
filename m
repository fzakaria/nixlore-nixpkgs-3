From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/movim: remove PUBLIC_URL (no longer used)
Date: Wed, 30 Dec 2026 04:32:44 +0000
Message-ID: <609274.patch.b89d96457c2f@nixpkgs.nixlore.dev>
In-Reply-To: <609274@nixpkgs.nixlore.dev>
References: <609274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609274/commits/b89d96457c2fec792b03bea7542662331f7e0d17
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/movim.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index f7dc06377c05..261789ad0a6b 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -923,7 +923,6 @@ in
         ++ lib.optional cfg.database.createLocally dbUnit
         ++ lib.optional (webServerService != null) webServerService;
         environment = {
-          PUBLIC_URL = "//${cfg.domain}";
           WS_PORT = toString cfg.port;
         };
 
