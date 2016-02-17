From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] ghcjs: Put things in their proper location
Date: Wed, 17 Feb 2016 16:20:01 +0000
Message-ID: <13074.patch.46744b759d06@nixpkgs.nixlore.dev>
In-Reply-To: <13074@nixpkgs.nixlore.dev>
References: <13074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13074/commits/46744b759d0614d31049fc3c2a658c3f94c966ed
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs/default.nix  | 221 ++++++------------
 .../haskell-modules/configuration-ghcjs.nix   | 119 ++++++----
 pkgs/top-level/haskell-packages.nix           |   3 +-
 3 files changed, 152 insertions(+), 191 deletions(-)

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index 80c7d6b2d064..5bc733912678 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -6,7 +6,7 @@
 }:
 
 with haskell.lib;
-rec {
+let
   dynamicCabal2nix = dir: runCommand "dynamic-cabal2nix" {
     nativeBuildInputs = [ haskellPackages.cabal2nix ];
   } "cabal2nix ${dir} > $out";
@@ -47,148 +47,81 @@ rec {
     };
   };
 
-  stage1Pkgs = bootPkgs.override {
-    ghc = let
-      ghc                = stage0Pkgs.ghc;
-      ghcLibDir          = "${ghc}/lib/ghc-${ghc.version}";
-      ghcPackageCfgDir   = "${ghcLibDir}/package.conf.d";
-
-      ghcjs              = stage0Pkgs.ghcjs;
-      ghcjsLibDir        = "$out/lib/ghcjs-${ghcjs.version}";
-      ghcjsPackageCfgDir = "${ghcjsLibDir}/package.conf.d";
-    in buildEnv {
-      inherit (ghcjs) name;
-      paths = [];
-      postBuild = ''
-        # Wrap Exectutables
-        . ${makeWrapper}/nix-support/setup-hook
-
-        for prg in ghcjs ghcjsi ghcjs-${ghcjs.version} ghcjsi-${ghcjs.version}; do
-          if [[ -x "${ghcjs}/bin/$prg" ]]; then
-            rm -f $out/bin/$prg
-            makeWrapper ${ghcjs}/bin/$prg $out/bin/$prg \
-              --add-flags "-B${ghcjsLibDir}"
-          fi
-        done
-
-        for prg in runghcjs; do
-          if [[ -x "${ghcjs}/bin/$prg" ]]; then
-            rm -f $out/bin/$prg
-            makeWrapper ${ghcjs}/bin/$prg $out/bin/$prg \
-              --add-flags "-f $out/bin/ghcjs"
-          fi
-        done
-
-        for prg in ghcjs-pkg ghcjs-pkg-${ghcjs.version}; do
-          if [[ -x "${ghcjs}/bin/$prg" ]]; then
-            rm -f $out/bin/$prg
-            makeWrapper ${ghcjs}/bin/$prg $out/bin/$prg --add-flags \
-              "--global-package-db=${ghcjsPackageCfgDir}"
-          fi
-        done
-
-        mkdir -p ${ghcjsLibDir}
-        mkdir -p ${ghcjsPackageCfgDir}
-
-        # Install dummy RTS
-        cp ${ghcPackageCfgDir}/builtin_rts.conf ${ghcjsPackageCfgDir}/
-        sed -E -i ${ghcjsPackageCfgDir}/builtin_rts.conf \
-          -e "s_^(library-dirs:).*_\1 ${ghcjsPackageCfgDir}/include_" \
-          -e "s_^(library-dirs:).*_\1 ${ghcjsPackageCfgDir}/lib_"
-
-        # Install dummy configuration
-        cp ${ghcLibDir}/settings ${ghcjsLibDir}/
-        cp ${ghcLibDir}/platformConstants ${ghcjsLibDir}/
-
-        # Install dummy configuration
-        cp -r ${ghcFork}/data/include/ ${ghcjsLibDir}
-
-        # Install unlit
-        cp ${ghcLibDir}/unlit ${ghcjsLibDir}/
-
-        # Create empty object file for "src/Gen2/DynamicLinking.hs"
-        ${ghc}/bin/ghc -c ${writeText "empty.c" ""} -o ${ghcjsLibDir}/empty.o
-
-        # Finalize package DB
-        $out/bin/ghcjs-pkg recache
-        $out/bin/ghcjs-pkg check
-
-        touch ${ghcjsLibDir}/ghcjs_boot.completed
-      '';
-      passthru = {
-        preferLocalBuild = true;
-        inherit (ghcjs) version meta;
-        bootPkgs = stage0Pkgs;
-        isCross = true;
-        isGhcjs = true;
-        inherit nodejs;
-      };
-    };
-    overrides = self: super: {
-      inherit (self.ghc.bootPkgs) hscolour alex happy jailbreak-cabal genprimopcode;
-
-      # Disable haddock everywhere
-      mkDerivation = drv: super.mkDerivation ({ doHaddock = false; } // drv);
-
-      # Libraries from ghc repo
-      base = overrideCabal (self.callPackage (dynamicCabal2nix "${ghcFork}/libraries/base") {}) (drv: {
-        extraSetupCompileFlags = [ "-Dghcjs_HOST_OS" ];
-        configureFlags = [ "-v3" "--extra-include-dirs=${ghcFork}/data/include/" ];
-      });
-      ghc-prim = overrideCabal (self.callPackage (dynamicCabal2nix "${ghcFork}/libraries/ghc-prim") {}) (drv: {
-        buildTools = (drv.buildTools or []) ++ (with stage0Pkgs; [ genprimopcode ]);
-        preConfigure = ''
-          cpp -P -I${ghcFork}/data/js/ ${ghcFork}/data/primops.txt.pp primops.txt
-        '';
-
-        # TODO: GRRRR we run afoul of special casing in ghc
-        #       Hacking exposed modules instead
-        #configureFlags = (drv.configureFlags or []) ++ [ "--flags=include-ghc-prim" ];
-        postInstall = ''
-          ghcjs-pkg --package-db=$packageConfDir describe ghc-prim \
-            | sed '/GHC\.PrimopWrappers/ s/$/ GHC.Prim/' \
-            | ghcjs-pkg --package-db=$packageConfDir update -
-        '';
-      });
-      integer-gmp = self.callPackage (dynamicCabal2nix "${ghcFork}/libraries/integer-gmp") {};
-      integer-simple = self.callPackage (dynamicCabal2nix "${ghcFork}/libraries/integer-simple") {};
-      template-haskell = self.callPackage (dynamicCabal2nix "${ghcFork}/libraries/template-haskell") {};
-
-      # Other "core" libraries
-      array = self.array_0_5_1_0;
-      binary = overrideCabal self.binary_0_7_6_1 (drv: {
-        version = "0.7.5.0";
-        sha256 = "06gg61srfva7rvzf4s63c068s838i5jf33d6cnjb9769gjmca2a7";
-      });
-      bytestring = overrideCabal self.bytestring_0_10_6_0 (drv: {
-        # Missing import of GHC.Integer
-        prePatch = ''
-          sed -i Data/ByteString/Builder/ASCII.hs \
-            -e '/import *GHC.Types/a import GHC.Integer'
-        '';
-      });
-      containers = overrideCabal self.containers_0_5_7_1 (drv: {
-        version = "0.5.6.2";
-        sha256 = "1r9dipm2bw1dvdjyb2s1j9qmqy8xzbldgiz7a885fz0p1ygy9bdi";
-      });
-      deepseq = overrideCabal self.deepseq_1_4_1_2 (drv: {
-        version = "1.4.1.1";
-        sha256 = "1gxk6bdqfplvq0lma2sjcxl8ibix5k60g71dncpvwsmc63mmi0ch";
-      });
-      pretty = overrideCabal self.pretty_1_1_3_2 (drv: {
-        version = "1.1.2.0";
-        sha256 = "043kcl2wjip51al5kx3r9qgazq5w002q520wdgdlv2c9xr74fabw";
-      });
-      transformers = overrideCabal self.transformers_0_4_3_0 (drv: {
-        version = "0.4.2.0";
-        sha256 = "0a364zfcm17mhpy0c4ms2j88sys4yvgd6071qsgk93la2wjm8mkr";
-        editedCabalFile = "1q7y5mh3bxrnxinkvgwyssgrbbl4pp183ncww8dwzgsplf0zav0n";
-      });
-
-      # GHCJS libraries
-      ghcjs-prim = self.callPackage ./ghcjs-prim.nix {
-        src = "${src}/ghcjs-prim";
-      }; # cannot autogenerate for now
-    };
+  ghc                = stage0Pkgs.ghc;
+  ghcLibDir          = "${ghc}/lib/ghc-${ghc.version}";
+  ghcPackageCfgDir   = "${ghcLibDir}/package.conf.d";
+
+  ghcjs              = stage0Pkgs.ghcjs;
+  ghcjsLibDir        = "$out/lib/ghcjs-${ghcjs.version}";
+  ghcjsPackageCfgDir = "${ghcjsLibDir}/package.conf.d";
+
+# Bare-bones boot process
+in buildEnv {
+  inherit (ghcjs) name;
+  paths = [];
+  postBuild = ''
+    # Wrap Exectutables
+    . ${makeWrapper}/nix-support/setup-hook
+
+    for prg in ghcjs ghcjsi ghcjs-${ghcjs.version} ghcjsi-${ghcjs.version}; do
+      if [[ -x "${ghcjs}/bin/$prg" ]]; then
+        rm -f $out/bin/$prg
+        makeWrapper ${ghcjs}/bin/$prg $out/bin/$prg \
+          --add-flags "-B${ghcjsLibDir}"
+      fi
+    done
+
+    for prg in runghcjs; do
+      if [[ -x "${ghcjs}/bin/$prg" ]]; then
+        rm -f $out/bin/$prg
+        makeWrapper ${ghcjs}/bin/$prg $out/bin/$prg \
+          --add-flags "-f $out/bin/ghcjs"
+      fi
+    done
+
+    for prg in ghcjs-pkg ghcjs-pkg-${ghcjs.version}; do
+      if [[ -x "${ghcjs}/bin/$prg" ]]; then
+        rm -f $out/bin/$prg
+        makeWrapper ${ghcjs}/bin/$prg $out/bin/$prg --add-flags \
+          "--global-package-db=${ghcjsPackageCfgDir}"
+      fi
+    done
+
+    mkdir -p ${ghcjsLibDir}
+    mkdir -p ${ghcjsPackageCfgDir}
+
+    # Install dummy RTS
+    cp ${ghcPackageCfgDir}/builtin_rts.conf ${ghcjsPackageCfgDir}/
+    sed -E -i ${ghcjsPackageCfgDir}/builtin_rts.conf \
+      -e "s_^(library-dirs:).*_\1 ${ghcjsPackageCfgDir}/include_" \
+      -e "s_^(library-dirs:).*_\1 ${ghcjsPackageCfgDir}/lib_"
+
+    # Install dummy configuration
+    cp ${ghcLibDir}/settings ${ghcjsLibDir}/
+    cp ${ghcLibDir}/platformConstants ${ghcjsLibDir}/
+
+    # Install dummy configuration
+    cp -r ${ghcFork}/data/include/ ${ghcjsLibDir}
+
+    # Install unlit
+    cp ${ghcLibDir}/unlit ${ghcjsLibDir}/
+
+    # Create empty object file for "src/Gen2/DynamicLinking.hs"
+    ${ghc}/bin/ghc -c ${writeText "empty.c" ""} -o ${ghcjsLibDir}/empty.o
+
+    # Finalize package DB
+    $out/bin/ghcjs-pkg recache
+    $out/bin/ghcjs-pkg check
+
+    touch ${ghcjsLibDir}/ghcjs_boot.completed
+  '';
+  passthru = {
+    preferLocalBuild = true;
+    inherit (ghcjs) version meta;
+    bootPkgs = stage0Pkgs;
+    isCross = true;
+    isGhcjs = true;
+    inherit nodejs;
+    inherit src ghcFork;
   };
 }
diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index dd51b99bf930..efa1684abe99 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -3,67 +3,96 @@
 let
   removeLibraryHaskellDepends = pnames: depends:
     builtins.filter (e: !(builtins.elem (e.pname or "") pnames)) depends;
+
+  dynamicCabal2nix = dir: pkgs.runCommand "dynamic-cabal2nix" {
+    nativeBuildInputs = [ pkgs.haskellPackages.cabal2nix ];
+  } "cabal2nix ${dir} > $out";
 in
 
 with import ./lib.nix { inherit pkgs; };
 
 self: super: {
-
   # LLVM is not supported on this GHC; use the latest one.
   inherit (pkgs) llvmPackages;
 
-  inherit (pkgs.haskell.packages.ghc7103) jailbreak-cabal alex happy gtk2hs-buildtools rehoo hoogle;
-
-  # This is the list of packages that are built into a booted ghcjs installation
-  # It can be generated with the command:
-  # nix-shell -p haskell.packages.ghcjs.ghc --command "ghcjs-pkg list | sed -n 's/^    \(.*\)-\([0-9.]*\)$/\1_\2/ p' | sed 's/\./_/g' | sed 's/-\(.\)/\U\1/' | sed 's/^\([^_]*\)\(.*\)$/\1 = null;/'"
-  Cabal = null;
-  aeson = null;
-  array = null;
-  async = null;
-  attoparsec = null;
-  base = null;
-  binary = null;
+  # These build tools are never cross-compiled
+  inherit (self.ghc.bootPkgs)
+    jailbreak-cabal hscolour alex happy genprimopcode gtk2hs-buildtools rehoo hoogle;
+
+  # Disable haddock everywhere
+  mkDerivation = drv: super.mkDerivation ({ doHaddock = false; } // drv);
+
+  # Libraries from ghc repo
   rts = null;
-  bytestring = null;
-  case-insensitive = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  dlist = null;
-  extensible-exceptions = null;
-  filepath = null;
-  ghc-prim = null;
-  ghcjs-base = null;
-  ghcjs-prim = null;
-  hashable = null;
-  integer-gmp = null;
-  mtl = null;
-  old-locale = null;
-  old-time = null;
-  parallel = null;
-  pretty = null;
-  primitive = null;
-  process = null;
-  scientific = null;
-  stm = null;
-  syb = null;
-  template-haskell = null;
-  text = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  unordered-containers = null;
-  vector = null;
-
-  # These packages are core libraries in GHC 7.10.x, but not here.
+  base = overrideCabal (self.callPackage (dynamicCabal2nix "${self.ghc.ghcFork}/libraries/base") {}) (drv: {
+    extraSetupCompileFlags = [ "-Dghcjs_HOST_OS" ];
+    configureFlags = [ "-v3" "--extra-include-dirs=${self.ghc.ghcFork}/data/include/" ];
+  });
+  ghc-prim = overrideCabal (self.callPackage (dynamicCabal2nix "${self.ghc.ghcFork}/libraries/ghc-prim") {}) (drv: {
+    buildTools = (drv.buildTools or []) ++ (with self.ghc.bootPkgs; [ genprimopcode ]);
+    preConfigure = ''
+      cpp -P -I${self.ghc.ghcFork}/data/js/ ${self.ghc.ghcFork}/data/primops.txt.pp primops.txt
+    '';
+
+    # TODO: GRRRR we run afoul of special casing in ghc
+    #       Hacking exposed modules instead
+    #configureFlags = (drv.configureFlags or []) ++ [ "--flags=include-ghc-prim" ];
+    postInstall = ''
+      ghcjs-pkg --package-db=$packageConfDir describe ghc-prim \
+        | sed '/GHC\.PrimopWrappers/ s/$/ GHC.Prim/' \
+        | ghcjs-pkg --package-db=$packageConfDir update -
+    '';
+  });
+  integer-gmp = self.callPackage (dynamicCabal2nix "${self.ghc.ghcFork}/libraries/integer-gmp") {};
+  integer-simple = self.callPackage (dynamicCabal2nix "${self.ghc.ghcFork}/libraries/integer-simple") {};
+  template-haskell = self.callPackage (dynamicCabal2nix "${self.ghc.ghcFork}/libraries/template-haskell") {};
+
+  # These other packages are core libraries in GHC 7.10.x
+  array = self.array_0_5_1_0;
   bin-package-db = null;
+  binary = overrideCabal self.binary_0_7_6_1 (drv: {
+    version = "0.7.5.0";
+    sha256 = "06gg61srfva7rvzf4s63c068s838i5jf33d6cnjb9769gjmca2a7";
+  });
+  bytestring = overrideCabal self.bytestring_0_10_6_0 (drv: {
+    # Missing import of GHC.Integer
+    prePatch = ''
+      sed -i Data/ByteString/Builder/ASCII.hs \
+        -e '/import *GHC.Types/a import GHC.Integer'
+    '';
+  });
+  Cabal = assert false "Shouldn't need"; null;
+  containers = overrideCabal self.containers_0_5_7_1 (drv: {
+    version = "0.5.6.2";
+    sha256 = "1r9dipm2bw1dvdjyb2s1j9qmqy8xzbldgiz7a885fz0p1ygy9bdi";
+  });
+  directory = assert false "Shouldn't need"; null;
+  deepseq = overrideCabal self.deepseq_1_4_1_2 (drv: {
+    version = "1.4.1.1";
+    sha256 = "1gxk6bdqfplvq0lma2sjcxl8ibix5k60g71dncpvwsmc63mmi0ch";
+  });
+  filepath = assert false "Shouldn't need"; null;
   haskeline = self.haskeline_0_7_2_1;
   hoopl = self.hoopl_3_10_2_1;
   hpc = self.hpc_0_6_0_2;
+  pretty = overrideCabal self.pretty_1_1_3_2 (drv: {
+    version = "1.1.2.0";
+    sha256 = "043kcl2wjip51al5kx3r9qgazq5w002q520wdgdlv2c9xr74fabw";
+  });
   terminfo = self.terminfo_0_4_0_1;
+  transformers = overrideCabal self.transformers_0_4_3_0 (drv: {
+    version = "0.4.2.0";
+    sha256 = "0a364zfcm17mhpy0c4ms2j88sys4yvgd6071qsgk93la2wjm8mkr";
+    editedCabalFile = "1q7y5mh3bxrnxinkvgwyssgrbbl4pp183ncww8dwzgsplf0zav0n";
+  });
   xhtml = self.xhtml_3000_2_1;
 
+  # GHCJS libraries
+  ghcjs-prim = self.callPackage ../compilers/ghcjs/ghcjs-prim.nix {
+    src = "${self.ghc.src}/ghcjs-prim";
+  }; # cannot autogenerate for now
+
+  # Misc fixes
   pqueue = overrideCabal super.pqueue (drv: {
     postPatch = ''
       sed -i -e '12s|null|Data.PQueue.Internals.null|' Data/PQueue/Internals.hs
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index c8798ee88cb6..168f7add4b68 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -55,8 +55,7 @@ rec {
       inherit (bootPkgs) alex happy;
     };
 
-    ghcjs = packages.ghc7103.callPackage ../development/compilers/ghcjs {
-    ghcjs = packages.ghc7102.callPackage ../development/compilers/ghcjs rec {
+    ghcjs = callPackage ../development/compilers/ghcjs {
       bootPkgs = packages.lts-3_6;
     };
 
