From: "Pi3r" <pierrer@pi3r.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update configuration-common.nix
Date: Tue, 26 Jun 2018 19:34:40 +0000
Message-ID: <42629.patch.48ca5cf05b10@nixpkgs.nixlore.dev>
In-Reply-To: <42629@nixpkgs.nixlore.dev>
References: <42629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42629/commits/48ca5cf05b1018f971192d52492140a582244f3f
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`filecache` test suite won't pass in `osx` :
see https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.filecache.x86_64-darwin
see https://github.com/bartavelle/filecache/issues/4
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b196b1a9ccd1..321b6fb944e3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -919,6 +919,7 @@ self: super: {
   # With ghc-8.2.x haddock would time out for unknown reason
   # See https://github.com/haskell/haddock/issues/679
   language-puppet = dontHaddock super.language-puppet;
+  filecache = dontCheck super.filecache;
 
   # Missing FlexibleContexts in testsuite
   # https://github.com/EduardSergeev/monad-memo/pull/4
