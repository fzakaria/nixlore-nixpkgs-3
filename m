From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/68] Another try at fixing the install_name_tool issue.
Date: Thu, 25 Dec 2014 03:05:49 +0000
Message-ID: <5463.patch.fa211963ed52@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/fa211963ed52a092836ee5bdd1423f99d620cf3c
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cabal/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/cabal/default.nix b/pkgs/build-support/cabal/default.nix
index d73b4a1f364c..9b0ed44a6e67 100644
--- a/pkgs/build-support/cabal/default.nix
+++ b/pkgs/build-support/cabal/default.nix
@@ -275,8 +275,7 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
 
               ${optionalString (self.enableSharedExecutables && self.isExecutable && self.stdenv.isDarwin) ''
                 for exe in "$out/bin/"* ; do
-                  install_name_tool -add_rpath \
-                    $out/lib/${ghc.ghc.name}/${self.pname}-${self.version} $exe
+                  install_name_tool -add_rpath $out/lib/${ghc.ghc.name}/${self.pname}-${self.version} $exe || true # Ignore failures, which seem to be due to hitting bash scripts rather than binaries
                 done
               ''}
 
