From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lib/makeOverridable: Remove unimplemented overrideDerivation for functions
Date: Sat, 31 Aug 2019 04:39:37 +0000
Message-ID: <67809.patch.23e72eff4197@nixpkgs.nixlore.dev>
In-Reply-To: <67809@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809/commits/23e72eff4197394e9dce69b20f55cff165e4409f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Apparently nobody ever needed this
- We already have enough ways to override things
- Using overrideDerivation is discouraged
---
 lib/customisation.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c4eeee9a0456..cbc0604c2b40 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -86,7 +86,6 @@ rec {
         # Transform ff into a functor while propagating its arguments
         lib.setFunctionArgs ff (lib.functionArgs ff) // {
           override = overrideArgs;
-          overrideDerivation = throw "overrideDerivation not yet supported for functors";
         }
       else ff;
 
