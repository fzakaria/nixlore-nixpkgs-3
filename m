From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nixos/movim: remove PUBLIC_URL (no longer used)
Date: Sat, 21 Nov 2026 05:45:46 +0000
Message-ID: <591174.patch.737057243733@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/737057243733a3ac5a8c79332b6d0003751bf27b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054546.tRDRNdJiu51uUYy_KtUrf7Hb0rb8I9t9mwaGIotIxz0@z>

---
 nixos/modules/services/web-apps/movim.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 11d2bc3d1bba..f6137ea0bb00 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -924,7 +924,6 @@ in
         ++ lib.optional cfg.database.createLocally dbUnit
         ++ lib.optional (webServerService != null) webServerService;
         environment = {
-          PUBLIC_URL = "//${cfg.domain}";
           WS_PORT = toString cfg.port;
         };
 
