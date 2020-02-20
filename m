From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niv: reduce the closure side when using the executable
Date: Thu, 20 Feb 2020 15:08:52 +0000
Message-ID: <80644.patch.e2aa41bb23cd@nixpkgs.nixlore.dev>
In-Reply-To: <80644@nixpkgs.nixlore.dev>
References: <80644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80644/commits/e2aa41bb23cd8e73a12eae4806da6c52157cd5f5
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the most intended use for the tool is in the CLI, we should only get
the executable with a small closure size.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d29413530b9f..3510e2ca3952 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11017,7 +11017,7 @@ in
   # justStaticExecutables is needed due to https://github.com/NixOS/nix/issues/2990
   cachix = haskell.lib.justStaticExecutables haskellPackages.cachix;
 
-  niv = haskellPackages.niv.bin;
+  niv = haskell.lib.justStaticExecutables haskellPackages.niv;
 
   ormolu = haskellPackages.ormolu.bin;
 
