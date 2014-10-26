From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/71] patch logic
Date: Sun, 26 Oct 2014 20:11:04 +0000
Message-ID: <4677.patch.4a5e725a0010@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/4a5e725a00103dc326c8913ae638b81f1e72ba92
X-GitHub-Login: cstrahan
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
