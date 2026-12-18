From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.CertiRocq: split the Dune build into subpackages
Date: Fri, 18 Dec 2026 10:27:58 +0000
Message-ID: <604141.patch.9e688ebf9aa8@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/9e688ebf9aa8f3a43a5ce28a2b15a42c17ed6dea
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the vanilla plugin, compiler, checker and CLI separately. Put the core theories first on Dune's load path and test the reader plugin as an integration test. Retain the Makefile build for 0.9.1+9.1.

Package vochecker and its voreader output, add a Dune-based MetaRocq snapshot and select WasmCert 2.2.2 for Rocq 9.1.

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 .../rocq-modules/CertiRocq/default.nix        | 212 +++++++++++-------
 .../rocq-modules/CertiRocq/legacy.nix         | 103 +++++++++
 .../rocq-modules/metarocq/default.nix         | 143 ++++++------
 .../rocq-modules/vochecker/default.nix        |  52 +++++
 .../rocq-modules/wasmcert/default.nix         |   2 +-
 pkgs/top-level/coq-packages.nix               |   7 +
 pkgs/top-level/rocq-packages.nix              |   7 +
 7 files changed, 386 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/development/rocq-modules/CertiRocq/legacy.nix
 create mode 100644 pkgs/development/rocq-modules/vochecker/default.nix

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 0863fd887e96..2da9f85d761f 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -1,30 +1,27 @@
 {
   lib,
-  mkCoqDerivation,
-  coq,
-  wasmcert,
+  callPackage,
+  mkRocqDerivation,
+  rocq-core,
+  clang,
+  gmp,
   compcert,
-  metarocq-erasure-plugin,
-  metarocq-safechecker-plugin,
+  wasmcert,
+  metarocq-unstable,
+  vochecker,
   ExtLib,
   version ? null,
 }:
 
-with lib;
-mkCoqDerivation {
-  pname = "CertiRocq";
-  owner = "CertiRocq";
+let
   repo = "certirocq";
-  opam-name = "rocq-certirocq";
-  mlPlugin = true;
-
-  inherit version;
+  owner = "CertiRocq";
   defaultVersion =
     let
-      case = coq: mr: wc: out: {
+      case = rocq: cc: wc: out: {
         cases = [
-          coq
-          mr
+          rocq
+          cc
           wc
         ];
         inherit out;
@@ -32,73 +29,136 @@ mkCoqDerivation {
     in
     lib.switch
       [
-        coq.coq-version
-        metarocq-erasure-plugin.version
+        rocq-core.rocq-version
+        compcert.version
         wasmcert.version
       ]
       [
-        (case "9.1" "1.5.1-9.1" "2.2.0" "0.9.1+9.1")
+        (case "9.1" "3.18" (lib.versions.isGe "2.2.2") "unstable-2026-12-18")
       ]
       null;
-  release = {
-    "0.9.1+9.1".hash = "sha256-YsweBaoq8+QG63e7Llp/4bHldAFnSQSyMumJkb+Bsp0=";
+
+  release."unstable-2026-12-18" = {
+    # Combine CertiRocq/certirocq#310 (split packages) and #314 (CompCert 3.18).
+    owner = "womeier";
+    rev = "82b2f08ca89b9da44a8ef316b8e62a085fe10380";
+    hash = "sha256-oNdxkCOipfRy4gTsWT5Ij1xm3Ykr641Q/Wcgenigy00=";
   };
   releaseRev = v: "v${v}";
 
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
-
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
-
-    make all
-    make plugins
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    OUTDIR=$out/lib/coq/${coq.coq-version}/user-contrib
-
-    DST=$OUTDIR/CertiRocq/Plugin/runtime make -C runtime install
-    COQLIBINSTALL=$OUTDIR make -C theories install
-    COQLIBINSTALL=$OUTDIR make -C libraries install
-    COQLIBINSTALL=$OUTDIR COQPLUGININSTALL=$OCAMLFIND_DESTDIR make -C plugin install
-    COQLIBINSTALL=$OUTDIR COQPLUGININSTALL=$OCAMLFIND_DESTDIR make -C cplugin install
+  # CertiRocq packages and their dependencies.
+  packages = {
+    core = {
+      pname = "CertiRocq";
+      description = "A Verified Compiler for Gallina, Written in Gallina";
+      deps = [ ];
+    };
+    vanilla = {
+      pname = "CertiRocq-vanilla";
+      description = "CertiRocq's plugin extracted without optimizations, used to bootstrap it";
+      deps = [ "core" ];
+    };
+    compiler = {
+      pname = "CertiRocqc";
+      description = "CertiRocq compiled with itself";
+      deps = [
+        "core"
+        "vanilla"
+      ];
+    };
+    checker = {
+      pname = "CertiRocqchk";
+      description = "MetaRocq's type checker compiled with CertiRocq";
+      deps = [
+        "core"
+        "vanilla"
+      ];
+    };
+    cli = {
+      pname = "CertiRocq-cli";
+      description = "The certirocq command: compile, check and evaluate Rocq definitions with the bootstrapped CertiRocq compiler and checker";
+      deps = [
+        "core"
+        "compiler"
+        "checker"
+      ];
+    };
+    voreader-plugin = {
+      pname = "voreader-plugin";
+      description = "The verified quoter of the certirocq command: the reader of .vo files, compiled by CertiRocq";
+      deps = [
+        "core"
+        "cli"
+      ];
+    };
+  };
 
-    runHook postInstall
-  '';
+  certirocq_ =
+    package:
+    let
+      inherit (packages.${package}) pname description deps;
+      # Dune resolves CertiRocq from the first matching directory, before plugins
+      # that install only subdirectories of the same namespace.
+      certirocq-deps = map certirocq_ deps;
+      opam-name = "rocq-${lib.toLower pname}";
+    in
+    mkRocqDerivation (
+      {
+        inherit
+          pname
+          version
+          defaultVersion
+          release
+          releaseRev
+          repo
+          owner
+          opam-name
+          ;
+        useDune = true;
+        propagatedBuildInputs =
+          certirocq-deps
+          ++ lib.optionals (package == "core") [
+            gmp
+            wasmcert
+            compcert
+            ExtLib
+            metarocq-unstable.erasure
+            metarocq-unstable.safechecker
+          ]
+          ++ lib.optional (package == "voreader-plugin") vochecker;
+        passthru =
+          lib.mapAttrs (name: _: certirocq_ name) (removeAttrs packages [ "voreader-plugin" ])
+          // lib.optionalAttrs (package == "core") {
+            tests.voreader-plugin = certirocq_ "voreader-plugin";
+          };
 
-  meta = {
-    description = "CertiRocq";
-    maintainers = with maintainers; [
-      womeier
-      _4ever2
-    ];
-    license = licenses.mit;
-  };
-}
+        meta = {
+          inherit description;
+          maintainers = with lib.maintainers; [
+            womeier
+            _4ever2
+          ];
+          license = lib.licenses.mit;
+        };
+      }
+      // lib.optionalAttrs (package == "core") {
+        # The plugin invokes clang when compiling generated C in downstream projects.
+        propagatedNativeBuildInputs = [ clang ];
+      }
+      // lib.optionalAttrs (package == "cli") {
+        buildInputs = [ rocq-core.ocamlPackages.cmdliner ];
+        # The executable has no coq/user-contrib tree for mkRocqDerivation to relocate.
+        installPhase = ''
+          runHook preInstall
+          dune install --prefix=$out --libdir "$OCAMLFIND_DESTDIR" ${opam-name}
+          runHook postInstall
+        '';
+      }
+    );
+in
+if version == "0.9.1+9.1" then
+  callPackage ./legacy.nix {
+    inherit compcert wasmcert;
+  }
+else
+  certirocq_ "core"
diff --git a/pkgs/development/rocq-modules/CertiRocq/legacy.nix b/pkgs/development/rocq-modules/CertiRocq/legacy.nix
new file mode 100644
index 000000000000..5d191f291851
--- /dev/null
+++ b/pkgs/development/rocq-modules/CertiRocq/legacy.nix
@@ -0,0 +1,103 @@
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
diff --git a/pkgs/development/rocq-modules/metarocq/default.nix b/pkgs/development/rocq-modules/metarocq/default.nix
index 008bd02f8958..37efb44ed2be 100644
--- a/pkgs/development/rocq-modules/metarocq/default.nix
+++ b/pkgs/development/rocq-modules/metarocq/default.nix
@@ -2,6 +2,7 @@
   lib,
   mkCoqDerivation,
   single ? false,
+  unstable ? false,
   coq,
   equations,
   ExtLib,
@@ -12,15 +13,20 @@
 let
   repo = "metarocq";
   owner = "MetaRocq";
+  # Temporary 9.1 snapshot for CertiRocq and vochecker until the next release.
+  snapshot = "unstable-2026-12-15";
   defaultVersion =
     let
       case = case: out: { inherit case out; };
     in
-    lib.switch coq.coq-version [
-      (case "9.2" "1.5.1-9.2")
-      (case "9.1" "1.5.1-9.1")
-      (case "9.0" "1.4-9.0.1")
-    ] null;
+    if unstable then
+      lib.switch coq.coq-version [ (case "9.1" snapshot) ] null
+    else
+      lib.switch coq.coq-version [
+        (case "9.2" "1.5.1-9.2")
+        (case "9.1" "1.5.1-9.1")
+        (case "9.0" "1.4-9.0.1")
+      ] null;
   release = {
     "1.4-9.0".hash = "sha256-5QecDAMkvgfDPZ7/jDfnOgcE+Eb1LTAozP7nz6nkuxg=";
     "1.4-9.0.1".hash = "sha256-zMUd2A6EG0LYK3L9ABQvS/Et4MDpSmf3Pxd9+IPNYkI=";
@@ -28,8 +34,13 @@ let
     "1.4.1-9.1".hash = "sha256-tzoAWX74lg7pArGVP11QBvDRKMvmGxXvrf3+1E3Y4DI=";
     "1.5.1-9.1".hash = "sha256-0iFnSzfbufn2XhJ8EPyWu3KIiHYwxfMVQa2KT6GSR7s=";
     "1.5.1-9.2".hash = "sha256-sinpbes0dEg2dGueu90ckY+qoyzeUS0uG6RrozHN86E=";
+    ${snapshot} = {
+      rev = "0c4d8c6be4b04337bc56d721eaeb44c0a689a8ab";
+      hash = "sha256-xH2BUExPEdfZqG5spVz40jvtNUuqzOTw6DZRuIoPXbc=";
+    };
   };
   releaseRev = v: "v${v}";
+  usesDune = v: v != null && (v == "dev" || v == snapshot || lib.versions.isGt "1.5.1-9.2" v);
 
   # list of core metarocq packages and their dependencies
   packages = {
@@ -70,6 +81,13 @@ let
 
   template-pcuic = metarocq_ "template-pcuic";
   template-rocq = metarocq_ "template";
+  commonInputs = [
+    equations
+    ExtLib
+    stdlib
+    coq.ocamlPackages.zarith
+    coq.ocamlPackages.stdlib-shims
+  ];
 
   metarocq_ =
     package:
@@ -102,16 +120,9 @@ let
           opam-name = "rocq-metarocq-" + package;
 
           mlPlugin = true;
-          propagatedBuildInputs = [
-            equations
-            ExtLib
-            stdlib
-            coq.ocamlPackages.zarith
-            coq.ocamlPackages.stdlib-shims
-          ]
-          ++ metarocq-deps;
+          propagatedBuildInputs = commonInputs ++ metarocq-deps;
 
-          useDuneifVersion = v: v != null && (v == "dev" || lib.versions.isGt "1.5.1-9.2" v);
+          useDuneifVersion = usesDune;
 
           meta = {
             homepage = "https://metarocq.github.io/";
@@ -125,59 +136,66 @@ let
       );
       patched-derivation1 = derivation.overrideAttrs (
         o:
-        lib.optionalAttrs
-          (o.version != null && o.version != "dev" && lib.versions.isLe "1.5.1-9.2" o.version)
-          {
-            patchPhase = ''
-              patchShebangs ./configure.sh
-              patchShebangs ./template-rocq/update_plugin.sh
-              patchShebangs ./template-rocq/gen-src/to-lower.sh
-              patchShebangs ./safechecker-plugin/clean_extraction.sh
-              patchShebangs ./erasure-plugin/clean_extraction.sh
-              echo "CAMLFLAGS+=-w -60 # Unused module" >> ./safechecker/Makefile.plugin.local
-              sed -i -e 's/mv $i $newi;/mv $i tmp; mv tmp $newi;/' ./template-rocq/gen-src/to-lower.sh ./safechecker-plugin/clean_extraction.sh ./erasure-plugin/clean_extraction.sh
+        lib.optionalAttrs (o.version != null && !usesDune o.version) {
+          patchPhase = ''
+            patchShebangs ./configure.sh
+            patchShebangs ./template-rocq/update_plugin.sh
+            patchShebangs ./template-rocq/gen-src/to-lower.sh
+            patchShebangs ./safechecker-plugin/clean_extraction.sh
+            patchShebangs ./erasure-plugin/clean_extraction.sh
+            echo "CAMLFLAGS+=-w -60 # Unused module" >> ./safechecker/Makefile.plugin.local
+            sed -i -e 's/mv $i $newi;/mv $i tmp; mv tmp $newi;/' ./template-rocq/gen-src/to-lower.sh ./safechecker-plugin/clean_extraction.sh ./erasure-plugin/clean_extraction.sh
+          '';
+          configurePhase =
+            lib.optionalString (package == "all") pkgallMake
+            + ''
+              touch ${pkgpath}/metarocq-config
+            ''
+            +
+              lib.optionalString
+                (lib.elem package [
+                  "erasure"
+                  "template-pcuic"
+                  "quotation"
+                  "safechecker-plugin"
+                  "erasure-plugin"
+                  "translations"
+                ])
+                ''
+                  echo  "-I ${template-rocq}/lib/coq/${coq.coq-version}/user-contrib/MetaRocq/Template/" > ${pkgpath}/metarocq-config
+                ''
+            + lib.optionalString (package == "single") ''
+              ./configure.sh local
             '';
-            configurePhase =
-              lib.optionalString (package == "all") pkgallMake
-              + ''
-                touch ${pkgpath}/metarocq-config
-              ''
-              +
-                lib.optionalString
-                  (lib.elem package [
-                    "erasure"
-                    "template-pcuic"
-                    "quotation"
-                    "safechecker-plugin"
-                    "erasure-plugin"
-                    "translations"
-                  ])
-                  ''
-                    echo  "-I ${template-rocq}/lib/coq/${coq.coq-version}/user-contrib/MetaRocq/Template/" > ${pkgpath}/metarocq-config
-                  ''
-              + lib.optionalString (package == "single") ''
-                ./configure.sh local
-              '';
-            preBuild = ''
-              cd ${pkgpath}
-            '';
-          }
+          preBuild = ''
+            cd ${pkgpath}
+          '';
+        }
       );
-      # plugins are now built as part of safechecker and erasure by the dune config
       patched-derivation2 = patched-derivation1.overrideAttrs (
         o:
-        lib.optionalAttrs
-          (
-            lib.elem package [
-              "safechecker"
-              "erasure"
-            ]
-            && o.version != null
-            && (o.version == "dev" || lib.versions.isGt "1.5.1-9.2" o.version)
-          )
+        if !usesDune o.version then
+          { }
+        else if package == "all" then
+          # rocq-metarocq.opam no longer includes quotation or separate plugin packages.
           {
-            propagatedBuildInputs = o.propagatedBuildInputs ++ [ template-pcuic ];
+            propagatedBuildInputs =
+              commonInputs
+              ++ map metarocq_ [
+                "safechecker"
+                "erasure"
+                "translations"
+              ];
           }
+        else
+          lib.optionalAttrs
+            (lib.elem package [
+              "safechecker"
+              "erasure"
+            ])
+            {
+              propagatedBuildInputs = o.propagatedBuildInputs ++ [ template-pcuic ];
+            }
       );
       patched-derivation3 = patched-derivation2.overrideAttrs (
         o:
@@ -188,8 +206,7 @@ let
               "erasure-plugin"
               "all"
             ]
-            && o.version != null
-            && (o.version == "dev" || lib.versions.isGt "1.5.1-9.2" o.version)
+            && usesDune o.version
           )
           {
             configurePhase = ''
diff --git a/pkgs/development/rocq-modules/vochecker/default.nix b/pkgs/development/rocq-modules/vochecker/default.nix
new file mode 100644
index 000000000000..055e44888f3e
--- /dev/null
+++ b/pkgs/development/rocq-modules/vochecker/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  mkRocqDerivation,
+  rocq-core,
+  metarocq-unstable,
+  version ? null,
+}:
+
+let
+  vochecker = mkRocqDerivation {
+    pname = "vochecker";
+    owner = "MetaRocq";
+    repo = "vo-checker";
+    opam-name = "rocq-metarocq-vo-checker";
+
+    inherit version;
+    defaultVersion = if rocq-core.rocq-version == "9.1" then "unstable-2026-12-12" else null;
+    release."unstable-2026-12-12" = {
+      rev = "0034793c959e53458d4acc29efb513d66e9fa9cd";
+      hash = "sha256-nGLm7orvc9xFmDr2qRUT8sJq6L3L5oPcYHvl+H5esRE=";
+    };
+
+    useDune = true;
+    propagatedBuildInputs = [ metarocq-unstable.safechecker ];
+
+    # Dune installs both executables from the same extraction.
+    outputs = [
+      "out"
+      "voreader"
+    ];
+    postInstall = ''
+      moveToOutput bin/voreader "$voreader"
+    '';
+
+    passthru.reader = vochecker.voreader // {
+      meta = vochecker.meta // {
+        mainProgram = "voreader";
+      };
+    };
+
+    meta = {
+      description = "Verified reader, writer and checker for Rocq .vo files";
+      mainProgram = "vochk";
+      maintainers = with lib.maintainers; [
+        womeier
+        cohencyril
+      ];
+      license = lib.licenses.mit;
+    };
+  };
+in
+vochecker
diff --git a/pkgs/development/rocq-modules/wasmcert/default.nix b/pkgs/development/rocq-modules/wasmcert/default.nix
index 5e291a93fbed..4ec2afb71eec 100644
--- a/pkgs/development/rocq-modules/wasmcert/default.nix
+++ b/pkgs/development/rocq-modules/wasmcert/default.nix
@@ -30,7 +30,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (lib.versions.range "9.2" "9.2") (lib.versions.range "2.4" "2.6") "2.2.2") # wasmcert 2.2.2 also supports Rocq 9.1 but would break CertiRocq
+        (case (lib.versions.range "9.1" "9.2") (lib.versions.range "2.4" "2.6") "2.2.2")
         (case (lib.versions.range "8.20" "9.1") (lib.versions.range "2.4" "2.5") "2.2.0")
       ]
       null;
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index d1e693cbb84d..3353bc20f482 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -81,6 +81,10 @@ let
       ceres = callPackage ../development/rocq-modules/ceres { };
       ceres-bs = callPackage ../development/rocq-modules/ceres-bs { };
       CertiRocq = callPackage ../development/rocq-modules/CertiRocq { };
+      CertiRocq-vanilla = self.CertiRocq.vanilla;
+      CertiRocqc = self.CertiRocq.compiler;
+      CertiRocqchk = self.CertiRocq.checker;
+      CertiRocq-cli = self.CertiRocq.cli;
       Cheerios = callPackage ../development/rocq-modules/Cheerios { };
       coinduction = callPackage ../development/rocq-modules/coinduction { };
       CoLoR = callPackage ../development/rocq-modules/CoLoR (
@@ -198,6 +202,7 @@ let
       metacoq-translations = self.metacoq.translations;
       metalib = callPackage ../development/rocq-modules/metalib { };
       metarocq = callPackage ../development/rocq-modules/metarocq { };
+      metarocq-unstable = self.metarocq.override { unstable = true; };
       metarocq-utils = self.metarocq.utils;
       metarocq-common = self.metarocq.common;
       metarocq-template = self.metarocq.template;
@@ -252,6 +257,8 @@ let
       Velisarios = callPackage ../development/rocq-modules/Velisarios { };
       Verdi = callPackage ../development/rocq-modules/Verdi { };
       verified-extraction = callPackage ../development/rocq-modules/verified-extraction { };
+      vochecker = callPackage ../development/rocq-modules/vochecker { };
+      voreader = self.vochecker.reader;
       Vpl = callPackage ../development/rocq-modules/Vpl { };
       VplTactic = callPackage ../development/rocq-modules/VplTactic { };
       vscoq-language-server = callPackage ../development/rocq-modules/vscoq-language-server { };
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 4c9ad3cefe4b..6229c41c46ef 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -79,6 +79,10 @@ let
       ceres = callPackage ../development/rocq-modules/ceres { };
       ceres-bs = callPackage ../development/rocq-modules/ceres-bs { };
       CertiRocq = callPackage ../development/rocq-modules/CertiRocq { };
+      CertiRocq-vanilla = self.CertiRocq.vanilla;
+      CertiRocqc = self.CertiRocq.compiler;
+      CertiRocqchk = self.CertiRocq.checker;
+      CertiRocq-cli = self.CertiRocq.cli;
       Cheerios = callPackage ../development/rocq-modules/Cheerios { };
       coinduction = callPackage ../development/rocq-modules/coinduction { };
       CoLoR = callPackage ../development/rocq-modules/CoLoR { };
@@ -190,6 +194,7 @@ let
       metacoq-translations = self.metacoq.translations;
       metalib = callPackage ../development/rocq-modules/metalib { };
       metarocq = callPackage ../development/rocq-modules/metarocq { };
+      metarocq-unstable = self.metarocq.override { unstable = true; };
       metarocq-utils = self.metarocq.utils;
       metarocq-common = self.metarocq.common;
       metarocq-template = self.metarocq.template;
@@ -251,6 +256,8 @@ let
       Velisarios = callPackage ../development/rocq-modules/Velisarios { };
       Verdi = callPackage ../development/rocq-modules/Verdi { };
       verified-extraction = callPackage ../development/rocq-modules/verified-extraction { };
+      vochecker = callPackage ../development/rocq-modules/vochecker { };
+      voreader = self.vochecker.reader;
       Vpl = callPackage ../development/rocq-modules/Vpl { };
       VplTactic = callPackage ../development/rocq-modules/VplTactic { };
       vsrocq-language-server = callPackage ../development/rocq-modules/vsrocq-language-server { };
