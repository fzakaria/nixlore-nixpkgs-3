From: "Gergely Risko" <errge@nilcons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Cabal builder: enable SSE2 on i686
Date: Wed, 02 Apr 2014 17:59:15 +0000
Message-ID: <2111.patch.51ac2adafd1c@nixpkgs.nixlore.dev>
In-Reply-To: <2111@nixpkgs.nixlore.dev>
References: <2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2111/commits/51ac2adafd1ce6e8eac2161a66c5239c586ae43a
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the hashable package is already SSE2 only, this doesn't harm us.
But it gives us free performance gains and test success for some
numerical libraries.  This only matters on i686, see
http://www.haskell.org/ghc/docs/7.6.3/html/users_guide/bugs.html.

This commit is extra careful to only trigger a full cabal rebuild for
the i686 platform and not for others.
---
 pkgs/build-support/cabal/default.nix                  | 11 +++++++++++
 .../libraries/haskell/math-functions/default.nix      |  2 --
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cabal/default.nix b/pkgs/build-support/cabal/default.nix
index 5e028863b06d..d2f08aa9eac3 100644
--- a/pkgs/build-support/cabal/default.nix
+++ b/pkgs/build-support/cabal/default.nix
@@ -158,6 +158,17 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
             inherit enableSharedExecutables;
 
             extraConfigureFlags = [
+              # SSE2 is not enabled by default on GHC, so we enable it
+              # here.  SSE2 is not supported below Pentium4, so we
+              # theoretically risk losing some systems with this, but
+              # the hashable cabal package (which is very widespread and
+              # has a lot of dependency) enforces sse2, so most of the
+              # haskell libraries in nixpkgs are not usable on old
+              # processors anyways.  On the other hand, by using SSE2 we
+              # fix the "excess precision" issues that caused imprecise
+              # binaries and test failures on i686 (e.g. for the
+              # math-functions).
+              (if stdenv.isi686 then "--ghc-options=-msse2" else [])
               (enableFeature self.enableSplitObjs "split-objs")
               (enableFeature enableLibraryProfiling "library-profiling")
               (enableFeature self.enableSharedLibraries "shared")
diff --git a/pkgs/development/libraries/haskell/math-functions/default.nix b/pkgs/development/libraries/haskell/math-functions/default.nix
index a7a9d92fb978..7faca58fd855 100644
--- a/pkgs/development/libraries/haskell/math-functions/default.nix
+++ b/pkgs/development/libraries/haskell/math-functions/default.nix
@@ -12,8 +12,6 @@ cabal.mkDerivation (self: {
     HUnit ieee754 QuickCheck testFramework testFrameworkHunit
     testFrameworkQuickcheck2 vector
   ];
-  # fails on i686 at version 0.1.5.2
-  doCheck = false;
   meta = {
     homepage = "https://github.com/bos/math-functions";
     description = "Special functions and Chebyshev polynomials";
