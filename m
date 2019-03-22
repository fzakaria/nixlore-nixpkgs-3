From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghc863: similarly to solve ghcWithHoogle problem
Date: Fri, 22 Mar 2019 07:05:07 +0000
Message-ID: <58114.patch.77c0d6cbc211@nixpkgs.nixlore.dev>
In-Reply-To: <58114@nixpkgs.nixlore.dev>
References: <58114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58114/commits/77c0d6cbc211a097619507bb6baf0cb510d951d6
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: while evaluating the attribute 'NIX_GHC' of the derivation 'ghc-shell-for-netlink-pm-1.0.0' at /home/teto/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:301:9:
while evaluating 'ghcWithHoogle' at /home/teto/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:238:21, called from /home/teto/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:292:18:
while evaluating 'withPackages' at /home/teto/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:116:18, called from /home/teto/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:244:10:
while evaluating 'callPackageWith' at /home/teto/nixpkgs/lib/customisation.nix:108:35, called from /home/teto/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:116:28:
while evaluating 'makeOverridable' at /home/teto/nixpkgs/lib/customisation.nix:67:24, called from /home/teto/nixpkgs/lib/customisation.nix:112:8:
while evaluating anonymous function at /home/teto/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:1:1, called from /home/teto/nixpkgs/lib/customisation.nix:69:12:
while evaluating 'closePropagation' at /home/teto/nixpkgs/lib/deprecated.nix:160:22, called from /home/teto/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:45:57:
while evaluating 'uniqList' at /home/teto/nixpkgs/lib/deprecated.nix:91:14, called from /home/teto/nixpkgs/lib/deprecated.nix:160:29:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:98:8:
while evaluating 'innerClosePropagation' at /home/teto/nixpkgs/lib/deprecated.nix:143:32, called from /home/teto/nixpkgs/lib/deprecated.nix:160:52:
while evaluating 'innerClosePropagation' at /home/teto/nixpkgs/lib/deprecated.nix:143:32, called from /home/teto/nixpkgs/lib/deprecated.nix:151:21:
while evaluating 'uniqList' at /home/teto/nixpkgs/lib/deprecated.nix:91:14, called from /home/teto/nixpkgs/lib/deprecated.nix:153:24:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:98:8:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:97:27:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:97:27:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:97:27:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:97:27:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:97:27:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:97:27:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:97:27:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:97:27:
while evaluating 'go' at /home/teto/nixpkgs/lib/deprecated.nix:92:18, called from /home/teto/nixpkgs/lib/deprecated.nix:97:27:
while evaluating the attribute 'buildPhase' of the derivation 'hoogle-local-0.1' at /home/teto/nixpkgs/pkgs/development/haskell-modules/hoogle.nix:57:3:
attribute 'doc' missing, at /home/teto/nixpkgs/pkgs/development/haskell-modules/hoogle.nix:40:10
---
 pkgs/development/compilers/ghc/8.6.3-binary.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/ghc/8.6.3-binary.nix b/pkgs/development/compilers/ghc/8.6.3-binary.nix
index 4d14d483a3ed..227ca6d45f74 100644
--- a/pkgs/development/compilers/ghc/8.6.3-binary.nix
+++ b/pkgs/development/compilers/ghc/8.6.3-binary.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   version = "8.6.3";
 
   name = "ghc-${version}-binary";
+  outputs = [ "out" "doc" ];
 
   src = fetchurl ({
     "i686-linux" = {
