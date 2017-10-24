From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-packages: fix all-cabal-hashes component lookup
Date: Tue, 24 Oct 2017 13:44:27 +0000
Message-ID: <30763.patch.160685725eac@nixpkgs.nixlore.dev>
In-Reply-To: <30763@nixpkgs.nixlore.dev>
References: <30763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30763/commits/160685725eac9adcc061a49f72cb3e7cd72d4e50
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if a package name in a later component was a substring of a package name in an earlier component, the earlier component would be selected due to a partial-name match.  This commit prevents partial matches.
---
 pkgs/development/haskell-modules/make-package-set.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index c234ff3e7802..ebfe44dd25ae 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -122,7 +122,7 @@ let
     ''
       set +o pipefail
       for component in ${all-cabal-hashes}/*; do
-        if ls $component | grep -q ${name}; then
+        if ls $component | grep -q "^${name}$"; then
           echo "builtins.storePath $component" > $out
           exit 0
         fi
