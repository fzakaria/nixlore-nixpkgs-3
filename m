From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/44] more verbose logic.
Date: Sat, 17 Mar 2018 15:41:53 +0000
Message-ID: <37254.patch.f932e96bb5bc@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/f932e96bb5bc373077a9e9606c48df642af46652
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index cb9726e789b4..8744123de121 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -228,7 +228,10 @@ stdenv.mkDerivation ({
     ${jailbreak-cabal}/bin/jailbreak-cabal ${pname}.cabal
   '' + postPatch;
 
-  setupCompilerEnvironmentPhase = ''
+  setupCompilerEnvironmentPhase =
+  (optionalString doVerbose ''
+    set -x
+  '') + ''
     runHook preSetupCompilerEnvironment
 
     echo "Build with ${ghc}."
@@ -315,7 +318,7 @@ stdenv.mkDerivation ({
        ''
        echo GHC_PACKAGE_PATH="$setupPackageConfDir:"
        GHC_PACKAGE_PATH="$setupPackageConfDir:" ''
-    }${nativeGhcCommand} $setupCompileFlags --make -o Setup -odir $TMPDIR -hidir $TMPDIR $i
+    }${nativeGhcCommand} $setupCompileFlags --make -o Setup -odir $TMPDIR -hidir $TMPDIR $i${optionalString doVerbose " -v3"}
 
     runHook postCompileBuildDriver
   '';
