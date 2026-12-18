From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] rocqPackages.CertiRocq: update to unstable-2026-12-16 and split Dune packages
Date: Fri, 18 Dec 2026 10:27:58 +0000
Message-ID: <604141.patch.f332ba2f5b82@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/f332ba2f5b82bfe66803d8652f7694c61890c5ce
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102758.GHmTFGyxmPtDpBotPXftvAGJ5PCG98hpmdtcrKs3M9k@z>

---
 .../rocq-modules/CertiRocq/default.nix        | 202 +++++++++++-------
 .../rocq-modules/CertiRocq/legacy.nix         | 105 +++++++++
 pkgs/top-level/coq-packages.nix               |   5 +
 pkgs/top-level/rocq-packages.nix              |   5 +
 4 files changed, 244 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/CertiRocq/legacy.nix

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 0863fd887e96..3a7f8387a094 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -1,104 +1,160 @@
 {
   lib,
+  callPackage,
   mkCoqDerivation,
   coq,
-  wasmcert,
+  clang,
+  gmp,
   compcert,
-  metarocq-erasure-plugin,
-  metarocq-safechecker-plugin,
+  wasmcert,
+  metarocq,
   ExtLib,
   version ? null,
 }:
 
-with lib;
-mkCoqDerivation {
-  pname = "CertiRocq";
-  owner = "CertiRocq";
-  repo = "certirocq";
-  opam-name = "rocq-certirocq";
-  mlPlugin = true;
-
-  inherit version;
+let
   defaultVersion =
     let
-      case = coq: mr: wc: out: {
+      case = rocq: cc: out: {
         cases = [
-          coq
-          mr
-          wc
+          rocq
+          cc
         ];
         inherit out;
       };
     in
     lib.switch
+      [ coq.coq-version compcert.version ]
       [
-        coq.coq-version
-        metarocq-erasure-plugin.version
-        wasmcert.version
-      ]
-      [
-        (case "9.1" "1.5.1-9.1" "2.2.0" "0.9.1+9.1")
+        (case "9.1" (lib.versions.range "3.17" "3.18") "unstable-2026-12-16")
       ]
       null;
-  release = {
-    "0.9.1+9.1".hash = "sha256-YsweBaoq8+QG63e7Llp/4bHldAFnSQSyMumJkb+Bsp0=";
-  };
-  releaseRev = v: "v${v}";
-
-  propagatedBuildInputs = [
-    wasmcert
-    compcert
-    ExtLib
-    metarocq-erasure-plugin
-    metarocq-safechecker-plugin
-  ];
-
-  postPatch = ''
-    patchShebangs ./configure.sh
-    patchShebangs ./clean_extraction.sh
-    patchShebangs ./make_plugin.sh
 
-    # drop after  https://github.com/CertiRocq/certirocq/pull/162
-    substituteInPlace runtime/Makefile \
-      --replace-fail "gcc -I /opt/homebrew/include" '$(CC)'
-    substituteInPlace clean_extraction.sh \
-      --replace-fail "mv aST.ml AST.ml" "mv aST.ml AST.ml.tmp && mv AST.ml.tmp AST.ml" \
-      --replace-fail "mv aST.mli AST.mli" "mv aST.mli AST.mli.tmp && mv AST.mli.tmp AST.mli"
-  '';
-
-  configurePhase = ''
-    ./configure.sh local
-  '';
-
-  buildPhase = ''
-    runHook preBuild
+  # Match upstream's 9.1 CI until the Dune releases are available.
+  wasmcert' = wasmcert.override {
+    version = "2.2.1";
+    inherit compcert;
+  };
+  metarocq' = metarocq.override {
+    # The development version selects MetaRocq's Dune build with bundled plugins.
+    version.location = {
+      rev = "0c4d8c6be4b04337bc56d721eaeb44c0a689a8ab";
+      hash = "sha256-xH2BUExPEdfZqG5spVz40jvtNUuqzOTw6DZRuIoPXbc=";
+    };
+  };
 
-    make all
-    make plugins
+  meta = {
+    maintainers = with lib.maintainers; [
+      womeier
+      _4ever2
+    ];
+    license = lib.licenses.mit;
+  };
 
-    runHook postBuild
-  '';
+  vo-checker = mkCoqDerivation {
+    pname = "metarocq-vo-checker";
+    owner = "MetaRocq";
+    repo = "vo-checker";
+    opam-name = "rocq-metarocq-vo-checker";
+    defaultVersion = "unstable-2026-12-12";
+    release."unstable-2026-12-12" = {
+      rev = "0034793c959e53458d4acc29efb513d66e9fa9cd";
+      hash = "sha256-nGLm7orvc9xFmDr2qRUT8sJq6L3L5oPcYHvl+H5esRE=";
+    };
+    useDune = true;
+    propagatedBuildInputs = [ metarocq'.safechecker ];
+    inherit meta;
+  };
 
-  installPhase = ''
-    runHook preInstall
+  mkPackage =
+    pname: description: args:
+    mkCoqDerivation (
+      {
+        inherit pname version defaultVersion;
+        owner = "CertiRocq";
+        repo = "certirocq";
+        opam-name = "rocq-${lib.toLower pname}";
+        release."unstable-2026-12-16" = {
+          rev = "77377b45d0470d6a1afd8a16cb2b7e88baf3e7f1";
+          hash = "sha256-GVjfQ8E6i3gEdbqEcEXHFueKFVkjGyQt7ZAIAbPdJWA=";
+        };
+        releaseRev = v: "v${v}";
+        useDune = true;
+        meta = meta // {
+          inherit description;
+        };
+      }
+      // args
+    );
 
-    OUTDIR=$out/lib/coq/${coq.coq-version}/user-contrib
+  core = mkPackage "CertiRocq" "Verified compiler for Rocq, optimized plugin and C runtime" {
+    propagatedBuildInputs = [
+      gmp
+      wasmcert'
+      compcert
+      ExtLib
+      metarocq'.erasure
+      metarocq'.safechecker
+    ];
+    # The plugin invokes clang when compiling generated C in downstream projects.
+    propagatedNativeBuildInputs = [ clang ];
+    passthru = {
+      inherit
+        vanilla
+        compiler
+        checker
+        cli
+        voreader-plugin
+        ;
+    };
+  };
 
-    DST=$OUTDIR/CertiRocq/Plugin/runtime make -C runtime install
-    COQLIBINSTALL=$OUTDIR make -C theories install
-    COQLIBINSTALL=$OUTDIR make -C libraries install
-    COQLIBINSTALL=$OUTDIR COQPLUGININSTALL=$OCAMLFIND_DESTDIR make -C plugin install
-    COQLIBINSTALL=$OUTDIR COQPLUGININSTALL=$OCAMLFIND_DESTDIR make -C cplugin install
+  vanilla = mkPackage "CertiRocq-vanilla" "CertiRocq plugin extracted without optimizations" {
+    propagatedBuildInputs = [ core ];
+  };
 
-    runHook postInstall
+  # Upstream's bootstrap rules track .vo files in a joint Dune workspace.
+  # In a split build these come from the installed packages via ROCQPATH.
+  useInstalledTheories = ''
+    sed -i -E '
+      /%\{read-lines:compiler_theories\}/d
+      /^ +%\{workspace_root\}\/theories\/.*\.vo$/d
+      s@-Q %\{workspace_root\}/[^ ]+ CertiRocq[.a-zA-Z]*@@g
+    ' bootstrap/{certirocqc,certirocqchk}/{,remap/}dune bootstrap/voreader/plugin/dune
   '';
 
-  meta = {
-    description = "CertiRocq";
-    maintainers = with maintainers; [
-      womeier
-      _4ever2
+  compiler = mkPackage "CertiRocqc" "Bootstrapped CertiRocq compiler" {
+    postPatch = useInstalledTheories;
+    propagatedBuildInputs = [ vanilla ];
+  };
+  checker = mkPackage "CertiRocqchk" "Bootstrapped CertiRocq checker" {
+    postPatch = useInstalledTheories;
+    propagatedBuildInputs = [ vanilla ];
+  };
+  cli = mkPackage "CertiRocq-cli" "Command-line interface to the CertiRocq compiler and checker" {
+    propagatedBuildInputs = [
+      compiler
+      checker
+    ];
+    buildInputs = [ coq.ocamlPackages.cmdliner ];
+    # The executable has no coq/user-contrib tree for mkCoqDerivation to relocate.
+    installPhase = ''
+      runHook preInstall
+      dune install --prefix=$out --libdir "$OCAMLFIND_DESTDIR" rocq-certirocq-cli
+      runHook postInstall
+    '';
+  };
+  voreader-plugin = mkPackage "voreader-plugin" "Verified Rocq .vo reader compiled by CertiRocq" {
+    postPatch = useInstalledTheories;
+    propagatedBuildInputs = [
+      cli
+      vo-checker
     ];
-    license = licenses.mit;
   };
-}
+in
+if version == "0.9.1+9.1" then
+  callPackage ./legacy.nix {
+    inherit version compcert wasmcert;
+  }
+else
+  core
diff --git a/pkgs/development/rocq-modules/CertiRocq/legacy.nix b/pkgs/development/rocq-modules/CertiRocq/legacy.nix
new file mode 100644
index 000000000000..074d63de89e6
--- /dev/null
+++ b/pkgs/development/rocq-modules/CertiRocq/legacy.nix
@@ -0,0 +1,105 @@
+# The last Makefile-based release, before the split into Dune packages.
+{
+  lib,
+  mkCoqDerivation,
+  coq,
+  wasmcert,
+  compcert,
+  metarocq-erasure-plugin,
+  metarocq-safechecker-plugin,
+  ExtLib,
+  version ? null,
+}:
+
+with lib;
+mkCoqDerivation {
+  pname = "CertiRocq";
+  owner = "CertiRocq";
+  repo = "certirocq";
+  opam-name = "rocq-certirocq";
+  mlPlugin = true;
+
+  inherit version;
+  defaultVersion =
+    let
+      case = coq: mr: wc: out: {
+        cases = [
+          coq
+          mr
+          wc
+        ];
+        inherit out;
+      };
+    in
+    lib.switch
+      [
+        coq.coq-version
+        metarocq-erasure-plugin.version
+        wasmcert.version
+      ]
+      [
+        (case "9.1" "1.5.1-9.1" "2.2.0" "0.9.1+9.1")
+      ]
+      null;
+  release = {
+    "0.9.1+9.1".hash = "sha256-YsweBaoq8+QG63e7Llp/4bHldAFnSQSyMumJkb+Bsp0=";
+  };
+  releaseRev = v: "v${v}";
+
+  propagatedBuildInputs = [
+    wasmcert
+    compcert
+    ExtLib
+    metarocq-erasure-plugin
+    metarocq-safechecker-plugin
+  ];
+
+  postPatch = ''
+    patchShebangs ./configure.sh
+    patchShebangs ./clean_extraction.sh
+    patchShebangs ./make_plugin.sh
+
+    # drop after  https://github.com/CertiRocq/certirocq/pull/162
+    substituteInPlace runtime/Makefile \
+      --replace-fail "gcc -I /opt/homebrew/include" '$(CC)'
+    substituteInPlace clean_extraction.sh \
+      --replace-fail "mv aST.ml AST.ml" "mv aST.ml AST.ml.tmp && mv AST.ml.tmp AST.ml" \
+      --replace-fail "mv aST.mli AST.mli" "mv aST.mli AST.mli.tmp && mv AST.mli.tmp AST.mli"
+  '';
+
+  configurePhase = ''
+    ./configure.sh local
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    make all
+    make plugins
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    OUTDIR=$out/lib/coq/${coq.coq-version}/user-contrib
+
+    DST=$OUTDIR/CertiRocq/Plugin/runtime make -C runtime install
+    COQLIBINSTALL=$OUTDIR make -C theories install
+    COQLIBINSTALL=$OUTDIR make -C libraries install
+    COQLIBINSTALL=$OUTDIR COQPLUGININSTALL=$OCAMLFIND_DESTDIR make -C plugin install
+    COQLIBINSTALL=$OUTDIR COQPLUGININSTALL=$OCAMLFIND_DESTDIR make -C cplugin install
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CertiRocq";
+    maintainers = with maintainers; [
+      womeier
+      _4ever2
+    ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index d1e693cbb84d..cac61e980dae 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -81,6 +81,11 @@ let
       ceres = callPackage ../development/rocq-modules/ceres { };
       ceres-bs = callPackage ../development/rocq-modules/ceres-bs { };
       CertiRocq = callPackage ../development/rocq-modules/CertiRocq { };
+      CertiRocq-vanilla = self.CertiRocq.vanilla;
+      CertiRocqc = self.CertiRocq.compiler;
+      CertiRocqchk = self.CertiRocq.checker;
+      CertiRocq-cli = self.CertiRocq.cli;
+      voreader-plugin = self.CertiRocq.voreader-plugin;
       Cheerios = callPackage ../development/rocq-modules/Cheerios { };
       coinduction = callPackage ../development/rocq-modules/coinduction { };
       CoLoR = callPackage ../development/rocq-modules/CoLoR (
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 4c9ad3cefe4b..f84c5b14fa17 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -79,6 +79,11 @@ let
       ceres = callPackage ../development/rocq-modules/ceres { };
       ceres-bs = callPackage ../development/rocq-modules/ceres-bs { };
       CertiRocq = callPackage ../development/rocq-modules/CertiRocq { };
+      CertiRocq-vanilla = self.CertiRocq.vanilla;
+      CertiRocqc = self.CertiRocq.compiler;
+      CertiRocqchk = self.CertiRocq.checker;
+      CertiRocq-cli = self.CertiRocq.cli;
+      voreader-plugin = self.CertiRocq.voreader-plugin;
       Cheerios = callPackage ../development/rocq-modules/Cheerios { };
       coinduction = callPackage ../development/rocq-modules/coinduction { };
       CoLoR = callPackage ../development/rocq-modules/CoLoR { };
