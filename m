From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/44] use Setup derivation when cross compiling.
Date: Sat, 17 Mar 2018 15:41:59 +0000
Message-ID: <37254.patch.56d28ed9c6f3@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/56d28ed9c6f3f057c56badb2ba3a8813fdba847d
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix       | 44 +++++++++----------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 8744123de121..0e3192ae38fe 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -186,7 +186,21 @@ let
 
   ghcEnv = ghc.withPackages (p: haskellBuildInputs);
 
-  setupCommand = "./Setup";
+  simpleSetup = buildHaskellPackages.setup {};
+  configureSetup = buildHaskellPackages.setup { setupHs = ''
+  import Distribution.Simple
+  main = defaultMainWithHooks autoconfUserHooks
+'';
+};
+
+  setupCommand = if isCross then ''
+  if [ -f configure ]; then
+    HS_SETUP=${configureSetup}
+  else
+    HS_SETUP=${simpleSetup}
+  fi
+  $HS_SETUP/Setup''
+  else "./Setup";
 
   ghcCommand' = if isGhcjs then "ghcjs" else "ghc";
   ghcCommand = "${ghc.targetPrefix}${ghcCommand'}";
@@ -207,7 +221,11 @@ stdenv.mkDerivation ({
   pos = builtins.unsafeGetAttrPos "pname" args;
 
   prePhases = ["setupCompilerEnvironmentPhase"];
-  preConfigurePhases = ["compileBuildDriverPhase"];
+
+  # when cross compiling, we only support Simple or Configure build-types.
+  # Custom build-types are silently ignored!  Hence we use the Setup
+  # derivations and don't need the compileBuildDriverPhase.
+  preConfigurePhases = optionals (!isCross) ["compileBuildDriverPhase"];
   preInstallPhases = ["haddockPhase"];
 
   inherit src;
@@ -278,28 +296,6 @@ stdenv.mkDerivation ({
     for f in "$packageConfDir/"*.conf; do
       sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f
     done
-  '') + (optionalString (isCross && setupHaskellDepends != []) ''
-      # Note: We'll iterate only over pkgsHostTarget, as pkgsHostHost contain
-      #       packages that are not build-host specific.  I (@angerman) see
-      #       for example in pkgsHostHost: libiconv-x86_64-pc-mingw32 and libiconv-osx-10.11.6
-      #       at the same time.
-      #
-      # We build the Setup.hs on the *build* machine, and as such should only add
-      # dependencies for the build machine.
-      #
-      for p in "''${pkgsHostTarget[@]}"; do
-        if [ -d "$p/lib/${nativeGhc.name}/package.conf.d" ]; then
-          cp -f "$p/lib/${nativeGhc.name}/package.conf.d/"*.conf $setupPackageConfDir/
-          continue
-        fi
-        if [ -d "$p/include" ]; then
-          setupConfigureFlags+=" --extra-include-dirs=$p/include"
-        fi
-        if [ -d "$p/lib" ]; then
-          setupConfigureFlags+=" --extra-lib-dirs=$p/lib"
-        fi
-      done
-      ${nativeGhcCommand}-pkg --${packageDbFlag}="$setupPackageConfDir" recache
   '') + ''
     ${ghcCommand}-pkg --${packageDbFlag}="$packageConfDir" recache
 
