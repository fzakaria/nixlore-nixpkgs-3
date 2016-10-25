From: "Brian McKenna" <bmckenna@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: Remove lib directory if no active libraries
Date: Tue, 25 Oct 2016 05:53:43 +0000
Message-ID: <19848.patch.909fc3f97022@nixpkgs.nixlore.dev>
In-Reply-To: <19848@nixpkgs.nixlore.dev>
References: <19848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19848/commits/909fc3f9702268de681f4906ffe35e115e1fadd5
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we can't compile static executables if the .cabal file
contains a section for both executables and libraries.

This is because we do a "./Setup install" which copies the libraries,
even when "isLibrary = false' is specified. It doesn't seem like Cabal
provides a way to specify installing only libraries - so this just
removes the default directory which Cabal installs into.

This expression shows the problem:

  haskell.lib.overrideCabal haskellPackages.palindromes (p: {
    isLibrary = false;
    enableSharedExecutables = false;
  })

The above will have references to GHC in its closure because the lib
directory had references to GHC.

After this change, the closure should only contain base things like GMP
and glibc.
---
 pkgs/development/haskell-modules/generic-builder.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 2b597532b44d..f39f97a230cd 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -259,7 +259,10 @@ stdenv.mkDerivation ({
   installPhase = ''
     runHook preInstall
 
-    ${if !hasActiveLibrary then "${setupCommand} install" else ''
+    ${if !hasActiveLibrary then ''
+      ${setupCommand} install
+      rm -rf $out/lib
+    '' else ''
       ${setupCommand} copy
       local packageConfDir="$out/lib/${ghc.name}/package.conf.d"
       local packageConfFile="$packageConfDir/${pname}-${version}.conf"
