From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: export `haskellBuildInputs`
Date: Mon, 12 Dec 2016 13:49:33 +0000
Message-ID: <21097.patch.aa22d8a0c424@nixpkgs.nixlore.dev>
In-Reply-To: <21097@nixpkgs.nixlore.dev>
References: <21097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21097/commits/aa22d8a0c424d45c4440827c11341ef63161362f
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In certain cases one needs the buildInputs of a package to be available, e.g.
for constructing a hoogle database (of which the provided ghc.withHoogle is a
special case).

Example:

hoogleLocal { packages = haskellPackage.somePkg.haskellBuildInputs; }
---
 pkgs/development/haskell-modules/generic-builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 6c75c1f35507..848f8655c59a 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -292,6 +292,7 @@ stdenv.mkDerivation ({
 
     inherit pname version;
 
+    inherit haskellBuildInputs;
     isHaskellLibrary = hasActiveLibrary;
 
     env = stdenv.mkDerivation {
