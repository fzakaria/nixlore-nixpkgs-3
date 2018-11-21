From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/44] Adds custom Setup derivation.
Date: Wed, 21 Nov 2018 06:55:59 +0000
Message-ID: <50869.patch.6c7fb304c7c4@nixpkgs.nixlore.dev>
In-Reply-To: <50869@nixpkgs.nixlore.dev>
References: <50869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50869/commits/6c7fb304c7c426f8e36a7e0001b25df1537e8f88
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/setup.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/setup.nix

diff --git a/pkgs/development/haskell-modules/setup.nix b/pkgs/development/haskell-modules/setup.nix
new file mode 100644
index 000000000000..ec7cf17acf0a
--- /dev/null
+++ b/pkgs/development/haskell-modules/setup.nix
@@ -0,0 +1,42 @@
+# This is the generic `Setup` installer for haskell packages.
+#
+# For now we just build the `Setup.hs` against the 
+{ stdenv, ghc, lib }:
+{ setupHaskellDepends ? []
+, setupHs ? ''
+  import Distribution.Simple
+  main = defaultMain
+''
+} @ args:
+stdenv.mkDerivation (rec {
+  name = "Setup";
+
+  phases = [ "buildPhase" ];
+
+  buildInputs = [ ghc ] ++ setupHaskellDepends;
+  LANG = "en_US.UTF-8";
+
+  # build up the package database, with the additional dependencies 
+  preBuild = ''
+    setupPackageConfDir="$TMPDIR/setup-package.conf.d"
+    mkdir -p "$setupPackageConfDir"
+
+    # Add the setupHaskellDepends to a custom package-db,
+    # which ghc will be provided with.
+
+    for p in ${lib.escapeShellArgs setupHaskellDepends}; do
+      if [ -d "$p/lib/${ghc.name}/package.conf.d" ]; then
+        cp -f "$p/lib/${ghc.name}/package.conf.d/"*.conf $setupPackageConfDir/
+      fi
+    done
+    ${ghc.targetPrefix}ghc-pkg --package-db="$setupPackageConfDir" recache
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    echo "$setupPackageConfDir"
+    mkdir -p $out
+    GHC_PACKAGE_PATH="$setupPackageConfDir:" ghc --make -o $out/Setup -odir $TMPDIR -hidir $TMPDIR ${builtins.toFile "Setup.hs" setupHs}
+    runHook postBuild
+  '';
+})
