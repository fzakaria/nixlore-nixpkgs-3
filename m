From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cabal-install: wrap to put binutils into scope
Date: Mon, 13 Apr 2020 10:05:09 +0000
Message-ID: <85136.patch.659455489212@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136/commits/6594554892129d0fc232275b3be79356c75e9146
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5de0e20fe135..f2f6fb03d8de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8490,7 +8490,14 @@ in
 
   inherit (haskellPackages) ghc;
 
-  cabal-install = haskell.lib.justStaticExecutables haskellPackages.cabal-install;
+  cabal-install = with haskell.lib; overrideCabal (justStaticExecutables haskellPackages.cabal-install) (drv: {
+    executableToolDepends = [ makeWrapper ];
+    postInstall = ''
+      wrapProgram $out/bin/cabal \
+        --prefix PATH : ${lib.makeBinPath [ binutils-unwrapped ]}
+    '';
+    }
+  );
 
   stack = haskell.lib.justStaticExecutables haskellPackages.stack;
   hlint = haskell.lib.justStaticExecutables haskellPackages.hlint;
