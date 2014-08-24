From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mark json-assertions as broken for now
Date: Sun, 24 Aug 2014 10:56:51 +0000
Message-ID: <3755.patch.3970868ebe1e@nixpkgs.nixlore.dev>
In-Reply-To: <3755@nixpkgs.nixlore.dev>
References: <3755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3755/commits/3970868ebe1ef4fe4da8da2b87798b6c20179db9
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs lens-aeson package and upper bounds bump
---
 pkgs/development/libraries/haskell/json-assertions/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/haskell/json-assertions/default.nix b/pkgs/development/libraries/haskell/json-assertions/default.nix
index fce4d5d79227..4ee1f4b57799 100644
--- a/pkgs/development/libraries/haskell/json-assertions/default.nix
+++ b/pkgs/development/libraries/haskell/json-assertions/default.nix
@@ -10,6 +10,8 @@ cabal.mkDerivation (self: {
   meta = {
     homepage = "http://github.com/ocharles/json-assertions.git";
     description = "Test that your (Aeson) JSON encoding matches your expectations";
+    broken = true;
+    hydraPlatforms = self.stdenv.lib.platforms.none;
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
     maintainers = with self.stdenv.lib.maintainers; [ ocharles ];
