From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cereal: fix build on ghcjs
Date: Thu, 13 Oct 2016 22:34:01 +0000
Message-ID: <19534.patch.79f6e39b932e@nixpkgs.nixlore.dev>
In-Reply-To: <19534@nixpkgs.nixlore.dev>
References: <19534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19534/commits/79f6e39b932e3bece1e50079e6ba3f545b8a8b08
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghcjs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index 5c7e42a59a7a..c97296cd5bad 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -129,4 +129,5 @@ self: super:
   # triggers an internal pattern match failure in haddock
   # https://github.com/haskell/haddock/issues/553
   wai = dontHaddock super.wai;
+  cereal = addBuildDepend super.cereal [ self.fail ];
 }
