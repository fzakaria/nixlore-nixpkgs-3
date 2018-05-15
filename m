From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell generic-builder: add doHpack (defaults to false)
Date: Tue, 15 May 2018 16:15:48 +0000
Message-ID: <40557.patch.a145a0d25c14@nixpkgs.nixlore.dev>
In-Reply-To: <40557@nixpkgs.nixlore.dev>
References: <40557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40557/commits/a145a0d25c14012eab2cbef10d9e389b0db9ec52
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 3 ++-
 pkgs/development/haskell-modules/lib.nix             | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 3ab77c42cbba..a733bfc81c06 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -44,6 +44,7 @@ in
 , maintainers ? []
 , doCoverage ? false
 , doHaddock ? !(ghc.isHaLVM or false)
+, doHpack ? false
 , passthru ? {}
 , pkgconfigDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? [], benchmarkPkgconfigDepends ? []
 , testDepends ? [], testHaskellDepends ? [], testSystemDepends ? []
@@ -302,7 +303,7 @@ stdenv.mkDerivation ({
       echo >&2 "*** abort because of serious configure-time warning from Cabal"
       exit 1
     fi
-
+    ${optionalString doHpack "${buildHaskellPackages.hpack}/bin/hpack"}
     export GHC_PACKAGE_PATH="$packageConfDir:"
 
     runHook postConfigure
diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index ff86e06979c1..983de75802bc 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -185,6 +185,8 @@ rec {
 
   disableHardening = drv: flags: overrideCabal drv (drv: { hardeningDisable = flags; });
 
+  doHpack = drv: overrideCabal drv (drv: { doHpack = true; });
+
   /* Let Nix strip the binary files.
    * This removes debugging symbols.
    */
