From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] haskell: Add `dwarf` package set. Fixes #51987
Date: Sat, 15 Dec 2018 18:27:57 +0000
Message-ID: <52255.patch.c93080b9ec3f@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255/commits/c93080b9ec3f6d58768fdfb2c82ea7ea67df5500
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 3abaae476f52..ae70c449295a 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -224,5 +224,24 @@ in {
       };
     });
 
+    # The dwarf attribute set contains package sets for all the GHC compilers
+    # with all packages compiled with `-g` debugging info.
+    dwarf = pkgs.lib.genAttrs normalGhcCompilers (name: packages."${name}".override {
+      ghc = bh.compiler.dwarf."${name}";
+      buildHaskellPackages = bh.packages.dwarf."${name}";
+      overrides = self : super : {
+        # Override the mkDerivation function so that the GHC flags that
+        # are needed for debugging symbols are passed to all Cabal invocations.
+        mkDerivation = old: super.mkDerivation (old // {
+          configureFlags = (old.configureFlags or []) ++ [
+            "--enable-debug-info=3"
+            "--disable-library-stripping"
+            "--disable-executable-stripping"
+          ];
+          # Disable nixpkgs' own stripping.
+          dontStrip = true;
+        });
+      };
+    });
   };
 }
