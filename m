From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix #52118
Date: Thu, 03 Jan 2019 16:38:03 +0000
Message-ID: <53326.patch.28293fb169ac@nixpkgs.nixlore.dev>
In-Reply-To: <53326@nixpkgs.nixlore.dev>
References: <53326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53326/commits/28293fb169ac78df15360c6d98da5022bda8f25a
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index ba35e093f6af..aa8d9da9faaf 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -26,7 +26,7 @@ let
             The elm-format expression is updated via a script in the https://github.com/avh4/elm-format repo:
             `pacakge/nix/build.sh`
             */
-            elm-format = doJailbreak (self.callPackage ./packages/elm-format.nix {});
+            elm-format = justStaticExecutables (doJailbreak (self.callPackage ./packages/elm-format.nix {}));
 
             inherit fetchElmDeps;
             elmVersion = elmPkgs.elm.version;
