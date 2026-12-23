From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.http-api-data: drop obsolete jailbreak
Date: Wed, 23 Dec 2026 20:35:41 +0000
Message-ID: <606627.patch.e7e7ce58de65@nixpkgs.nixlore.dev>
In-Reply-To: <606627@nixpkgs.nixlore.dev>
References: <606627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606627/commits/e7e7ce58de65c22c1f0620fb8253850b396804bd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 72f6b41bf206..c1429f97fbf4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1641,10 +1641,6 @@ with haskellLib;
     })
   ] super.finite-typelits;
 
-  # 2026-05-17: allow QuickCheck 2.16
-  # https://github.com/fizruk/http-api-data/issues/157
-  http-api-data = doJailbreak super.http-api-data;
-
   # 2026-05-17: allow QuickCheck 2.16
   # https://github.com/Gabriella439/Haskell-Nix-Derivation-Library/issues/30
   nix-derivation = doJailbreak super.nix-derivation;
