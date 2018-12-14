From: "Tikhon Jelvis" <tikhon.jelvis@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] Don't fail when encountering a warning about transitive dependencies
Date: Fri, 14 Dec 2018 00:37:56 +0000
Message-ID: <51971.patch.eab9a2a0e64a@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971/commits/eab9a2a0e64a70669f927774979bcac5c2e129e7
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current Haskell builder fails when it encounters the a warning
from Setup about "indirectly depending on multiple versions of the
same pacakge". There is a call to grep which exits if the
warning string is in the output of Setup.

While indirectly depending on different versions of the
same package *can* be a problem, it can also be the desired
behavior. I ran into this limitation when I was intentionally building
a project that indirect dependencies on megaparsec 6 and megaparsec 7
in a way that did not interfere—the different indirect dependency not
only worked but was also the only way I could get the project to
build.

The cases where this *is* a fundamental problem will be caught at
compile time further into the build process with a reasonably readable
error message, so it should be fine to let the warning remain a
warning rather than exiting the build when we encounter it.
---
 pkgs/development/haskell-modules/generic-builder.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index a0bf655a67b7..53c971ed7741 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -336,10 +336,6 @@ stdenv.mkDerivation ({
 
     echo configureFlags: $configureFlags
     ${setupCommand} configure $configureFlags 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
-    if ${gnugrep}/bin/egrep -q -z 'Warning:.*depends on multiple versions' "$NIX_BUILD_TOP/cabal-configure.log"; then
-      echo >&2 "*** abort because of serious configure-time warning from Cabal"
-      exit 1
-    fi
 
     export GHC_PACKAGE_PATH="$packageConfDir:"
 
