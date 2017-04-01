From: "Vanessa McHale" <tmchale@wisc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tweet-hs added
Date: Sat, 01 Apr 2017 01:15:14 +0000
Message-ID: <24518.patch.59d05db16d7e@nixpkgs.nixlore.dev>
In-Reply-To: <24518@nixpkgs.nixlore.dev>
References: <24518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24518/commits/59d05db16d7e713ae2c2e8e9d6d66d065f241b87
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a8eccdd96c7..77d17f7a597c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5204,7 +5204,9 @@ with pkgs;
 
   all-cabal-hashes = callPackage ../data/misc/hackage/default.nix { };
 
-  # tweet-hs = haskellPackages.callPackage ../tools/networking/tweet-hs/default.nix { };
+  tweet-hs = haskell.lib.justStaticExecutables haskellPackages.tweet-hs; # haskellPackages.callPackage ../tools/networking/tweet-hs/default.nix { };
+
+  madlang = haskell.lib.justStaticExecutables haskellPackages.madlang; # haskellPackages.callPackage ../tools/networking/tweet-hs/default.nix { };
 
   purescript = haskell.lib.justStaticExecutables haskellPackages.purescript;
 
