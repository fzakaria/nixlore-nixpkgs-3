From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnat1{3,4,5,6}Packages: 25.0.0 -> 26.0.0
Date: Wed, 28 Oct 2026 03:19:32 +0000
Message-ID: <579911.patch.4d55a1ffd1c2@nixpkgs.nixlore.dev>
In-Reply-To: <579911@nixpkgs.nixlore.dev>
References: <579911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579911/commits/4d55a1ffd1c2e012b058b1007400b3147b6f78fb
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix gnatprove builds by pinning gpr2 versions
---
 .../ada-modules/gnatcoll/bindings.nix         |  36 +++--
 .../development/ada-modules/gnatcoll/core.nix |  20 +--
 pkgs/development/ada-modules/gnatcoll/db.nix  |   6 +-
 .../gnatprove/0001-fix-install-fsf-16.patch   |  42 ++++++
 .../ada-modules/gnatprove/default.nix         | 138 ++++++++++++++----
 pkgs/development/ada-modules/gpr2/default.nix |  37 +++--
 .../development/ada-modules/gprbuild/boot.nix | 106 +++++++-------
 .../ada-modules/gprbuild/default.nix          |   1 +
 .../ada-modules/sarif-ada/default.nix         | 109 ++++++++++++++
 .../ada-modules/vss-extra/default.nix         |  61 ++++++++
 .../ada-modules/vss-text/default.nix          |  65 +++++++++
 .../ada-modules/xmlada/default.nix            |  14 +-
 pkgs/top-level/ada-packages.nix               |  24 +--
 13 files changed, 524 insertions(+), 135 deletions(-)
 create mode 100644 pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-16.patch
 create mode 100644 pkgs/development/ada-modules/sarif-ada/default.nix
 create mode 100644 pkgs/development/ada-modules/vss-extra/default.nix
 create mode 100644 pkgs/development/ada-modules/vss-text/default.nix

diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
index 2d5d34e3da57..40b570d3ac3f 100644
--- a/pkgs/development/ada-modules/gnatcoll/bindings.nix
+++ b/pkgs/development/ada-modules/gnatcoll/bindings.nix
@@ -14,6 +14,7 @@
   zlib,
   python3,
   ncurses,
+  enableShared ? !stdenvNoCC.hostPlatform.isStatic,
 }:
 
 let
@@ -34,15 +35,15 @@ let
   };
 in
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gnatcoll-${component}";
-  version = "25.0.0";
+  version = "26.0.0";
 
   src = fetchFromGitHub {
     owner = "AdaCore";
     repo = "gnatcoll-bindings";
-    rev = "v${version}";
-    sha256 = "0ayc7zvv8w90v0xzhrjk2x88zrsk62xxcm27ya9crlp6affn5idk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7XC/oA2/Z4ytmN3/36vUbYOKHQyinbM8AAINrgitJYY=";
   };
 
   nativeBuildInputs = [
@@ -59,22 +60,35 @@ stdenvNoCC.mkDerivation rec {
   ]
   ++ libsFor."${component}" or [ ];
 
-  # explicit flag for GPL acceptance because upstream
-  # allows a gcc runtime exception for all bindings
-  # except for readline (since it is GPL w/o exceptions)
-  buildFlags = lib.optionals (component == "readline") [
+  makeFlags = [
+    "--prefix"
+    (placeholder "out")
+  ]
+  ++ lib.optionals (!enableShared) [
+    "--library-types"
+    "static"
+  ];
+
+  buildFlags = [
+    "--target"
+    stdenvNoCC.hostPlatform.config
+  ]
+  ++ lib.optionals (component == "readline") [
+    # explicit flag for GPL acceptance because upstream
+    # allows a gcc runtime exception for all bindings
+    # except for readline (since it is GPL w/o exceptions)
     "--accept-gpl"
   ];
 
   buildPhase = ''
     runHook preBuild
-    ${python3.interpreter} ${component}/setup.py build --prefix $out $buildFlags
+    ${python3.interpreter} ${component}/setup.py build $makeFlags --jobs $NIX_BUILD_CORES $buildFlags
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    ${python3.interpreter} ${component}/setup.py install --prefix $out
+    ${python3.interpreter} ${component}/setup.py install $makeFlags
     runHook postInstall
   '';
 
@@ -85,4 +99,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.sternenseemann ];
   };
-}
+})
diff --git a/pkgs/development/ada-modules/gnatcoll/core.nix b/pkgs/development/ada-modules/gnatcoll/core.nix
index 86ef32a21910..717bb9b1b706 100644
--- a/pkgs/development/ada-modules/gnatcoll/core.nix
+++ b/pkgs/development/ada-modules/gnatcoll/core.nix
@@ -4,7 +4,6 @@
   gnat,
   gprbuild,
   fetchFromGitHub,
-  fetchpatch2,
   which,
   python3,
   rsync,
@@ -18,26 +17,17 @@
 # gnatcoll-projects depends on gnatcoll-core
 assert enableGnatcollProjects -> enableGnatcollCore;
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gnatcoll-core";
-  version = "25.0.0";
+  version = "26.0.0";
 
   src = fetchFromGitHub {
     owner = "AdaCore";
     repo = "gnatcoll-core";
-    rev = "v${version}";
-    sha256 = "1srnh7vhs46c2zy4hcy4pg0a0prghfzlpv7c82k0jan384yz1g6g";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oTFUdcx14TavJ2kxBEbfZVWvKEurcOpd5U7n1QZ+fZI=";
   };
 
-  patches = [
-    # Fix compilation with GNAT 16
-    (fetchpatch2 {
-      name = "gnatcoll-core-gnat-16.patch";
-      url = "https://github.com/AdaCore/gnatcoll-core/commit/b266466e0a05b30615ec43d72782c345470455b9.patch?full_index=1";
-      hash = "sha256-rG0D1y2dbXA2M2Arnto+f7iAhg3yCfTPDbDRN+pMJKQ=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs */*.gpr.py
   '';
@@ -85,4 +75,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ lib.maintainers.sternenseemann ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/development/ada-modules/gnatcoll/db.nix b/pkgs/development/ada-modules/gnatcoll/db.nix
index 3048f4448097..3222e15739e0 100644
--- a/pkgs/development/ada-modules/gnatcoll/db.nix
+++ b/pkgs/development/ada-modules/gnatcoll/db.nix
@@ -50,7 +50,7 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "25.0.0";
+  version = "26.0.0";
   # executables don't adhere to the string gnatcoll-* scheme
   pname =
     if onlyExecutable then
@@ -61,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "AdaCore";
     repo = "gnatcoll-db";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0q35ii0aa4hh59v768l5cilg1b30a4ckcvlbfy0lkcbp3rcfnbz3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XkJLD2t7LelfDxZKEPCK1xkG19CSd8OnN3jOfdbfekg=";
   };
 
   # Link executables dynamically unless specified by the platform,
diff --git a/pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-16.patch b/pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-16.patch
new file mode 100644
index 000000000000..cbf89218a7d8
--- /dev/null
+++ b/pkgs/development/ada-modules/gnatprove/0001-fix-install-fsf-16.patch
@@ -0,0 +1,42 @@
+From 8a65c41a15b0c6bec4fe660d0e3711eb13bc4821 Mon Sep 17 00:00:00 2001
+From: sempiternal-aurora
+ <78790545+sempiternal-aurora@users.noreply.github.com>
+Date: Wed, 27 May 2026 17:28:21 +1000
+Subject: [PATCH] fix install
+
+---
+ Makefile | 18 +++++++++---------
+ 1 file changed, 9 insertions(+), 9 deletions(-)
+
+diff --git a/Makefile b/Makefile
+index 4ec7f693fc..088c60e9f3 100644
+--- a/Makefile
++++ b/Makefile
+@@ -108,15 +108,15 @@ install:
+ 	$(CP) share/spark/theories/*mlw $(THEORIESDIR)
+ 	$(CP) share/spark/runtimes/README $(RUNTIMESDIR)
+ 	@echo "Generate Coq files by preprocessing context files:"
+-	$(MAKE) -C include generate
+-	$(CP) include/src/*.ad? $(INCLUDEDIR)
+-	mkdir -p $(INCLUDEDIR)/full
+-	mkdir -p $(INCLUDEDIR)/light
+-	$(CP) include/src/full/*.ad? $(INCLUDEDIR)/full
+-	$(CP) include/src/light/*.ad? $(INCLUDEDIR)/light
+-	$(CP) include/*.gpr $(LIBDIR)
+-	$(CP) include/*.gpr.templ $(LIBDIR)
+-	$(CP) include/proof $(LIBDIR)
++	# $(MAKE) -C include generate
++	# $(CP) include/src/*.ad? $(INCLUDEDIR)
++	# mkdir -p $(INCLUDEDIR)/full
++	# mkdir -p $(INCLUDEDIR)/light
++	# $(CP) include/src/full/*.ad? $(INCLUDEDIR)/full
++	# $(CP) include/src/light/*.ad? $(INCLUDEDIR)/light
++	# $(CP) include/*.gpr $(LIBDIR)
++	# $(CP) include/*.gpr.templ $(LIBDIR)
++	# $(CP) include/proof $(LIBDIR)
+ 
+ doc: $(DOC)
+ 
+-- 
+2.54.0
+
diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
index 1710885326cc..ad583b2bb027 100644
--- a/pkgs/development/ada-modules/gnatprove/default.nix
+++ b/pkgs/development/ada-modules/gnatprove/default.nix
@@ -1,11 +1,16 @@
 {
   stdenvNoCC,
   lib,
+  fetchurl,
   fetchFromGitHub,
   clang,
   gnat,
   gnatcoll-core,
+  gnatcoll-gmp,
+  gnatcoll-iconv,
   gprbuild,
+  sarif-ada,
+  vss-extra,
   python3,
   ocamlPackages,
   makeWrapper,
@@ -15,20 +20,91 @@ let
   gnat_version = lib.versions.major gnat.version;
 
   # gnatprove fsf-14 requires gpr2 from a special branch
-  gpr2_24_2_next =
+  gpr2_24_2_next = gpr2.overrideAttrs (
+    final: _: {
+      version = "24.2.0-next";
+      src = fetchFromGitHub {
+        owner = "AdaCore";
+        repo = "gpr";
+        tag = "v${final.version}";
+        hash = "sha256-Tp+N9VLKjVWs1VRPYE0mQY3rl4E5iGb8xDoNatEYBg4=";
+      };
+      patches = [ ];
+    }
+  );
+
+  # gnatprove fsf-15 requires gnatcoll/gpr2 version 25.0.0
+  gnatcoll-core_25 = gnatcoll-core.overrideAttrs (
+    final: _: {
+      version = "25.0.0";
+
+      src = fetchFromGitHub {
+        owner = "AdaCore";
+        repo = "gnatcoll-core";
+        tag = "v${final.version}";
+        hash = "sha256-z7zwPUHDKgmmQOzsS7+DL1+gwLvEM0j8F8wQDfeBNus=";
+      };
+    }
+  );
+  gnatcoll-iconv_25 =
+    (gnatcoll-iconv.override {
+      gnatcoll-core = gnatcoll-core_25;
+    }).overrideAttrs
+      (
+        final: _: {
+          version = "25.0.0";
+
+          src = fetchFromGitHub {
+            owner = "AdaCore";
+            repo = "gnatcoll-bindings";
+            tag = "v${final.version}";
+            hash = "sha256-s8VinVPm0syS8kdU1rswU+ePUBdTZvg72CBxtPc/zCs=";
+          };
+        }
+      );
+  gnatcoll-gmp_25 =
+    (gnatcoll-gmp.override {
+      gnatcoll-core = gnatcoll-core_25;
+    }).overrideAttrs
+      (
+        final: _: {
+          version = "25.0.0";
+
+          src = fetchFromGitHub {
+            owner = "AdaCore";
+            repo = "gnatcoll-bindings";
+            tag = "v${final.version}";
+            hash = "sha256-s8VinVPm0syS8kdU1rswU+ePUBdTZvg72CBxtPc/zCs=";
+          };
+        }
+      );
+  gpr2_25 =
     (gpr2.override {
-      # pregenerated kb db is not included
-      gpr2kbdir = "${gprbuild}/share/gprconfig";
+      # Comes with a pre-generated kb config
+      gpr2kbdir = null;
+      gnatcoll-core = gnatcoll-core_25;
+      gnatcoll-iconv = gnatcoll-iconv_25;
+      gnatcoll-gmp = gnatcoll-gmp_25;
     }).overrideAttrs
-      (old: rec {
-        version = "24.2.0-next";
-        src = fetchFromGitHub {
-          owner = "AdaCore";
-          repo = "gpr";
-          rev = "v${version}";
-          hash = "sha256-Tp+N9VLKjVWs1VRPYE0mQY3rl4E5iGb8xDoNatEYBg4=";
-        };
-      });
+      (
+        final: _: {
+          version = "25.0.0";
+          src = fetchurl {
+            url = "https://github.com/AdaCore/gpr/releases/download/v25.0.0/gpr2-with-gprconfig_kb-25.0.tgz";
+            hash = "sha256-bhOJvAALpbZUbxer370M2h7vbJby3gOOJdwuWERe3rY=";
+          };
+          patches = [ ];
+        }
+      );
+
+  gpr2' =
+    {
+      "14" = gpr2_24_2_next;
+      "15" = gpr2_25;
+      "16" = gpr2;
+    }
+    ."${gnat_version}" or null;
+  gnatcoll-core' = if gnat_version == "15" then gnatcoll-core_25 else gnatcoll-core;
 
   # TODO:
   # Build why3 (github.com/AdaCore/why3) as separate package and not as submodule.
@@ -44,13 +120,6 @@ let
     };
 
   spark2014 = {
-    "12" = {
-      src = fetchSpark2014 {
-        rev = "ab34e07080a769b63beacc141707b5885c49d375"; # branch fsf-12
-        hash = "sha256-7pe3eWitpxmqzjW6qEIEuN0qr2IR+kJ7Ssc9pTBcCD8=";
-      };
-      commit_date = "2022-05-25";
-    };
     "13" = {
       src = fetchSpark2014 {
         rev = "12db22e854defa9d1c993ef904af1e72330a68ca"; # branch fsf-13
@@ -84,7 +153,7 @@ let
     };
     "15" = {
       src = fetchSpark2014 {
-        rev = "22bf1510e0829ba74f9d8d686badb65c7365ee91";
+        rev = "22bf1510e0829ba74f9d8d686badb65c7365ee91"; # branch fsf-15
         hash = "sha256-KjAWMgMT3Tp/s/DQ20ZZajty9Zrv8aPFocwgv5LkjSw=";
       };
       patches = [
@@ -96,6 +165,20 @@ let
       ];
       commit_date = "2025-06-10";
     };
+    "16" = {
+      src = fetchSpark2014 {
+        rev = "42554fc241fcd1fdf08d3a2feccb3f86912acbc0"; # branch fsf-16
+        hash = "sha256-3dkEVrgBu5ks4O/08DEaVfbeQ9qaDo2DJA9mH1XnI+0=";
+      };
+      patches = [
+        # Disable Coq related targets which are missing in the fsf-16 branch
+        ./0001-fix-install-fsf-16.patch
+
+        # Suppress warnings on aarch64: https://github.com/AdaCore/spark2014/issues/54
+        ./0002-mute-aarch64-warnings.patch
+      ];
+      commit_date = "2026-01-05";
+    };
   };
 
   thisSpark =
@@ -105,7 +188,7 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "gnatprove";
-  version = "fsf-${gnat_version}_${thisSpark.commit_date}";
+  version = "${gnat_version}-fsf-${thisSpark.commit_date}";
 
   src = thisSpark.src;
 
@@ -125,7 +208,8 @@ stdenvNoCC.mkDerivation {
   ++ lib.optional stdenvNoCC.targetPlatform.isDarwin clang;
 
   buildInputs = [
-    gnatcoll-core
+    gnatcoll-core'
+    gpr2'
   ]
   ++ (with ocamlPackages; [
     ocamlgraph
@@ -139,12 +223,10 @@ stdenvNoCC.mkDerivation {
     sexplib
     yojson_2
   ])
-  ++ (lib.optionals (gnat_version == "14") [
-    gpr2_24_2_next
-  ])
-  ++ (lib.optionals (gnat_version == "15") [
-    gpr2
-  ]);
+  ++ lib.optionals (lib.versionAtLeast gnat.version "16") [
+    sarif-ada
+    vss-extra
+  ];
 
   propagatedBuildInputs = [
     gprbuild
diff --git a/pkgs/development/ada-modules/gpr2/default.nix b/pkgs/development/ada-modules/gpr2/default.nix
index 781b603d0ebd..bf52e028f521 100644
--- a/pkgs/development/ada-modules/gpr2/default.nix
+++ b/pkgs/development/ada-modules/gpr2/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   gprbuild,
   which,
   gnat,
@@ -9,18 +9,21 @@
   gnatcoll-core,
   gnatcoll-iconv,
   gnatcoll-gmp,
+  fetchpatch2,
   enableShared ? !stdenv.hostPlatform.isStatic,
   # kb database source, if null assume it is pregenerated
-  gpr2kbdir ? null,
+  gpr2kbdir ? "${gprbuild}/share/gprconfig",
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gpr2";
-  version = "25.0.0";
+  version = "26.0.0";
 
-  src = fetchurl {
-    url = "https://github.com/AdaCore/gpr/releases/download/v${version}/gpr2-with-gprconfig_kb-${lib.versions.majorMinor version}.tgz";
-    sha512 = "70fe0fcf541f6d3d90a34cab1638bbc0283dcd765c000406e0cfb73bae1817b30ddfe73f3672247a97c6b6bfc41900bc96a4440ca0c660f9c2f7b9d3cc8f8dcf";
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "gpr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HoD0TuhOinPGYB7gnLtJ0Zonz4RK4HA3IoOFe5NxfUE=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +42,20 @@ stdenv.mkDerivation rec {
     "GPR2KBDIR=${gpr2kbdir}"
   ];
 
+  patches = [
+    # gpr2-log.ads:140:09: error: completion of nonlimited type cannot be limited
+    # gpr2-log.ads:140:09: error: component "Ref" of type "Reference_Type" has limited type
+    (fetchpatch2 {
+      url = "https://github.com/AdaCore/gpr/commit/43bb629645c3f558bbba5e3cf4b5902dddae3a6a.patch?full_index=1";
+      hash = "sha256-EeqlHLoQEQdEnbre38UHxBgsfSUNksXnU3oOtBKw5Ek=";
+    })
+    # gpr2-tree_internal.adb:1926:18: error: actual for aliased formal "Container" has wrong accessibility in return (RM 6.4.1(6.4))
+    (fetchpatch2 {
+      url = "https://github.com/AdaCore/gpr/commit/12c649aa4d4c4e334b8271ac619500532aaeb21f.patch?full_index=1";
+      hash = "sha256-jp8VZGgyiVeJZTpdeAnHf2VrCc58/MMYfyjiOSaMx6w=";
+    })
+  ];
+
   configurePhase = ''
     runHook preConfigure
     make setup "''${makeFlagsArray[@]}" $makeFlags
@@ -62,12 +79,10 @@ stdenv.mkDerivation rec {
     description = "Framework for analyzing the GNAT Project (GPR) files";
     homepage = "https://github.com/AdaCore/gpr";
     license = with lib.licenses; [
-      asl20
+      llvm-exception
       gpl3Only
     ];
     maintainers = with lib.maintainers; [ heijligen ];
     platforms = lib.platforms.all;
-    # TODO(@sternenseemann): investigate failure with gnat 13
-    broken = lib.versionOlder gnat.version "14";
   };
-}
+})
diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
index ff7b5a17c708..d9796db66bd6 100644
--- a/pkgs/development/ada-modules/gprbuild/boot.nix
+++ b/pkgs/development/ada-modules/gprbuild/boot.nix
@@ -9,49 +9,15 @@
   xmlada, # for src
 }:
 
-let
-  version = "25.0.0";
-
-  gprconfig_kb = applyPatches {
-    src = fetchFromGitHub {
-      owner = "AdaCore";
-      repo = "gprconfig_kb";
-      tag = "v${version}";
-      hash = "sha256-Oax3Aq+XHiMd823jtVUy43j4Sk7jVfD4cueDCLC0oSc=";
-    };
-
-    patches = [
-      ./gprconfig_kb-darwin.patch
-    ];
-
-    postPatch = ''
-      # Install custom compiler description which can detect nixpkgs'
-      # GNAT wrapper as a proper Ada compiler. The default compiler
-      # description expects the runtime library to be installed in
-      # the same prefix which isn't the case for nixpkgs. As a
-      # result, it would detect the unwrapped GNAT as a proper
-      # compiler which is unable to produce working binaries.
-      #
-      # Our compiler description is very similar to the upstream
-      # GNAT description except that we use a symlink in $out/nix-support
-      # created by the cc-wrapper to find the associated runtime
-      # libraries and use gnatmake instead of gnatls to find GNAT's
-      # bin directory.
-
-      install -m644 ${./nixpkgs-gnat.xml} db/nixpkgs-gnat.xml
-    '';
-  };
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gprbuild-boot";
-  inherit version;
+  version = "26.0.0";
 
   src = fetchFromGitHub {
-    name = "gprbuild-${version}";
     owner = "AdaCore";
     repo = "gprbuild";
-    rev = "v${version}";
-    hash = "sha256-XEluJGBEWAixHg3NeL78sJqv9pooaDqEQO+vggGrGtc=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-j9UQw275cfCkYdmDyc4g2LuFSrqXmWGV66AaykctKSA=";
   };
 
   nativeBuildInputs = [
@@ -59,19 +25,21 @@ stdenv.mkDerivation {
     which
   ];
 
-  # Fix compilation with GNAT 16
-  patches = lib.optionals (lib.versionAtLeast gnat.version "16") [
-    # gpr-compilation-process.adb:44:29: error: operator for type "String" is not declared in "Env_Maps"
-    (fetchpatch2 {
-      url = "https://github.com/AdaCore/gprbuild/commit/6421e350274b3018a26bd058b1c90d033b053f71.patch?full_index=1";
-      hash = "sha256-u9bmr8abmthlyHoeqW5nS2CnaxXmbx6WVwhemxVtw+0=";
-    })
-    # gpr-compilation-protocol.adb:981:13: error: "time_t" is undefined
-    (fetchpatch2 {
-      url = "https://github.com/AdaCore/gprbuild/commit/6b6be939d69d534beb7faca17664d7a1ffa9c81e.patch?full_index=1";
-      hash = "sha256-YUjBvA4bBsrCB46o5WVHOZR6qOf2bkMg+A9qlystDbc=";
-    })
-  ];
+  patches =
+    lib.optionals (lib.versionOlder gnat.version "15") [
+      # gpr-compilation-protocol.adb:982:27: error: "To_Unix_Time_64" not declared in "Conversions"
+      (fetchpatch2 {
+        url = "https://github.com/AdaCore/gprbuild/commit/5c89819c8d84ca4a75663d3720185f5ed2d8fae6.patch?full_index=1";
+        hash = "sha256-sZ+XfU9DDzRBVY/QYDWZS1xuR9BF2pa+QvoHHi5/IY4=";
+      })
+    ]
+    ++ lib.optionals (lib.versionAtLeast gnat.version "16") [
+      # gpr-compilation-process.adb:44:29: error: operator for type "String" is not declared in "Env_Maps"
+      (fetchpatch2 {
+        url = "https://github.com/AdaCore/gprbuild/commit/6421e350274b3018a26bd058b1c90d033b053f71.patch?full_index=1";
+        hash = "sha256-u9bmr8abmthlyHoeqW5nS2CnaxXmbx6WVwhemxVtw+0=";
+      })
+    ];
 
   postPatch = ''
     # The Makefile uses gprbuild to build gprbuild which
@@ -106,12 +74,44 @@ stdenv.mkDerivation {
 
     ./bootstrap.sh \
       --with-xmlada=${xmlada.src} \
-      --with-kb=${gprconfig_kb} \
+      --with-kb=${finalAttrs.passthru.gprconfig_kb} \
       --prefix=$out
 
     runHook postInstall
   '';
 
+  passthru = {
+    gprconfig_kb = applyPatches {
+      src = fetchFromGitHub {
+        owner = "AdaCore";
+        repo = "gprconfig_kb";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-Ugzn03z93ZoRRkgq3XSeIsvCb2IKh2WWj7TWzqTos70=";
+      };
+
+      patches = [
+        ./gprconfig_kb-darwin.patch
+      ];
+
+      postPatch = ''
+        # Install custom compiler description which can detect nixpkgs'
+        # GNAT wrapper as a proper Ada compiler. The default compiler
+        # description expects the runtime library to be installed in
+        # the same prefix which isn't the case for nixpkgs. As a
+        # result, it would detect the unwrapped GNAT as a proper
+        # compiler which is unable to produce working binaries.
+        #
+        # Our compiler description is very similar to the upstream
+        # GNAT description except that we use a symlink in $out/nix-support
+        # created by the cc-wrapper to find the associated runtime
+        # libraries and use gnatmake instead of gnatls to find GNAT's
+        # bin directory.
+
+        install -m644 ${./nixpkgs-gnat.xml} db/nixpkgs-gnat.xml
+      '';
+    };
+  };
+
   meta = {
     description = "Multi-language extensible build tool";
     homepage = "https://github.com/AdaCore/gprbuild";
@@ -119,4 +119,4 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.sternenseemann ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/development/ada-modules/gprbuild/default.nix b/pkgs/development/ada-modules/gprbuild/default.nix
index cf9df1247d6a..88af8c99ab0e 100644
--- a/pkgs/development/ada-modules/gprbuild/default.nix
+++ b/pkgs/development/ada-modules/gprbuild/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation {
     src
     setupHooks
     meta
+    passthru
     ;
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ada-modules/sarif-ada/default.nix b/pkgs/development/ada-modules/sarif-ada/default.nix
new file mode 100644
index 000000000000..b96dc21eed36
--- /dev/null
+++ b/pkgs/development/ada-modules/sarif-ada/default.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gprbuild,
+  gnat,
+  vss-extra,
+  vss-text,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sarif-ada";
+  version = "26.0.0-unstable-2025-10-21";
+
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "sarif-ada";
+    rev = "7201a4b1993cafe9c3c44eeb07be81ae3bdd9342";
+    hash = "sha256-0p3d4hZ8OFyQIMFAPjEWAd6mAOaRKwiefwqUkWyx950=";
+  };
+
+  nativeBuildInputs = [
+    gnat
+    gprbuild
+  ];
+
+  propagatedBuildInputs = [
+    vss-extra
+    vss-text
+  ];
+
+  env = {
+    PREFIX = placeholder "out";
+    GPRDIR = "${finalAttrs.env.PREFIX}/share/gpr";
+    LIBDIR = "${finalAttrs.env.PREFIX}/lib";
+    BINDIR = "${finalAttrs.env.PREFIX}/bin";
+    INSTALL_PROJECT_DIR = finalAttrs.env.GPRDIR;
+    INSTALL_INCLUDE_DIR = "${finalAttrs.env.PREFIX}/include/sarif_ada";
+    INSTALL_EXEC_DIR = finalAttrs.env.BINDIR;
+    INSTALL_LIBRARY_DIR = finalAttrs.env.LIBDIR;
+    INSTALL_ALI_DIR = "${finalAttrs.env.INSTALL_LIBRARY_DIR}/sarif_ada";
+  };
+
+  # Based on the vss-text makefile
+  # Use this over the built in makefile to allow building shared libraries
+  buildPhase = ''
+    runHook preBuild
+
+    gprbuild -p -j$NIX_BUILD_CORES $GPRFLAGS -XSARIF_BUILD_PROFILE=release \
+      -XSARIF_ADA_LIBRARY_TYPE=static -XVSS_LIBRARY_TYPE=static sarif_ada.gpr
+    gprbuild -p -j$NIX_BUILD_CORES $GPRFLAGS -XSARIF_BUILD_PROFILE=validation \
+      -XSARIF_ADA_LIBRARY_TYPE=static -XVSS_LIBRARY_TYPE=static sarif_ada.gpr
+  ''
+  + lib.optionalString enableShared ''
+    gprbuild -p -j$NIX_BUILD_CORES $GPRFLAGS -XSARIF_BUILD_PROFILE=release \
+      -XSARIF_ADA_LIBRARY_TYPE=static-pic -XVSS_LIBRARY_TYPE=static-pic sarif_ada.gpr
+    gprbuild -p -j$NIX_BUILD_CORES $GPRFLAGS -XSARIF_BUILD_PROFILE=validation \
+      -XSARIF_ADA_LIBRARY_TYPE=static-pic -XVSS_LIBRARY_TYPE=static-pic sarif_ada.gpr
+    gprbuild -p -j$NIX_BUILD_CORES $GPRFLAGS -XSARIF_BUILD_PROFILE=release \
+      -XSARIF_ADA_LIBRARY_TYPE=relocatable -XVSS_LIBRARY_TYPE=relocatable sarif_ada.gpr
+    gprbuild -p -j$NIX_BUILD_CORES $GPRFLAGS -XSARIF_BUILD_PROFILE=validation \
+      -XSARIF_ADA_LIBRARY_TYPE=relocatable -XVSS_LIBRARY_TYPE=relocatable sarif_ada.gpr
+  ''
+  + ''
+
+    runHook postBuild
+  '';
+
+  # Makefile has no install target
+  installPhase = ''
+    runHook preInstall
+
+    gprinstall $GPRFLAGS -XSARIF_BUILD_PROFILE=release \
+      -XSARIF_ADA_LIBRARY_TYPE=static -XVSS_LIBRARY_TYPE=static --build-name=static \
+      --build-var=LIBRARY_TYPE --build-var=SARIF_ADA_LIBRARY_TYPE \
+      --prefix=$PREFIX --exec-subdir=$INSTALL_EXEC_DIR \
+      --lib-subdir=$INSTALL_ALI_DIR/static --project-subdir=$INSTALL_PROJECT_DIR \
+      --link-lib-subdir=$INSTALL_LIBRARY_DIR --sources-subdir=$INSTALL_INCLUDE_DIR \
+      -f -p -P sarif_ada.gpr --install-name=sarif_ada
+  ''
+  + lib.optionalString enableShared ''
+    gprinstall $GPRFLAGS -XSARIF_BUILD_PROFILE=release \
+      -XSARIF_ADA_LIBRARY_TYPE=static-pic -XVSS_LIBRARY_TYPE=static-pic --build-name=static-pic \
+      --build-var=LIBRARY_TYPE --build-var=SARIF_ADA_LIBRARY_TYPE \
+      --prefix=$PREFIX --exec-subdir=$INSTALL_EXEC_DIR \
+      --lib-subdir=$INSTALL_ALI_DIR/static-pic --project-subdir=$INSTALL_PROJECT_DIR \
+      --link-lib-subdir=$INSTALL_LIBRARY_DIR --sources-subdir=$INSTALL_INCLUDE_DIR \
+      -f -p -P sarif_ada.gpr --install-name=sarif_ada
+    gprinstall $GPRFLAGS -XSARIF_BUILD_PROFILE=release \
+      -XSARIF_ADA_LIBRARY_TYPE=relocatable -XVSS_LIBRARY_TYPE=relocatable --build-name=relocatable \
+      --build-var=LIBRARY_TYPE --build-var=SARIF_ADA_LIBRARY_TYPE \
+      --prefix=$PREFIX --exec-subdir=$INSTALL_EXEC_DIR \
+      --lib-subdir=$INSTALL_ALI_DIR/relocatable --project-subdir=$INSTALL_PROJECT_DIR \
+      --link-lib-subdir=$INSTALL_LIBRARY_DIR --sources-subdir=$INSTALL_INCLUDE_DIR \
+      -f -p -P sarif_ada.gpr --install-name=sarif_ada
+  ''
+  + ''
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "An Ada library for parsing and producing SARIF reports";
+    homepage = "https://github.com/AdaCore/sarif-ada";
+    license = lib.licenses.llvm-exception;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/development/ada-modules/vss-extra/default.nix b/pkgs/development/ada-modules/vss-extra/default.nix
new file mode 100644
index 000000000000..c0ef30118509
--- /dev/null
+++ b/pkgs/development/ada-modules/vss-extra/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gprbuild,
+  gnat,
+  vss-text,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+}:
+
+let
+  makeTarget = if enableShared then "all-libs" else "libs-release_static";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vss-extra";
+  version = "26.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "vss-extra";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J13v2Rx2Yl06Fhs+FmyVEul0tfS2Xw/qsIdWXUrls9c=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "-j0" "-j$NIX_BUILD_CORES"
+  '';
+
+  nativeBuildInputs = [
+    gnat
+    gprbuild
+  ];
+
+  propagatedBuildInputs = [
+    vss-text
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  buildFlags = [
+    "build-${makeTarget}"
+  ];
+
+  # Cannot run the checks, as it requires downloading extra test data
+  doCheck = false;
+
+  installTargets = [
+    "install-${makeTarget}"
+  ];
+
+  meta = {
+    description = "Ada libraries for JSON, Regexp, XML and more";
+    homepage = "https://github.com/AdaCore/vss-extra";
+    license = lib.licenses.llvm-exception;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/development/ada-modules/vss-text/default.nix b/pkgs/development/ada-modules/vss-text/default.nix
new file mode 100644
index 000000000000..974cd8c6e98c
--- /dev/null
+++ b/pkgs/development/ada-modules/vss-text/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gprbuild,
+  gnat,
+  fetchpatch2,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+}:
+
+let
+  makeTarget = if enableShared then "all-libs" else "libs-release_static";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vss-text";
+  version = "26.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "vss-text";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mSp5mmXHODLs2npVnjgTPpGSxVqIETdZCBulvBoK6dI=";
+  };
+
+  patches = [
+    # vss-strings-cursors-iterators-characters.adb:24:64: error: actual for aliased formal "Position" has wrong accessibility in return (RM 6.4.1(6.4))
+    (fetchpatch2 {
+      url = "https://github.com/AdaCore/vss-text/commit/7dd4c487cac67b822104f65160c97aa252055c96.patch?full_index=1";
+      hash = "sha256-8ObEEQEKYr7UH86sg57s81JrSOXVj4k/zb2S/mRa/J0=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "-j0" "-j$NIX_BUILD_CORES"
+  '';
+
+  nativeBuildInputs = [
+    gnat
+    gprbuild
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  buildFlags = [
+    "build-${makeTarget}"
+  ];
+
+  # Cannot run the checks, as it requires downloading extra test data
+  doCheck = false;
+
+  installTargets = [
+    "install-${makeTarget}"
+  ];
+
+  meta = {
+    description = "A high level Unicode text processing library.";
+    homepage = "https://github.com/AdaCore/vss-text";
+    license = lib.licenses.llvm-exception;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/development/ada-modules/xmlada/default.nix b/pkgs/development/ada-modules/xmlada/default.nix
index e57e7d35255d..242a865b69c5 100644
--- a/pkgs/development/ada-modules/xmlada/default.nix
+++ b/pkgs/development/ada-modules/xmlada/default.nix
@@ -1,28 +1,34 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   fetchFromGitHub,
+  autoreconfHook269,
   gnat,
   # use gprbuild-boot since gprbuild proper depends
   # on this xmlada derivation.
   gprbuild-boot,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xmlada";
-  version = "25.0.0";
+  version = "26.0.0";
 
   src = fetchFromGitHub {
     name = "xmlada-${finalAttrs.version}-src";
     owner = "AdaCore";
     repo = "xmlada";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-UMJiXSHMS8+X5gyV1nmC29gF71BFnz7LNPQnwUMD3Yg=";
+    hash = "sha256-+7SaLykENypvpx/C5a93DBjusltFNEsVH1pTkfsKwPU=";
   };
 
   nativeBuildInputs = [
     gnat
     gprbuild-boot
+    autoreconfHook269
+  ];
+
+  makeFlags = [
+    "PROCESSORS=$(NIX_BUILD_CORES)"
   ];
 
   meta = {
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index 1a4cf5f751c1..24778ceb3df5 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -21,14 +21,14 @@ makeScopeWithSplicing' {
 
       xmlada = self.callPackage ../development/ada-modules/xmlada { };
 
-      gnatprove =
-        # They haven't released a version of gnatprove for gnat16 yet
-        if lib.versionOlder gnat.version "16" then
-          self.callPackage ../development/ada-modules/gnatprove {
-            ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
-          }
-        else
-          null;
+      sarif-ada = self.callPackage ../development/ada-modules/sarif-ada { };
+
+      vss-text = self.callPackage ../development/ada-modules/vss-text { };
+      vss-extra = self.callPackage ../development/ada-modules/vss-extra { };
+
+      gnatprove = self.callPackage ../development/ada-modules/gnatprove {
+        ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
+      };
 
       gnatcoll-core = self.callPackage ../development/ada-modules/gnatcoll/core.nix { };
 
@@ -66,11 +66,15 @@ makeScopeWithSplicing' {
       gnatcoll-postgres = self.callPackage ../development/ada-modules/gnatcoll/db.nix {
         component = "postgres";
       };
-      gnatcoll-sql = self.callPackage ../development/ada-modules/gnatcoll/db.nix { component = "sql"; };
+      gnatcoll-sql = self.callPackage ../development/ada-modules/gnatcoll/db.nix {
+        component = "sql";
+      };
       gnatcoll-sqlite = self.callPackage ../development/ada-modules/gnatcoll/db.nix {
         component = "sqlite";
       };
-      gnatcoll-xref = self.callPackage ../development/ada-modules/gnatcoll/db.nix { component = "xref"; };
+      gnatcoll-xref = self.callPackage ../development/ada-modules/gnatcoll/db.nix {
+        component = "xref";
+      };
       gnatcoll-db2ada = self.callPackage ../development/ada-modules/gnatcoll/db.nix {
         component = "gnatcoll_db2ada";
       };
