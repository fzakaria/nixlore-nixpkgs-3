From: "Dmitry Bushev" <bushevdv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Replace ellipsis with null argument
Date: Sat, 03 Feb 2018 13:55:34 +0000
Message-ID: <34557.patch.df8e9d017a87@nixpkgs.nixlore.dev>
In-Reply-To: <34557@nixpkgs.nixlore.dev>
References: <34557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34557/commits/df8e9d017a875c1d3591d3d697ae9e561ab889f5
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index a1795aa11ec9..a209559c2e8a 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -23,10 +23,10 @@
   # overriding functionality
   extensible-self
 
-, # When argument list is extended in master, ellipsis prevent
-  # 'called with unexpected argument' errors and allows us to support
-  # both release and master versions
-  ...
+, # A haskell package set for Setup.hs, compiler plugins, and similar
+  # build-time uses.
+  # dummy argument for compatibility with nixpkgs-unstable channel
+  buildHaskellPackages ? null
 }:
 
 # return value: a function from self to the package set
