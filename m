From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.basic-sop: remove upstreamed patch
Date: Sat, 19 Dec 2026 18:12:35 +0000
Message-ID: <604748.patch.fc73177871aa@nixpkgs.nixlore.dev>
In-Reply-To: <604748@nixpkgs.nixlore.dev>
References: <604748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604748/commits/fc73177871aad368948494aba759c681b932f55f
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 874e70f59cbb..16db06446280 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2493,13 +2493,6 @@ with haskellLib;
         } super.hookup
       );
 
-  basic-sop = appendPatch (fetchpatch {
-    # https://github.com/well-typed/basic-sop/pull/13
-    name = "increase-upper-bounds.patch";
-    url = "https://github.com/well-typed/basic-sop/commit/f1873487dd3e3955a82d6d9f37a6b164be36851f.patch";
-    sha256 = "sha256-uBH+LmiSO91diVe4uX75/DdWT2wuyqEL+XUlSHnJk5k=";
-  }) super.basic-sop;
-
   # Unmaintained
   records-sop = doJailbreak super.records-sop;
   failure = appendPatch (fetchpatch {
