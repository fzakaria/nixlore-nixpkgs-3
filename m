From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] haskell: put core libs in propagated build inputs
Date: Tue, 10 Jul 2018 19:16:04 +0000
Message-ID: <43300.patch.d1e4904e23c9@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300/commits/d1e4904e23c90e7e9e60879493e044793d147e4e
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may not be needed but it is more consistent with the idea of
treating core libraries as ordinary haskell libraries.
---
 pkgs/development/haskell-modules/generic-builder.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 67e99c1e923f..c8485f83ef06 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -186,13 +186,14 @@ let
 
   depsBuildBuild = [ nativeGhc ];
   nativeBuildInputs = [ ghc removeReferencesTo ]
-                   ++ map (mkCoreLib ghc) (ghc.libraries or [])
                    ++ optional (allPkgconfigDepends != []) pkgconfig ++
                       setupHaskellDepends ++
                       buildTools ++ libraryToolDepends ++ executableToolDepends ++
                       optionals doCheck testToolDepends ++
                       optionals doBenchmark benchmarkToolDepends;
-  propagatedBuildInputs = buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends ++ libraryFrameworkDepends;
+  propagatedBuildInputs = buildDepends ++ libraryHaskellDepends
+                      ++ executableHaskellDepends ++ libraryFrameworkDepends
+                      ++ map (mkCoreLib ghc) (ghc.libraries or []);
   otherBuildInputs = extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++ executableFrameworkDepends ++
                      allPkgconfigDepends ++
                      optionals doCheck (testDepends ++ testHaskellDepends ++ testSystemDepends ++ testFrameworkDepends) ++
