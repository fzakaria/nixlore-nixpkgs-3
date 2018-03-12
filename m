From: "Ken Micklas" <ken.micklas@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] callCabal2nix: Use host platform rather than build platform for evaluation of Cabal files
Date: Mon, 12 Mar 2018 01:56:12 +0000
Message-ID: <36841.patch.f34e136a049f@nixpkgs.nixlore.dev>
In-Reply-To: <36841@nixpkgs.nixlore.dev>
References: <36841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36841/commits/f34e136a049f15f6610fe4238f44ae013686e4c0
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 33d56fa8e1ca..9912d1bcde28 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -120,7 +120,7 @@ let
       installPhase = ''
         export HOME="$TMP"
         mkdir -p "$out"
-        cabal2nix --compiler=${ghc.haskellCompilerName} --system=${stdenv.system} ${sha256Arg} "${src}" ${extraCabal2nixOptions} > "$out/default.nix"
+        cabal2nix --compiler=${ghc.haskellCompilerName} --system=${hostPlatform.system} ${sha256Arg} "${src}" ${extraCabal2nixOptions} > "$out/default.nix"
       '';
   };
 
