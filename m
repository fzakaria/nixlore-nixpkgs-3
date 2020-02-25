From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/parsoid: fix package name
Date: Tue, 25 Feb 2020 13:41:01 +0000
Message-ID: <81022.patch.c83c4464890a@nixpkgs.nixlore.dev>
In-Reply-To: <81022@nixpkgs.nixlore.dev>
References: <81022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81022/commits/c83c4464890a61979e671334a41ba1ea5fc52fa4
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original package was removed in 2b8cde0ce25b4f35fce23c9ad388b3726d285d0b.

(cherry picked from commit 3b27f4d9455c0b7962f22f0be2d04126984aad31)
---
 nixos/modules/services/misc/parsoid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/parsoid.nix b/nixos/modules/services/misc/parsoid.nix
index 61626e78f8b3..9c2afa3207ae 100644
--- a/nixos/modules/services/misc/parsoid.nix
+++ b/nixos/modules/services/misc/parsoid.nix
@@ -6,7 +6,7 @@ let
 
   cfg = config.services.parsoid;
 
-  parsoid = pkgs.nodePackages."parsoid-git://github.com/abbradar/parsoid#stable";
+  parsoid = pkgs.nodePackages.parsoid;
 
   confTree = {
     worker_heartbeat_timeout = 300000;
