From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: add update script
Date: Mon, 16 Jan 2017 10:25:24 +0000
Message-ID: <21922.patch.f2392b6608e8@nixpkgs.nixlore.dev>
In-Reply-To: <21922@nixpkgs.nixlore.dev>
References: <21922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21922/commits/f2392b6608e81e9b5dce69be520f550d6dd3009f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- script to automatically checksums for stable, beta, nightly (only dependency closure needs to be updated manually)
- unify code for bootstraping + add platforms for all channels
- fix rustc sandbox builds (cargo no longer download the registry)
---
 pkgs/development/compilers/rust/beta.nix      |  58 -----
 pkgs/development/compilers/rust/bootstrap.nix |  90 -------
 pkgs/development/compilers/rust/cargo-bin.nix |  33 +++
 pkgs/development/compilers/rust/cargo.nix     |   1 +
 pkgs/development/compilers/rust/default.nix   | 190 +++++++++++---
 pkgs/development/compilers/rust/nightly.nix   |  58 -----
 .../development/compilers/rust/nightlyBin.nix |  86 -------
 .../disable-lockfile-check-unstable.patch     |   1 +
 .../darwin-disable-fragile-tcp-tests.patch    |  36 ---
 .../disable-lockfile-check-nightly.patch      |  25 --
 .../disable-lockfile-check-stable.patch       |  26 --
 .../disable-lockfile-check-unstable.patch     |  25 ++
 .../disable-lockfile-check-unstable.patch     |   1 +
 .../darwin-disable-fragile-tcp-tests.patch    |  36 +++
 .../stable/disable-lockfile-check.patch       |  26 ++
 .../compilers/rust/print-hashes.sh            |  17 --
 pkgs/development/compilers/rust/rustc-bin.nix |  37 +++
 pkgs/development/compilers/rust/rustc.nix     |  35 ++-
 pkgs/development/compilers/rust/sources.json  | 236 ++++++++++++++++++
 pkgs/development/compilers/rust/update.py     |  71 ++++++
 pkgs/top-level/all-packages.nix               |  20 +-
 21 files changed, 651 insertions(+), 457 deletions(-)
 delete mode 100644 pkgs/development/compilers/rust/beta.nix
 delete mode 100644 pkgs/development/compilers/rust/bootstrap.nix
 create mode 100644 pkgs/development/compilers/rust/cargo-bin.nix
 delete mode 100644 pkgs/development/compilers/rust/nightly.nix
 delete mode 100644 pkgs/development/compilers/rust/nightlyBin.nix
 create mode 120000 pkgs/development/compilers/rust/patches/beta/disable-lockfile-check-unstable.patch
 delete mode 100644 pkgs/development/compilers/rust/patches/darwin-disable-fragile-tcp-tests.patch
 delete mode 100644 pkgs/development/compilers/rust/patches/disable-lockfile-check-nightly.patch
 delete mode 100644 pkgs/development/compilers/rust/patches/disable-lockfile-check-stable.patch
 create mode 100644 pkgs/development/compilers/rust/patches/disable-lockfile-check-unstable.patch
 create mode 120000 pkgs/development/compilers/rust/patches/nightly/disable-lockfile-check-unstable.patch
 create mode 100644 pkgs/development/compilers/rust/patches/stable/darwin-disable-fragile-tcp-tests.patch
 create mode 100644 pkgs/development/compilers/rust/patches/stable/disable-lockfile-check.patch
 delete mode 100755 pkgs/development/compilers/rust/print-hashes.sh
 create mode 100644 pkgs/development/compilers/rust/rustc-bin.nix
 create mode 100644 pkgs/development/compilers/rust/sources.json
 create mode 100755 pkgs/development/compilers/rust/update.py

diff --git a/pkgs/development/compilers/rust/beta.nix b/pkgs/development/compilers/rust/beta.nix
deleted file mode 100644
index 5205c8fc93f2..000000000000
--- a/pkgs/development/compilers/rust/beta.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ stdenv, callPackage, rustPlatform, cacert, gdb,
-  targets ? [], targetToolchains ? [], targetPatches ? [] }:
-
-rec {
-  rustc = stdenv.lib.overrideDerivation (callPackage ./rustc.nix {
-    shortVersion = "beta-2017-01-07";
-    forceBundledLLVM = true; # TODO: figure out why linking fails without this
-    configureFlags = [ "--release-channel=beta" ];
-    srcRev = "a035041ba450ce3061d78a2bdb9c446eb5321d0d";
-    srcSha = "12xsm0yp1y39fvf9j218gxv73j8hhahc53jyv3q58kiriyqvfc1s";
-    patches = [
-     ./patches/disable-lockfile-check-nightly.patch
-    ] ++ stdenv.lib.optional stdenv.needsPax ./patches/grsec.patch;
-    inherit targets;
-    inherit targetPatches;
-    inherit targetToolchains;
-    inherit rustPlatform;
-  }) (oldAttrs: {
-    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ gdb rustPlatform.rust.cargo ];
-    postUnpack = ''
-      export CARGO_HOME="$(realpath deps)"
-      export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
-    '';
-    postPatch = ''
-      ${oldAttrs.postPatch}
-
-      # Remove failing debuginfo tests because of old gdb version: https://github.com/rust-lang/rust/issues/38948#issuecomment-271443596
-      rm -vr src/test/debuginfo/borrowed-enum.rs || true
-      rm -vr src/test/debuginfo/generic-struct-style-enum.rs || true
-      rm -vr src/test/debuginfo/generic-tuple-style-enum.rs || true
-      rm -vr src/test/debuginfo/packed-struct.rs || true
-      rm -vr src/test/debuginfo/recursive-struct.rs || true
-      rm -vr src/test/debuginfo/struct-in-enum.rs || true
-      rm -vr src/test/debuginfo/struct-style-enum.rs || true
-      rm -vr src/test/debuginfo/tuple-style-enum.rs || true
-      rm -vr src/test/debuginfo/union-smoke.rs || true
-      rm -vr src/test/debuginfo/unique-enum.rs || true
-
-      # make external cargo work until https://github.com/rust-lang/rust/issues/38950 is fixed
-      sed -i "s#    def cargo(self):#    def cargo(self):\n        return \"${rustPlatform.rust.cargo}/bin/cargo\"#g" src/bootstrap/bootstrap.py
-      substituteInPlace \
-        src/bootstrap/config.rs \
-        --replace \
-        'self.cargo = Some(push_exe_path(path, &["bin", "cargo"]));' \
-        ''$'self.cargo = Some(\n                        "${rustPlatform.rust.cargo}\\\n                        /bin/cargo".into());'
-    '';
-  });
-
-  cargo = callPackage ./cargo.nix rec {
-    version = "beta-2017-01-10";
-    srcRev = "6dd4ff0f5b59fff524762c4a7b65882adda713c0";
-    srcSha = "1x6d42qq2zhr1iaw0m0nslhv6c1w6x6schmd96max0p9xb47l9zj";
-    depsSha256 = "1sywnhzgambmqsjs2xlnzracfv7vjljha55hgf8wca2marafr5dp";
-
-    inherit rustc; # the rustc that will be wrapped by cargo
-    inherit rustPlatform; # used to build cargo
-  };
-}
diff --git a/pkgs/development/compilers/rust/bootstrap.nix b/pkgs/development/compilers/rust/bootstrap.nix
deleted file mode 100644
index 93deee01e56e..000000000000
--- a/pkgs/development/compilers/rust/bootstrap.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{ stdenv, fetchurl, makeWrapper, cacert, zlib }:
-
-let
-  inherit (stdenv.lib) optionalString;
-
-  platform =
-    if stdenv.system == "i686-linux"
-    then "i686-unknown-linux-gnu"
-    else if stdenv.system == "x86_64-linux"
-    then "x86_64-unknown-linux-gnu"
-    else if stdenv.system == "i686-darwin"
-    then "i686-apple-darwin"
-    else if stdenv.system == "x86_64-darwin"
-    then "x86_64-apple-darwin"
-    else abort "missing boostrap url for platform ${stdenv.system}";
-
-  # fetch hashes by running `print-hashes.sh 1.13.0`
-  bootstrapHash =
-    if stdenv.system == "i686-linux"
-    then "239734113f6750d31085c7a08c260d492991cc1ef10817b6d44154515f3f9439"
-    else if stdenv.system == "x86_64-linux"
-    then "95f4c372b1b81ac1038161e87e932dd7ab875d25c167a861c3949b0f6a65516d"
-    else if stdenv.system == "i686-darwin"
-    then "f6e01cab3bf8d0a6fe9cc2447aa10ce894569daaa72d44063c229da918b96023"
-    else if stdenv.system == "x86_64-darwin"
-    then "f538ca5732b844cf7f00fc4aaaf200a49a845b58b4ec8aef38da0b00e2cf6efe"
-    else throw "missing boostrap hash for platform ${stdenv.system}";
-
-  needsPatchelf = stdenv.isLinux;
-
-  src = fetchurl {
-     url = "https://static.rust-lang.org/dist/rust-${version}-${platform}.tar.gz";
-     sha256 = bootstrapHash;
-  };
-
-  version = "1.13.0";
-in
-
-rec {
-  rustc = stdenv.mkDerivation rec {
-    name = "rustc-bootstrap-${version}";
-
-    inherit version;
-    inherit src;
-
-    buildInputs = [ makeWrapper ];
-    phases = ["unpackPhase" "installPhase"];
-
-    installPhase = ''
-      ./install.sh --prefix=$out \
-        --components=rustc,rust-std-${platform},rust-docs
-
-      ${optionalString needsPatchelf ''
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/rustc"
-      ''}
-
-      # Do NOT, I repeat, DO NOT use `wrapProgram` on $out/bin/rustc
-      # (or similar) here. It causes strange effects where rustc loads
-      # the wrong libraries in a bootstrap-build causing failures that
-      # are very hard to track dow. For details, see
-      # https://github.com/rust-lang/rust/issues/34722#issuecomment-232164943
-    '';
-  };
-
-  cargo = stdenv.mkDerivation rec {
-    name = "cargo-bootstrap-${version}";
-
-    inherit version;
-    inherit src;
-
-    buildInputs = [ makeWrapper zlib rustc ];
-    phases = ["unpackPhase" "installPhase"];
-
-    installPhase = ''
-      ./install.sh --prefix=$out \
-        --components=cargo
-
-      ${optionalString needsPatchelf ''
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/cargo"
-      ''}
-
-      wrapProgram "$out/bin/cargo" \
-        --suffix PATH : "${rustc}/bin"
-    '';
-  };
-}
diff --git a/pkgs/development/compilers/rust/cargo-bin.nix b/pkgs/development/compilers/rust/cargo-bin.nix
new file mode 100644
index 000000000000..6238f5ed1334
--- /dev/null
+++ b/pkgs/development/compilers/rust/cargo-bin.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl, makeWrapper, sources, channel }:
+
+with stdenv.lib;
+
+let
+  metadata = sources.${channel}.cargo.${stdenv.system};
+in stdenv.mkDerivation rec {
+  name = "cargo-nightly-${metadata.version}";
+
+  src = fetchurl {
+    inherit (metadata) url sha256;
+  };
+
+  buildInputs = [ makeWrapper ];
+  phases = ["unpackPhase" "installPhase"];
+
+  installPhase = ''
+    ./install.sh --prefix=$out --components=cargo
+
+    ${optionalString stdenv.isLinux ''
+      patchelf \
+        --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+        "$out/bin/cargo"
+    ''}
+  '';
+
+  meta = {
+    homepage = http://www.rust-lang.org/;
+    description = "Downloads your Rust project's dependencies and builds your project";
+    license = [ licenses.mit licenses.asl20 ];
+    inherit rustMaintainers;
+  };
+}
diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index f0d7e0dabc27..7a85790758c2 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -11,6 +11,7 @@ rustPlatform.buildRustPackage rec {
     url = "https://github.com/rust-lang/cargo";
     rev = srcRev;
     sha256 = srcSha;
+    fetchSubmodules = true;
   };
 
   inherit depsSha256;
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index 7b8d5a3d1ef7..6cac957747bf 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -1,36 +1,168 @@
-{ stdenv, callPackage, recurseIntoAttrs, makeRustPlatform,
-  targets ? [], targetToolchains ? [], targetPatches ? [] }:
+{ stdenv, fetchurl, callPackage, gdb, recurseIntoAttrs, makeRustPlatform, buildEnv,
+  targets ? [], targetToolchains ? [], targetPatches ? [],
+  makeWrapper}:
 
+with stdenv.lib;
 let
-  rustPlatform = recurseIntoAttrs (makeRustPlatform (callPackage ./bootstrap.nix {}));
-in
-rec {
-  rustc = callPackage ./rustc.nix {
-    shortVersion = "1.14";
-    isRelease = true;
-    forceBundledLLVM = false;
-    configureFlags = [ "--release-channel=stable" ];
-    srcRev = "e8a0123241f0d397d39cd18fcc4e5e7edde22730";
-    srcSha = "1sla3gnx9dqvivnyhvwz299mc3jmdy805q2y5xpmpi1vhfk0bafx";
-
-    patches = [
-      ./patches/disable-lockfile-check-stable.patch
-      ./patches/darwin-disable-fragile-tcp-tests.patch
-    ] ++ stdenv.lib.optional stdenv.needsPax ./patches/grsec.patch;
-
-    inherit targets;
-    inherit targetPatches;
-    inherit targetToolchains;
-    inherit rustPlatform;
-  };
-
-  cargo = callPackage ./cargo.nix rec {
-    version = "0.15.0";
-    srcRev = "298a0127f703d4c2500bb06d309488b92ef84ae1";
-    srcSha = "0v74r18vszapw2rfk7w72czkp9gbq4s1sggphm5vx0kyh058dxc5";
-    depsSha256 = "0ksiywli8r4lkprfknm0yz1w27060psi3db6wblqmi8sckzdm44h";
+  sources = builtins.fromJSON (builtins.readFile ./sources.json);
 
+  rustMaintainers = with maintainers;
+    [ qknight madjar cstrahan wizeman globin havvy wkennington retrry ];
+
+  rustcSrc = {
+    channel,
+    rustPlatform,
+    forceBundledLLVM ? false,
+    supportsVendoring ? true,
+    targets ? [],
+    targetPatches ? [],
+    targetToolchains ? []
+  } @ args:
+  let
+    metadata = sources.${channel}.rust-src.all;
+  in callPackage ./rustc.nix {
+    inherit (metadata) version;
+    configureFlags = [ "--release-channel=${channel}" ];
+    srcUrl = metadata.url;
+    srcSha = metadata.sha256;
+
+    patches = ["${./patches}${channel}/*.patch"]
+      ++ (stdenv.lib.optional stdenv.needsPax ./patches/grsec.patch);
+
+    inherit rustPlatform targets targetPatches targetToolchains forceBundledLLVM supportsVendoring;
+  };
+
+  cargoSrc = { channel, rustc, rustPlatform, depsSha256 } @ args:
+  let
+    metadata = sources.${channel}.cargo-src.all;
+  in callPackage ./cargo.nix rec {
+    inherit (metadata) version;
+    srcSha = metadata.sha256;
+    srcRev = metadata.revision;
+
+    inherit depsSha256;
     inherit rustc; # the rustc that will be wrapped by cargo
     inherit rustPlatform; # used to build cargo
   };
+
+  rustcBin = channel: callPackage ./rustc-bin.nix {
+    inherit sources channel;
+  };
+
+  cargoBin = channel: callPackage ./cargo-bin.nix {
+    inherit sources channel;
+  };
+
+  # Rust wants cargo next to rustc.
+  # Could be simplified when https://github.com/rust-lang/rust/issues/38950 is fixed
+  bootstrapPlatform = rust: makeRustPlatform {
+    rustc = stdenv.mkDerivation {
+      name = "rust-cargo-bundle";
+      src = null;
+      phases = "installPhase";
+      installPhase = ''
+        mkdir -p $out/{bin,lib}
+        cp -sR ${rust.rustc}/* $out/
+        ln -s ${rust.cargo}/bin/cargo $out/bin/cargo
+      '';
+    };
+    inherit (rust) cargo;
+  };
+
+  removeFailingDebugInfoTests = ''
+    # Remove failing debuginfo tests because of old gdb version (<v8):
+    # https://github.com/rust-lang/rust/issues/38948#issuecomment-271443596
+    remove=(borrowed-enum.rs \
+      generic-struct-style-enum.rs \
+      generic-tuple-style-enum.rs \
+      packed-struct.rs \
+      recursive-struct.rs \
+      struct-in-enum.rs \
+      struct-style-enum.rs \
+      tuple-style-enum.rs \
+      union-smoke.rs \
+      unique-enum.rs)
+    for f in ''${remove[@]}; do
+      rm -vr src/test/debuginfo/$f || true
+    done
+  '';
+in rec {
+  rustStableBin = {
+    rustc = rustcBin "stable";
+    cargo = cargoBin "stable";
+  };
+
+  rustStable = let
+    platform = bootstrapPlatform rustStableBin;
+  in {
+    rustc = rustcSrc {
+      channel = "stable";
+      rustPlatform = platform;
+      supportsVendoring = false;
+    };
+
+    cargo = cargoSrc {
+      channel = "stable";
+      rustPlatform = platform;
+      rustc = rustStable.rustc;
+      depsSha256 = "0ksiywli8r4lkprfknm0yz1w27060psi3db6wblqmi8sckzdm44h";
+    };
+  };
+
+  rustBetaBin = {
+    rustc = rustcBin "beta";
+    cargo = cargoBin "beta";
+  };
+
+  rustBeta = let
+    platform = bootstrapPlatform rustBetaBin;
+  in {
+    rustc = overrideDerivation (rustcSrc {
+      channel = "beta";
+      rustPlatform = platform;
+      # TODO: figure out why linking fails without this
+      forceBundledLLVM = true;
+    }) (oldAttrs: {
+      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ gdb rustBetaBin.cargo ];
+      postPatch = ''
+        ${oldAttrs.postPatch}
+        ${removeFailingDebugInfoTests}
+      '';
+    });
+
+    cargo = cargoSrc {
+      channel = "beta";
+      rustPlatform = platform;
+      rustc = rustBetaBin.rustc;
+      depsSha256 = "11s2xpgfhl4mb4wa2nk4mzsypr7m9daxxc7l0vraiz5cr77gk7qq";
+    };
+  };
+
+  rustNightlyBin = {
+    rustc = rustcBin "nightly";
+    cargo = cargoBin "nightly";
+  };
+
+  rustNightly = let
+    platform = bootstrapPlatform rustNightlyBin;
+  in {
+    rustc = overrideDerivation (rustcSrc {
+      channel = "nightly";
+      rustPlatform = platform;
+      forceBundledLLVM = true;
+    }) (oldAttrs: {
+      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ gdb rustNightlyBin.cargo ];
+      postPatch = ''
+        ${oldAttrs.postPatch}
+        ${removeFailingDebugInfoTests}
+      '';
+    });
+
+    cargo = cargoSrc {
+      channel = "nightly";
+      rustPlatform = platform;
+      rustc = rustNightlyBin.rustc;
+      depsSha256 = "1sywnhzgambmqsjs2xlnzracfv7vjljha55hgf8wca2marafr5dp";
+    };
+  };
 }
diff --git a/pkgs/development/compilers/rust/nightly.nix b/pkgs/development/compilers/rust/nightly.nix
deleted file mode 100644
index d9ae8c140abe..000000000000
--- a/pkgs/development/compilers/rust/nightly.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ stdenv, callPackage, rustPlatform, cacert, gdb,
-  targets ? [], targetToolchains ? [], targetPatches ? [] }:
-
-rec {
-  rustc = stdenv.lib.overrideDerivation (callPackage ./rustc.nix {
-    shortVersion = "nightly-2017-01-10";
-    forceBundledLLVM = true; # TODO: figure out why linking fails without this
-    configureFlags = [ "--release-channel=nightly" ];
-    srcRev = "7bffede97cf58f7159e261eac592f9cf88ce209d";
-    srcSha = "1784jvsf9g03cglwask1zhjmba4ghycbin3rw0hmhb41cz2y4q8v";
-    patches = [
-     ./patches/disable-lockfile-check-nightly.patch
-    ] ++ stdenv.lib.optional stdenv.needsPax ./patches/grsec.patch;
-    inherit targets;
-    inherit targetPatches;
-    inherit targetToolchains;
-    inherit rustPlatform;
-  }) (oldAttrs: {
-    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ gdb rustPlatform.rust.cargo ];
-    postUnpack = ''
-      export CARGO_HOME="$(realpath deps)"
-      export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
-    '';
-    postPatch = ''
-      ${oldAttrs.postPatch}
-
-      # Remove failing debuginfo tests because of old gdb version: https://github.com/rust-lang/rust/issues/38948#issuecomment-271443596
-      rm -vr src/test/debuginfo/borrowed-enum.rs || true
-      rm -vr src/test/debuginfo/generic-struct-style-enum.rs || true
-      rm -vr src/test/debuginfo/generic-tuple-style-enum.rs || true
-      rm -vr src/test/debuginfo/packed-struct.rs || true
-      rm -vr src/test/debuginfo/recursive-struct.rs || true
-      rm -vr src/test/debuginfo/struct-in-enum.rs || true
-      rm -vr src/test/debuginfo/struct-style-enum.rs || true
-      rm -vr src/test/debuginfo/tuple-style-enum.rs || true
-      rm -vr src/test/debuginfo/union-smoke.rs || true
-      rm -vr src/test/debuginfo/unique-enum.rs || true
-
-      # make external cargo work until https://github.com/rust-lang/rust/issues/38950 is fixed
-      sed -i "s#    def cargo(self):#    def cargo(self):\n        return \"${rustPlatform.rust.cargo}/bin/cargo\"#g" src/bootstrap/bootstrap.py
-      substituteInPlace \
-        src/bootstrap/config.rs \
-        --replace \
-        'self.cargo = Some(push_exe_path(path, &["bin", "cargo"]));' \
-        ''$'self.cargo = Some(\n                        "${rustPlatform.rust.cargo}\\\n                        /bin/cargo".into());'
-    '';
-  });
-
-  cargo = callPackage ./cargo.nix rec {
-    version = "nightly-2017-01-10";
-    srcRev = "6dd4ff0f5b59fff524762c4a7b65882adda713c0";
-    srcSha = "1x6d42qq2zhr1iaw0m0nslhv6c1w6x6schmd96max0p9xb47l9zj";
-    depsSha256 = "1sywnhzgambmqsjs2xlnzracfv7vjljha55hgf8wca2marafr5dp";
-
-    inherit rustc; # the rustc that will be wrapped by cargo
-    inherit rustPlatform; # used to build cargo
-  };
-}
diff --git a/pkgs/development/compilers/rust/nightlyBin.nix b/pkgs/development/compilers/rust/nightlyBin.nix
deleted file mode 100644
index bac35c790d03..000000000000
--- a/pkgs/development/compilers/rust/nightlyBin.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{ stdenv, fetchurl, makeWrapper, cacert, zlib, buildRustPackage }:
-
-let
-  inherit (stdenv.lib) optionalString;
-
-  platform = if stdenv.system == "x86_64-linux"
-    then "x86_64-unknown-linux-gnu"
-    else abort "missing boostrap url for platform ${stdenv.system}";
-
-  bootstrapHash =
-    if stdenv.system == "x86_64-linux"
-    then "05bppmc6hqgv2g4x76rj95xf40x2aikqmcnql5li27rqwliyxznj"
-    else throw "missing boostrap hash for platform ${stdenv.system}";
-
-  needsPatchelf = stdenv.isLinux;
-
-  src = fetchurl {
-     url = "https://static.rust-lang.org/dist/${version}/rust-nightly-${platform}.tar.gz";
-     sha256 = bootstrapHash;
-  };
-
-  version = "2016-12-29";
-in
-
-rec {
-  inherit buildRustPackage;
-
-  rustc = stdenv.mkDerivation rec {
-    name = "rustc-nightly-${version}";
-
-    inherit version;
-    inherit src;
-
-    meta = with stdenv.lib; {
-      homepage = http://www.rust-lang.org/;
-      description = "A safe, concurrent, practical language";
-      maintainers = with maintainers; [ qknight ];
-      license = [ licenses.mit licenses.asl20 ];
-    };
-
-    buildInputs = [ makeWrapper ];
-    phases = ["unpackPhase" "installPhase"];
-
-    installPhase = ''
-      ./install.sh --prefix=$out \
-        --components=rustc,rust-std-x86_64-unknown-linux-gnu
-
-      ${optionalString needsPatchelf ''
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/rustc"
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/rustdoc"
-      ''}
-    '';
-
-  };
-  cargo = stdenv.mkDerivation rec {
-    name = "cargo-nightly-${version}";
-
-    inherit version;
-    inherit src;
-
-    meta = with stdenv.lib; {
-      homepage = http://www.rust-lang.org/;
-      description = "A safe, concurrent, practical language";
-      maintainers = with maintainers; [ qknight ];
-      license = [ licenses.mit licenses.asl20 ];
-    };
-
-    buildInputs = [ makeWrapper ];
-    phases = ["unpackPhase" "installPhase"];
-
-    installPhase = ''
-      ./install.sh --prefix=$out \
-        --components=cargo
-
-      ${optionalString needsPatchelf ''
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/cargo"
-      ''}
-    '';
-  };
-}
diff --git a/pkgs/development/compilers/rust/patches/beta/disable-lockfile-check-unstable.patch b/pkgs/development/compilers/rust/patches/beta/disable-lockfile-check-unstable.patch
new file mode 120000
index 000000000000..583ae13a72f5
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/beta/disable-lockfile-check-unstable.patch
@@ -0,0 +1 @@
+../disable-lockfile-check-unstable.patch
\ No newline at end of file
diff --git a/pkgs/development/compilers/rust/patches/darwin-disable-fragile-tcp-tests.patch b/pkgs/development/compilers/rust/patches/darwin-disable-fragile-tcp-tests.patch
deleted file mode 100644
index 5c51886b4d83..000000000000
--- a/pkgs/development/compilers/rust/patches/darwin-disable-fragile-tcp-tests.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From 0becb0b7cff0176279fc9f94c91299d788a43941 Mon Sep 17 00:00:00 2001
-From: Moritz Ulrich <moritz@tarn-vedra.de>
-Date: Sun, 8 Jan 2017 10:28:17 +0100
-Subject: [PATCH] Disable libstd::net::tcp::{ttl, timeouts} on Darwin
-
----
- src/libstd/net/tcp.rs | 6 +++++-
- 1 file changed, 5 insertions(+), 1 deletion(-)
-
-diff --git a/src/libstd/net/tcp.rs b/src/libstd/net/tcp.rs
-index 0e7c5b0671..189c31b958 100644
---- a/src/libstd/net/tcp.rs
-+++ b/src/libstd/net/tcp.rs
-@@ -1022,7 +1022,10 @@ mod tests {
- 
-     // FIXME: re-enabled bitrig/openbsd tests once their socket timeout code
-     //        no longer has rounding errors.
--    #[cfg_attr(any(target_os = "bitrig", target_os = "netbsd", target_os = "openbsd"), ignore)]
-+  #[cfg_attr(any(target_os = "bitrig",
-+                 target_os = "netbsd",
-+                 target_os = "openbsd",
-+                 target_os = "macos"), ignore)]
-     #[test]
-     fn timeouts() {
-         let addr = next_test_ip4();
-@@ -1101,6 +1104,7 @@ mod tests {
-         assert_eq!(false, t!(stream.nodelay()));
-     }
- 
-+    #[cfg_attr(target_os = "macos", ignore)]
-     #[test]
-     fn ttl() {
-         let ttl = 100;
--- 
-2.11.0
-
diff --git a/pkgs/development/compilers/rust/patches/disable-lockfile-check-nightly.patch b/pkgs/development/compilers/rust/patches/disable-lockfile-check-nightly.patch
deleted file mode 100644
index c89d22dcb1ea..000000000000
--- a/pkgs/development/compilers/rust/patches/disable-lockfile-check-nightly.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From ac204f8be95cdb2350a1dd893641e38528aaf01d Mon Sep 17 00:00:00 2001
-From: joachim schiele <js@lastlog.de>
-Date: Fri, 25 Nov 2016 02:17:02 +0100
-Subject: [PATCH] asdf
-
----
- src/tools/tidy/src/main.rs | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/tools/tidy/src/main.rs b/src/tools/tidy/src/main.rs
-index cb11fe2..c9b7d2a 100644
---- a/src/tools/tidy/src/main.rs
-+++ b/src/tools/tidy/src/main.rs
-@@ -45,7 +45,7 @@ fn main() {
-     bins::check(&path, &mut bad);
-     style::check(&path, &mut bad);
-     errors::check(&path, &mut bad);
--    cargo::check(&path, &mut bad);
-+    //cargo::check(&path, &mut bad);
-     features::check(&path, &mut bad);
-     pal::check(&path, &mut bad);
- 
--- 
-2.10.0
-
diff --git a/pkgs/development/compilers/rust/patches/disable-lockfile-check-stable.patch b/pkgs/development/compilers/rust/patches/disable-lockfile-check-stable.patch
deleted file mode 100644
index c5009b7ba672..000000000000
--- a/pkgs/development/compilers/rust/patches/disable-lockfile-check-stable.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From e7378e267bba203bd593b49705c24303b0a46cb7 Mon Sep 17 00:00:00 2001
-From: David Craven <david@craven.ch>
-Date: Wed, 1 Jun 2016 01:41:35 +0200
-Subject: [PATCH] disable-lockfile-check
-
----
- src/tools/tidy/src/main.rs | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/tools/tidy/src/main.rs b/src/tools/tidy/src/main.rs
-index 2839bbd..50142ff 100644
---- a/src/tools/tidy/src/main.rs
-+++ b/src/tools/tidy/src/main.rs
-@@ -48,7 +48,7 @@ fn main() {
-     errors::check(&path, &mut bad);
-     cargo::check(&path, &mut bad);
-     features::check(&path, &mut bad);
--    cargo_lock::check(&path, &mut bad);
-+    //cargo_lock::check(&path, &mut bad);
-     pal::check(&path, &mut bad);
- 
-     if bad {
-         panic!("some tidy checks failed");
--- 
-2.8.3
-
diff --git a/pkgs/development/compilers/rust/patches/disable-lockfile-check-unstable.patch b/pkgs/development/compilers/rust/patches/disable-lockfile-check-unstable.patch
new file mode 100644
index 000000000000..c89d22dcb1ea
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/disable-lockfile-check-unstable.patch
@@ -0,0 +1,25 @@
+From ac204f8be95cdb2350a1dd893641e38528aaf01d Mon Sep 17 00:00:00 2001
+From: joachim schiele <js@lastlog.de>
+Date: Fri, 25 Nov 2016 02:17:02 +0100
+Subject: [PATCH] asdf
+
+---
+ src/tools/tidy/src/main.rs | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/tools/tidy/src/main.rs b/src/tools/tidy/src/main.rs
+index cb11fe2..c9b7d2a 100644
+--- a/src/tools/tidy/src/main.rs
++++ b/src/tools/tidy/src/main.rs
+@@ -45,7 +45,7 @@ fn main() {
+     bins::check(&path, &mut bad);
+     style::check(&path, &mut bad);
+     errors::check(&path, &mut bad);
+-    cargo::check(&path, &mut bad);
++    //cargo::check(&path, &mut bad);
+     features::check(&path, &mut bad);
+     pal::check(&path, &mut bad);
+ 
+-- 
+2.10.0
+
diff --git a/pkgs/development/compilers/rust/patches/nightly/disable-lockfile-check-unstable.patch b/pkgs/development/compilers/rust/patches/nightly/disable-lockfile-check-unstable.patch
new file mode 120000
index 000000000000..583ae13a72f5
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/nightly/disable-lockfile-check-unstable.patch
@@ -0,0 +1 @@
+../disable-lockfile-check-unstable.patch
\ No newline at end of file
diff --git a/pkgs/development/compilers/rust/patches/stable/darwin-disable-fragile-tcp-tests.patch b/pkgs/development/compilers/rust/patches/stable/darwin-disable-fragile-tcp-tests.patch
new file mode 100644
index 000000000000..5c51886b4d83
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/stable/darwin-disable-fragile-tcp-tests.patch
@@ -0,0 +1,36 @@
+From 0becb0b7cff0176279fc9f94c91299d788a43941 Mon Sep 17 00:00:00 2001
+From: Moritz Ulrich <moritz@tarn-vedra.de>
+Date: Sun, 8 Jan 2017 10:28:17 +0100
+Subject: [PATCH] Disable libstd::net::tcp::{ttl, timeouts} on Darwin
+
+---
+ src/libstd/net/tcp.rs | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/src/libstd/net/tcp.rs b/src/libstd/net/tcp.rs
+index 0e7c5b0671..189c31b958 100644
+--- a/src/libstd/net/tcp.rs
++++ b/src/libstd/net/tcp.rs
+@@ -1022,7 +1022,10 @@ mod tests {
+ 
+     // FIXME: re-enabled bitrig/openbsd tests once their socket timeout code
+     //        no longer has rounding errors.
+-    #[cfg_attr(any(target_os = "bitrig", target_os = "netbsd", target_os = "openbsd"), ignore)]
++  #[cfg_attr(any(target_os = "bitrig",
++                 target_os = "netbsd",
++                 target_os = "openbsd",
++                 target_os = "macos"), ignore)]
+     #[test]
+     fn timeouts() {
+         let addr = next_test_ip4();
+@@ -1101,6 +1104,7 @@ mod tests {
+         assert_eq!(false, t!(stream.nodelay()));
+     }
+ 
++    #[cfg_attr(target_os = "macos", ignore)]
+     #[test]
+     fn ttl() {
+         let ttl = 100;
+-- 
+2.11.0
+
diff --git a/pkgs/development/compilers/rust/patches/stable/disable-lockfile-check.patch b/pkgs/development/compilers/rust/patches/stable/disable-lockfile-check.patch
new file mode 100644
index 000000000000..c5009b7ba672
--- /dev/null
+++ b/pkgs/development/compilers/rust/patches/stable/disable-lockfile-check.patch
@@ -0,0 +1,26 @@
+From e7378e267bba203bd593b49705c24303b0a46cb7 Mon Sep 17 00:00:00 2001
+From: David Craven <david@craven.ch>
+Date: Wed, 1 Jun 2016 01:41:35 +0200
+Subject: [PATCH] disable-lockfile-check
+
+---
+ src/tools/tidy/src/main.rs | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/tools/tidy/src/main.rs b/src/tools/tidy/src/main.rs
+index 2839bbd..50142ff 100644
+--- a/src/tools/tidy/src/main.rs
++++ b/src/tools/tidy/src/main.rs
+@@ -48,7 +48,7 @@ fn main() {
+     errors::check(&path, &mut bad);
+     cargo::check(&path, &mut bad);
+     features::check(&path, &mut bad);
+-    cargo_lock::check(&path, &mut bad);
++    //cargo_lock::check(&path, &mut bad);
+     pal::check(&path, &mut bad);
+ 
+     if bad {
+         panic!("some tidy checks failed");
+-- 
+2.8.3
+
diff --git a/pkgs/development/compilers/rust/print-hashes.sh b/pkgs/development/compilers/rust/print-hashes.sh
deleted file mode 100755
index 4d1d20066b85..000000000000
--- a/pkgs/development/compilers/rust/print-hashes.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-#!/bin/sh
-
-PLATFORMS="i686-unknown-linux-gnu x86_64-unknown-linux-gnu i686-apple-darwin x86_64-apple-darwin"
-BASEURL="https://static.rust-lang.org/dist"
-VERSION=$1
-
-if [[ -z  $VERSION ]]
-then
-    echo "No version supplied"
-    exit -1
-fi
-
-for PLATFORM in $PLATFORMS
-do
-    URL="$BASEURL/rust-$VERSION-$PLATFORM.tar.gz.sha256"
-    curl $URL
-done
diff --git a/pkgs/development/compilers/rust/rustc-bin.nix b/pkgs/development/compilers/rust/rustc-bin.nix
new file mode 100644
index 000000000000..e15837439b9f
--- /dev/null
+++ b/pkgs/development/compilers/rust/rustc-bin.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl, makeWrapper, channel, sources }:
+
+with stdenv.lib;
+
+let
+  metadata = sources.${channel}.rust.${stdenv.system};
+in stdenv.mkDerivation rec {
+  name = "rustc-nightly-${metadata.version}";
+
+  src = fetchurl {
+    inherit (metadata) url sha256;
+  };
+
+  buildInputs = [ makeWrapper ];
+  phases = ["unpackPhase" "installPhase"];
+
+  CFG_DISABLE_LDCONFIG = 1;
+
+  installPhase = ''
+    ./install.sh --prefix=$out \
+      --components=rustc,rust-std-x86_64-unknown-linux-gnu
+
+    ${optionalString stdenv.isLinux ''
+      interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
+      for i in $out/bin/{rustc,rustdoc}; do
+        patchelf --set-interpreter "$interp" "$i"
+      done
+    ''}
+  '';
+
+  meta = {
+    homepage = http://www.rust-lang.org/;
+    description = "A safe, concurrent, practical language";
+    license = [ licenses.mit licenses.asl20 ];
+    inherit rustMaintainers;
+  };
+}
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 056177fd265f..da2747be194b 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -1,10 +1,11 @@
-{ stdenv, fetchurl, fetchgit, fetchzip, file, python2, tzdata, procps
-, llvm, jemalloc, ncurses, darwin, binutils, rustPlatform, git, cmake, curl
+{ stdenv, fetchurl, file, python2, tzdata, procps, cacert
+, llvm, jemalloc, ncurses, darwin, binutils, rustPlatform, git, cmake, curl, which
 
 , isRelease ? false
-, shortVersion
+, version
 , forceBundledLLVM ? false
-, srcSha, srcRev
+, supportsVendoring ? true # since rust 1.16
+, srcSha, srcUrl
 , configureFlags ? []
 , patches
 , targets
@@ -15,11 +16,6 @@
 let
   inherit (stdenv.lib) optional optionalString;
 
-  version = if isRelease then
-      "${shortVersion}"
-    else
-      "${shortVersion}-g${builtins.substring 0 7 srcRev}";
-
   procps = if stdenv.isDarwin then darwin.ps else args.procps;
 
   llvmShared = llvm.override { enableSharedLibraries = true; };
@@ -36,23 +32,20 @@ stdenv.mkDerivation {
 
   NIX_LDFLAGS = optionalString stdenv.isDarwin "-rpath ${llvmShared}/lib";
 
-  # Enable nightly features in stable compiles (used for
-  # bootstrapping, see https://github.com/rust-lang/rust/pull/37265).
-  # This loosens the hard restrictions on bootstrapping-compiler
-  # versions.
-  RUSTC_BOOTSTRAP = "1";
-
   # Increase codegen units to introduce parallelism within the compiler.
   RUSTFLAGS = "-Ccodegen-units=10";
 
-  src = fetchgit {
-    url = https://github.com/rust-lang/rust;
-    rev = srcRev;
+  src = fetchurl {
+    url = srcUrl;
     sha256 = srcSha;
   };
 
-  # We need rust to build rust. If we don't provide it, configure will try to download it.
+  prePatch = "cd rust-src/lib/rustlib/src/rust";
+
+  # We need rust to build rust.
+  # Enabling vendor flag will prevent rust from downloading anything
   configureFlags = configureFlags
+                ++ optional (supportsVendoring) "--enable-vendor"
                 ++ [ "--enable-local-rust" "--local-rust-root=${rustPlatform.rust.rustc}" "--enable-rpath" ]
                 # ++ [ "--jemalloc-root=${jemalloc}/lib"
                 ++ [ "--default-linker=${stdenv.cc}/bin/cc" "--default-ar=${binutils.out}/bin/ar" ]
@@ -111,6 +104,8 @@ stdenv.mkDerivation {
     # Needed flags as the upstream configure script has a broken prefix substitution
     configureFlagsArray+=("--datadir=$out/share")
     configureFlagsArray+=("--infodir=$out/share/info")
+
+    export CARGO_HOME="$(realpath deps)"
   '';
 
   # rustc unfortunately need cmake for compiling llvm-rt but doesn't
@@ -120,7 +115,7 @@ stdenv.mkDerivation {
   # ps is needed for one of the test cases
   nativeBuildInputs = [ file python2 procps rustPlatform.rust.rustc git cmake ];
 
-  buildInputs = [ ncurses ] ++ targetToolchains
+  buildInputs = [ ncurses which ] ++ targetToolchains
     ++ optional (!forceBundledLLVM) llvmShared;
 
   outputs = [ "out" "doc" ];
diff --git a/pkgs/development/compilers/rust/sources.json b/pkgs/development/compilers/rust/sources.json
new file mode 100644
index 000000000000..7b8bd2c207eb
--- /dev/null
+++ b/pkgs/development/compilers/rust/sources.json
@@ -0,0 +1,236 @@
+{
+    "beta": {
+        "cargo": {
+            "i686-linux": {
+                "revision": "bfee18f",
+                "sha256": "b3b4dd51ae747ceafa91e56133c078d0362257f365c49fb82f5236507b1e6c79",
+                "url": "https://s3.amazonaws.com/rust-lang-ci/cargo-builds/bfee18f73287687c543bda8c35e4e33808792715/cargo-nightly-i686-unknown-linux-gnu.tar.gz",
+                "version": "beta-2017-01-08"
+            },
+            "x86_64-darwin": {
+                "revision": "bfee18f",
+                "sha256": "d8c9b9bf15f41411fa29cbaa061770bce3ad1500ed0c3f8ae0309bc342a9d6da",
+                "url": "https://s3.amazonaws.com/rust-lang-ci/cargo-builds/bfee18f73287687c543bda8c35e4e33808792715/cargo-nightly-x86_64-apple-darwin.tar.gz",
+                "version": "beta-2017-01-08"
+            },
+            "x86_64-linux": {
+                "revision": "bfee18f",
+                "sha256": "0a1064a5fc5fff404e1521241ce96643a2c5a581db870c99c7f30278504432b7",
+                "url": "https://s3.amazonaws.com/rust-lang-ci/cargo-builds/bfee18f73287687c543bda8c35e4e33808792715/cargo-nightly-x86_64-unknown-linux-gnu.tar.gz",
+                "version": "beta-2017-01-08"
+            }
+        },
+        "cargo-src": {
+            "all": {
+                "revision": "bfee18f",
+                "sha256": "0q282fj8blr7l93sy9h2h5ynanmwy2vzwx8nix8yahxd1jwpa2cr",
+                "url": "https://github.com/rust-lang/cargo",
+                "version": "beta-2017-01-08"
+            }
+        },
+        "rust": {
+            "i686-linux": {
+                "revision": "a035041ba",
+                "sha256": "88d5c12dfaae353aebdf859eeb821a27f6244ebd7c82286cc9760b6d84fd5f5a",
+                "url": "https://static.rust-lang.org/dist/2017-01-08/rust-beta-i686-unknown-linux-gnu.tar.gz",
+                "version": "beta-2017-01-08"
+            },
+            "x86_64-darwin": {
+                "revision": "a035041ba",
+                "sha256": "7d465fdbfc24be7f7b724664796bf0dff60235cd0e8d48fe1537b048f61861ab",
+                "url": "https://static.rust-lang.org/dist/2017-01-08/rust-beta-x86_64-apple-darwin.tar.gz",
+                "version": "beta-2017-01-08"
+            },
+            "x86_64-linux": {
+                "revision": "a035041ba",
+                "sha256": "a4180f094e982d72f374e116ca3aa3323d0843b652dd0b2dacf5c4cb68043f59",
+                "url": "https://static.rust-lang.org/dist/2017-01-08/rust-beta-x86_64-unknown-linux-gnu.tar.gz",
+                "version": "beta-2017-01-08"
+            }
+        },
+        "rust-docs": {
+            "i686-linux": {
+                "revision": "a035041ba",
+                "sha256": "079fb62e03381014858ea1c1ecf21667b4b45005c2da585dfcd6b8110f1aaaf2",
+                "url": "https://static.rust-lang.org/dist/2017-01-08/rust-docs-beta-i686-unknown-linux-gnu.tar.gz",
+                "version": "beta-2017-01-08"
+            },
+            "x86_64-darwin": {
+                "revision": "a035041ba",
+                "sha256": "80dc63f60857a535ce1f448f3d6ef296d5984079d3a84c37e6ed8de2e2c8fd01",
+                "url": "https://static.rust-lang.org/dist/2017-01-08/rust-docs-beta-x86_64-apple-darwin.tar.gz",
+                "version": "beta-2017-01-08"
+            },
+            "x86_64-linux": {
+                "revision": "a035041ba",
+                "sha256": "2f977781c791de17c6a830174e466b799c577dc907dc0fbe34e79f1d722f46a5",
+                "url": "https://static.rust-lang.org/dist/2017-01-08/rust-docs-beta-x86_64-unknown-linux-gnu.tar.gz",
+                "version": "beta-2017-01-08"
+            }
+        },
+        "rust-src": {
+            "all": {
+                "revision": "a035041ba",
+                "sha256": "75034a982bf3f6a29516076cdff80bfa1bd7f6794856a0250553ae1cd30f1ed6",
+                "url": "https://static.rust-lang.org/dist/2017-01-08/rust-src-beta.tar.gz",
+                "version": "beta-2017-01-08"
+            }
+        }
+    },
+    "nightly": {
+        "cargo": {
+            "i686-linux": {
+                "revision": "6c79cf9",
+                "sha256": "d78b31d0a5e065297c6d6cffdaab8f760cbd7040c3ae54c4ffc3b306a16bc251",
+                "url": "https://s3.amazonaws.com/rust-lang-ci/cargo-builds/6c79cf9cd24756844bda852de6bd3df29b798991/cargo-nightly-i686-unknown-linux-gnu.tar.gz",
+                "version": "nightly-2017-01-16"
+            },
+            "x86_64-darwin": {
+                "revision": "6c79cf9",
+                "sha256": "5a3beafafcf30e98d1ca1e5f426cb480e8f4f8b80dcd4f87ebae23203968f066",
+                "url": "https://s3.amazonaws.com/rust-lang-ci/cargo-builds/6c79cf9cd24756844bda852de6bd3df29b798991/cargo-nightly-x86_64-apple-darwin.tar.gz",
+                "version": "nightly-2017-01-16"
+            },
+            "x86_64-linux": {
+                "revision": "6c79cf9",
+                "sha256": "f88fa74f1b18b2d1ddbbe6d9a30de8721de2465589ecd9fc680430e72a1f0aed",
+                "url": "https://s3.amazonaws.com/rust-lang-ci/cargo-builds/6c79cf9cd24756844bda852de6bd3df29b798991/cargo-nightly-x86_64-unknown-linux-gnu.tar.gz",
+                "version": "nightly-2017-01-16"
+            }
+        },
+        "cargo-src": {
+            "all": {
+                "revision": "6c79cf9",
+                "sha256": "12swxg09rk5d2gqwgkmab6s6q14a7ahyl94w5hjw3jmfxs9zw10a",
+                "url": "https://github.com/rust-lang/cargo",
+                "version": "nightly-2017-01-16"
+            }
+        },
+        "rust": {
+            "i686-linux": {
+                "revision": "ff591b6dc",
+                "sha256": "8ad94a20a3572b5c71e003eebafad28701702d9704785e3215e8808c6dcc9350",
+                "url": "https://static.rust-lang.org/dist/2017-01-16/rust-nightly-i686-unknown-linux-gnu.tar.gz",
+                "version": "nightly-2017-01-16"
+            },
+            "x86_64-darwin": {
+                "revision": "ff591b6dc",
+                "sha256": "326f29b0f763d5ccb424ad14abc7c9fd36b2f38cb5d77eb0f56d23b286fd83ca",
+                "url": "https://static.rust-lang.org/dist/2017-01-16/rust-nightly-x86_64-apple-darwin.tar.gz",
+                "version": "nightly-2017-01-16"
+            },
+            "x86_64-linux": {
+                "revision": "ff591b6dc",
+                "sha256": "bca7d5673c162b2ab84c96e2b9261a024a3175dd41ed784709c9c6ff160f2131",
+                "url": "https://static.rust-lang.org/dist/2017-01-16/rust-nightly-x86_64-unknown-linux-gnu.tar.gz",
+                "version": "nightly-2017-01-16"
+            }
+        },
+        "rust-docs": {
+            "i686-linux": {
+                "revision": "ff591b6dc",
+                "sha256": "ecb3818ab55f7ebceeafa1ccf1ac35a1692f0b38dd0c00f5922c7c914d4aaf4f",
+                "url": "https://static.rust-lang.org/dist/2017-01-16/rust-docs-nightly-i686-unknown-linux-gnu.tar.gz",
+                "version": "nightly-2017-01-16"
+            },
+            "x86_64-darwin": {
+                "revision": "ff591b6dc",
+                "sha256": "f923ef6a9f8b8d4493c67de2c7b0468ff12c85257d779214290bfff5b8f6b2d8",
+                "url": "https://static.rust-lang.org/dist/2017-01-16/rust-docs-nightly-x86_64-apple-darwin.tar.gz",
+                "version": "nightly-2017-01-16"
+            },
+            "x86_64-linux": {
+                "revision": "ff591b6dc",
+                "sha256": "90876aa96db5f9a04503347e88fc6d01ec74a2e81bd6983648651ee50e9b4143",
+                "url": "https://static.rust-lang.org/dist/2017-01-16/rust-docs-nightly-x86_64-unknown-linux-gnu.tar.gz",
+                "version": "nightly-2017-01-16"
+            }
+        },
+        "rust-src": {
+            "all": {
+                "revision": "ff591b6dc",
+                "sha256": "0888182ee5102c58a330eef0471bc3f089b1566ffdf9b54652da695e10ba175c",
+                "url": "https://static.rust-lang.org/dist/2017-01-16/rust-src-nightly.tar.gz",
+                "version": "nightly-2017-01-16"
+            }
+        }
+    },
+    "stable": {
+        "cargo": {
+            "i686-linux": {
+                "revision": "298a012",
+                "sha256": "03861ffd057032f201b723fa9018fbe18c5c8a76f0e9ad7fa52ee9bc2305d0d5",
+                "url": "https://s3.amazonaws.com/rust-lang-ci/cargo-builds/298a0127f703d4c2500bb06d309488b92ef84ae1/cargo-nightly-i686-unknown-linux-gnu.tar.gz",
+                "version": "0.15.0-nightly"
+            },
+            "x86_64-darwin": {
+                "revision": "298a012",
+                "sha256": "759c565b7b2ccf8d74c80e9755c1e0aaae1e8b59f71149a73ad1cc98e31d7431",
+                "url": "https://s3.amazonaws.com/rust-lang-ci/cargo-builds/298a0127f703d4c2500bb06d309488b92ef84ae1/cargo-nightly-x86_64-apple-darwin.tar.gz",
+                "version": "0.15.0-nightly"
+            },
+            "x86_64-linux": {
+                "revision": "298a012",
+                "sha256": "349a01c2c87f6b5c5cd39ddc6a86a2f6b009a05a48c95a633beea27ac22fed6b",
+                "url": "https://s3.amazonaws.com/rust-lang-ci/cargo-builds/298a0127f703d4c2500bb06d309488b92ef84ae1/cargo-nightly-x86_64-unknown-linux-gnu.tar.gz",
+                "version": "0.15.0-nightly"
+            }
+        },
+        "cargo-src": {
+            "all": {
+                "revision": "298a012",
+                "sha256": "05qz87vkynslmw5kcgn0lxyjygvp63m626xiz6b8066y82mwbx32",
+                "url": "https://github.com/rust-lang/cargo",
+                "version": "0.15.0"
+            }
+        },
+        "rust": {
+            "i686-linux": {
+                "revision": "e8a012324",
+                "sha256": "8d5c75728b44468216f99651dfae9d60ae0696a77105dd2b02942d75f3256840",
+                "url": "https://static.rust-lang.org/dist/2016-12-21/rust-1.14.0-i686-unknown-linux-gnu.tar.gz",
+                "version": "1.14.0"
+            },
+            "x86_64-darwin": {
+                "revision": "e8a012324",
+                "sha256": "3381341524b0184da5ed2cdcddc2a25e2e335e87f1cf676f64d98ee5e6479f20",
+                "url": "https://static.rust-lang.org/dist/2016-12-21/rust-1.14.0-x86_64-apple-darwin.tar.gz",
+                "version": "1.14.0"
+            },
+            "x86_64-linux": {
+                "revision": "e8a012324",
+                "sha256": "c71325cfea1b6f0bdc5189fa4c50ff96f828096ff3f7b5056367f9685d6a4d04",
+                "url": "https://static.rust-lang.org/dist/2016-12-21/rust-1.14.0-x86_64-unknown-linux-gnu.tar.gz",
+                "version": "1.14.0"
+            }
+        },
+        "rust-docs": {
+            "i686-linux": {
+                "revision": "e8a012324",
+                "sha256": "4cf1f39bbdea2fa6eca44e2174d91af540e811ed6dc32ecbd6e9078b6d6bf0e3",
+                "url": "https://static.rust-lang.org/dist/2016-12-21/rust-docs-1.14.0-i686-unknown-linux-gnu.tar.gz",
+                "version": "1.14.0"
+            },
+            "x86_64-darwin": {
+                "revision": "e8a012324",
+                "sha256": "0b4d8032dff684feb809672b8afe81701f0cbff353f85e921fda6fa5d6fcbd1e",
+                "url": "https://static.rust-lang.org/dist/2016-12-21/rust-docs-1.14.0-x86_64-apple-darwin.tar.gz",
+                "version": "1.14.0"
+            },
+            "x86_64-linux": {
+                "revision": "e8a012324",
+                "sha256": "2775cfaf6925cea69c84f0e34542b317cf8f8b3920736ddbfbfd5e5d3a1679ed",
+                "url": "https://static.rust-lang.org/dist/2016-12-21/rust-docs-1.14.0-x86_64-unknown-linux-gnu.tar.gz",
+                "version": "1.14.0"
+            }
+        },
+        "rust-src": {
+            "all": {
+                "revision": "e8a012324",
+                "sha256": "d932d9c5a729aa025dc2cf41e777d9bd8195182af1f634fd810b3766753e1b71",
+                "url": "https://static.rust-lang.org/dist/2016-12-21/rust-src-1.14.0.tar.gz",
+                "version": "1.14.0"
+            }
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/development/compilers/rust/update.py b/pkgs/development/compilers/rust/update.py
new file mode 100755
index 000000000000..2909836570cf
--- /dev/null
+++ b/pkgs/development/compilers/rust/update.py
@@ -0,0 +1,71 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python36 python36Packages.pytoml python36Packages.requests2 nix-prefetch-git
+import sys
+import os
+import re
+import json
+import pytoml as toml
+import requests
+import subprocess
+from tempfile import NamedTemporaryFile
+
+SCRIPT_PATH = os.path.dirname(os.path.realpath(__file__))
+
+def download_channel(channel):
+    url = f"https://static.rust-lang.org/dist/channel-rust-{channel}.toml"
+    sig_url = url + ".asc"
+    resp = requests.get(url)
+    manifest = toml.loads(resp.text)
+    version = manifest["manifest-version"]
+    assert version == "2", f"unknown manifest version {version}, update this script!"
+    return manifest
+
+def prefetch_cargo(revision, version):
+    url = f"https://github.com/rust-lang/cargo"
+    sha256 = json.loads(subprocess.check_output(["nix-prefetch-git", url, revision]))["sha256"]
+    return dict(url=url,
+                revision=revision,
+                sha256=sha256.strip(),
+                version=version)
+
+PLATFORMS = {
+    "*": "all", # rust-src
+    "x86_64-unknown-linux-gnu": "x86_64-linux",
+    "i686-unknown-linux-gnu": "i686-linux",
+    "x86_64-apple-darwin": "x86_64-darwin",
+}
+
+def main():
+    channels = {}
+    for channel in ["stable", "beta", "nightly"]:
+        manifest = download_channel(channel)
+        channels[channel] = {}
+        for name in ["rust", "rust-src", "rust-docs", "cargo"]:
+            channels[channel][name] = {}
+            pkg = manifest["pkg"][name]
+            version_parts = re.split(r"[ ()]+", pkg["version"])
+            if channel == "stable":
+                version = version_parts[0]
+            else:
+                version = f"{channel}-{manifest['date']}"
+            revision = version_parts[1]
+            for key, value in pkg["target"].items():
+                if key not in PLATFORMS:
+                    continue
+                sha256 = pkg["target"][key]["hash"]
+                url = pkg["target"][key]["url"]
+                data = dict(version=version, sha256=sha256, url=url, revision=revision)
+                channels[channel][name][PLATFORMS[key]] = data
+
+        cargo = channels[channel]["cargo"]["x86_64-linux"]
+        version = cargo["version"]
+        if channel == "stable":
+            version = version.replace("-nightly", "")
+        channels[channel]["cargo-src"] = dict(all=prefetch_cargo(cargo["revision"],
+                                                                 version))
+
+    with open(os.path.join(SCRIPT_PATH, "sources.json"), "w+") as f:
+        json.dump(channels, f, indent=4, sort_keys=True)
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c94bd5234f6c..99caf3c9c3c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5335,23 +5335,19 @@ in
     inherit (darwin) apple_sdk;
   };
 
-  rust = rustStable;
-  rustStable = callPackage ../development/compilers/rust {};
-  rustBeta = lowPrio (recurseIntoAttrs (callPackage ../development/compilers/rust/beta.nix {}));
-  rustNightly = lowPrio (recurseIntoAttrs (callPackage ../development/compilers/rust/nightly.nix {
-    rustPlatform = recurseIntoAttrs (makeRustPlatform rustBeta);
-  }));
-  rustNightlyBin = lowPrio (callPackage ../development/compilers/rust/nightlyBin.nix {
-     buildRustPackage = callPackage ../build-support/rust {
-       rust = rustNightlyBin;
-       rustRegistry = callPackage ./rust-packages.nix { };
-     };
-  });
+  inherit (callPackage ../development/compilers/rust {})
+    rustStable rustStableBin rustBeta rustBetaBin rustNightly rustNightlyBin;
 
+  rust = rustStable;
   cargo = rust.cargo;
   rustc = rust.rustc;
 
   rustPlatform = recurseIntoAttrs (makeRustPlatform rust);
+  rustBinPlatform = recurseIntoAttrs (makeRustPlatform rustStableBin);
+  rustBetaPlatform = recurseIntoAttrs (makeRustPlatform rustBeta);
+  rustBetaBinPlatform = recurseIntoAttrs (makeRustPlatform rustBetaBin);
+  rustNightlyPlatform = recurseIntoAttrs (makeRustPlatform rustNightly);
+  rustNightlyBinPlatform = recurseIntoAttrs (makeRustPlatform rustNightlyBin);
 
   makeRustPlatform = rust: lib.fix (self:
     let
