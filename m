From: "Erin of Yukis" <erin-dev@yukis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/goatcounter: Always run with `-automigrate` flag
Date: Wed, 30 Dec 2026 00:51:46 +0000
Message-ID: <609226.patch.df80e2c5b2c4@nixpkgs.nixlore.dev>
In-Reply-To: <609226@nixpkgs.nixlore.dev>
References: <609226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609226/commits/df80e2c5b2c4ee8c6995cb73686940e963ced939
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mentioned by upstream to ensure migrations are always performed
automatically on upgrade:
https://github.com/arp242/goatcounter#updating

(cherry picked from commit 73cdb80c8c0df19860ec8e381e55fedb510ecc25)
---
 nixos/modules/services/web-apps/goatcounter.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
index 318915fb88ff..1f024f239d5a 100644
--- a/nixos/modules/services/web-apps/goatcounter.nix
+++ b/nixos/modules/services/web-apps/goatcounter.nix
@@ -59,6 +59,7 @@ in
           [
             (lib.getExe cfg.package)
             "serve"
+            "-automigrate"
             "-listen"
             "${cfg.address}:${toString cfg.port}"
           ]
