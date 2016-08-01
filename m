From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Haskell generic-builder: clean before configuring.
Date: Mon, 01 Aug 2016 22:21:21 +0000
Message-ID: <17439.patch.cf5ade25456e@nixpkgs.nixlore.dev>
In-Reply-To: <17439@nixpkgs.nixlore.dev>
References: <17439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17439/commits/cf5ade25456e004f93998791b5e652faf3539fb5
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is particularly useful when the `src` of the Haskell package is a local
directory for a project you are working on, in which there probably is a dirty
`dist` directory created by `Setup.hs` or `Cabal`. By calling `./Setup.hs clean`
before `configure`, we ensure that this directory is cleaned up and that `Cabal`
and `ghc` don't try to pick any build objects from this directory. Calling
`clean` always succeeds, even in projects when there is nothing to clean.
---
 pkgs/development/haskell-modules/generic-builder.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 72110227140b..940743ccef14 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -216,6 +216,9 @@ stdenv.mkDerivation ({
   configurePhase = ''
     runHook preConfigure
 
+    # Let's clean first, just in case a dirty build output directory already exists.
+    ${setupCommand} clean
+
     unset GHC_PACKAGE_PATH      # Cabal complains if this variable is set during configure.
 
     echo configureFlags: $configureFlags
