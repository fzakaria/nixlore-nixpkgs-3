From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] haskell generic builder: use setup dependency libs
Date: Wed, 13 Dec 2017 10:20:01 +0000
Message-ID: <32629.patch.981458aaada0@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/981458aaada0918f80c6871e21be1ea7a30957f1
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 0e0d78ed3857..4d680474a4c0 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -207,13 +207,14 @@ let
   allPkgconfigDepends = pkgconfigDepends ++ libraryPkgconfigDepends ++ executablePkgconfigDepends ++
                         optionals doCheck testPkgconfigDepends ++ optionals doBenchmark benchmarkPkgconfigDepends;
 
-  depsBuildBuild = [ nativeGhc ];
+  depsBuildBuild = [ nativeGhc ] ++
+                   map (stdenv.lib.getOutput "out") setupHaskellDepends;
   nativeBuildInputs = map stdenv.lib.getBin (
                         [ ghc removeReferencesTo ] ++ optional (allPkgconfigDepends != []) pkgconfig ++
                         setupHaskellDepends ++
                         buildTools ++ libraryToolDepends ++ executableToolDepends ++
                         optionals doCheck testToolDepends ++
-                        optionals doBenchmark benchmarkToolDepends;
+                        optionals doBenchmark benchmarkToolDepends
                       );
   propagatedBuildInputs = buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends ++ libraryFrameworkDepends;
   otherBuildInputs = extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++ executableFrameworkDepends ++
