From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/44] Do not enable stm without enabling haskeline
Date: Sat, 17 Mar 2018 15:41:55 +0000
Message-ID: <37254.patch.3992ea9ae5eb@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/3992ea9ae5eb69e2eeb3a8ed9df1e4aeab1ae4bf
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we'll end up with inconsistent dependencies.

- haskeline -> stm (1), as shipped with GHC.
- ... -> stm (2), as built with nix.

(1) /= (2) => cabal complains.
---
 pkgs/development/haskell-modules/configuration-ghc-head.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-head.nix b/pkgs/development/haskell-modules/configuration-ghc-head.nix
index 99003102ec58..1fa4b6b2344f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-head.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-head.nix
@@ -24,6 +24,8 @@ self: super: {
   ghc-prim = null;
   ghci = null;
   haskeline = null;
+  stm = null;
+
   hoopl = null;
   hpc = null;
   integer-gmp = null;
@@ -92,5 +94,6 @@ self: super: {
   test-framework = doJailbreak super.test-framework;
   atomic-primops = doJailbreak (appendPatch super.atomic-primops ./patches/atomic-primops-Cabal-1.25.patch);
   hashable = doJailbreak super.hashable;
-  stm = doJailbreak super.stm;
+#  haskeline = doJailbreak super.haskeline;
+#  stm = doJailbreak super.stm;
 }
