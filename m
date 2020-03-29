From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/61] nixos/nginx: fix eval
Date: Sun, 29 Mar 2020 08:08:59 +0000
Message-ID: <83657.patch.c3a42c465c2e@nixpkgs.nixlore.dev>
In-Reply-To: <83657@nixpkgs.nixlore.dev>
References: <83657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83657/commits/c3a42c465c2e816a7c0ebf6c7155745393001bb8
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a typo introduced in https://github.com/NixOS/nixpkgs/pull/83611
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index fd230a76499b..8d49dc66eb1a 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -176,7 +176,7 @@ let
 
     ${optionalString (cfg.httpConfig != "") ''
     http {
-      ${common.httpConfig}
+      ${commonHttpConfig}
       ${cfg.httpConfig}
     }''}
 
