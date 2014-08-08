From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] patch logic
Date: Fri, 08 Aug 2014 03:26:02 +0000
Message-ID: <3491.patch.7e781c61bc40@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/7e781c61bc409677e3fe1931579a272338296aca
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index 59b477b505e7..733beaa534fe 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -26,7 +26,7 @@ self = rec {
       builtGems = self // (lib.mapAttrs (gem: deriv:
         if patches ? "${gem}"
           then lib.overrideDerivation deriv (oldAttrs:
-              if oldAttrs ? dontPatch && oldAttrs.dontPatch == 1 then {}
+              if oldAttrs ? dontPatch && !(oldAttrs.dontPatch == false || oldAttrs.dontPatch == null) then {}
               else patches."${gem}")
         else deriv) preBuilt);
     in builtGems;
