From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] haskell-packages: Add comments with Bas
Date: Sat, 15 Dec 2018 18:27:56 +0000
Message-ID: <52255.patch.faf528d0744a@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255/commits/faf528d0744ac7871f95803ea5a3d417d141557f
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ee8f6eb2143c..3abaae476f52 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -213,7 +213,13 @@ in {
       ghc = bh.compiler.integer-simple."${name}";
       buildHaskellPackages = bh.packages.integer-simple."${name}";
       overrides = _self : _super : {
+        # Usually, integer-simple is a normal package that you can build.
+        # In this package set, it is a ghc-bundled library, so we
+        # set it to `null` (ghc-bundled libraries are always `null`
+        # in `haskellPackages` package sets).
         integer-simple = null;
+        # Get rid of `integer-gmp` as a safety measure to notice
+        # when anything hard-depends on it.
         integer-gmp = null;
       };
     });
