From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc: fix build by using buildDepends to match cabal file
Date: Tue, 02 Jan 2018 20:39:28 +0000
Message-ID: <33352.patch.566ded39b1c7@nixpkgs.nixlore.dev>
In-Reply-To: <33352@nixpkgs.nixlore.dev>
References: <33352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33352/commits/566ded39b1c76ac512c65a14e6ab14751814a9b9
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously used dependency hsb2hs was a build-tools dependency,
but file-embed is build-depends:

https://github.com/jgm/pandoc/commit/ff991d1e2151479ff7dc15aba9c17251ff060408

Fixes #33349
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c19d9a8afc15..552bd34650a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3896,7 +3896,7 @@ with pkgs;
 
   pandoc = haskell.lib.overrideCabal (haskell.lib.justStaticExecutables haskellPackages.pandoc) (drv: {
     configureFlags = drv.configureFlags or [] ++ ["-fembed_data_files"];
-    buildTools = drv.buildTools or [] ++ [haskellPackages.file-embed];
+    buildDepends = drv.buildDepends or [] ++ [haskellPackages.file-embed];
   });
 
   pamtester = callPackage ../tools/security/pamtester { };
