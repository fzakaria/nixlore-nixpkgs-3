From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc.withPackages: can add user arguments to wrapper
Date: Tue, 26 Mar 2019 08:46:49 +0000
Message-ID: <58341.patch.e73540ab7680@nixpkgs.nixlore.dev>
In-Reply-To: <58341@nixpkgs.nixlore.dev>
References: <58341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58341/commits/e73540ab768099cdd5267fd182d56559beeee84b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 49beed8549db..72626c3efdf4 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -2,6 +2,9 @@
 , withLLVM ? false
 , postBuild ? ""
 , ghcLibdir ? null # only used by ghcjs, when resolving plugins
+
+# Wrap ghc executables with the given argument.
+, makeWrapperArgs ? []
 }:
 
 assert ghcLibdir != null -> (ghc.isGhcjs or false);
@@ -74,7 +77,8 @@ symlinkJoin {
           ${lib.optionalString (ghc.isGhcjs or false)
             ''--set NODE_PATH "${ghc.socket-io}/lib/node_modules"''
           } \
-          ${lib.optionalString withLLVM ''--prefix "PATH" ":" "${llvm}"''}
+          ${lib.optionalString withLLVM ''--prefix "PATH" ":" "${llvm}"''} \
+          ${stdenv.lib.concatStringsSep " " makeWrapperArgs}
       fi
     done
 
