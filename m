From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] nixos/sssd: use correct nss database for subids
Date: Thu, 24 Dec 2026 09:06:06 +0000
Message-ID: <606823.patch.d3311d86fa32@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/d3311d86fa3250f291e3b21e58a5f25993fcd66b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090606.QBjqS2W-8-2xBltLucZb1MM9FpkQ_dWxRaVD4mFcqmE@z>

Fixes a542077c1217524857d3a425d6d3e08fc50d30b9
---
 nixos/modules/services/misc/sssd.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 83b0ed9d151c..0b77d7580179 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -256,8 +256,7 @@ in
     })
 
     (lib.mkIf cfg.subIDsIntegration {
-      system.nssDatabases.subuid = [ "sss" ];
-      system.nssDatabases.subgid = [ "sss" ];
+      system.nssDatabases.subid = "sss";
     })
   ];
 
