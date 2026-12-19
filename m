From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: link Cargo.lock from finalAttrs
Date: Sat, 19 Dec 2026 23:08:48 +0000
Message-ID: <604845.patch.cc4272207e4d@nixpkgs.nixlore.dev>
In-Reply-To: <604845@nixpkgs.nixlore.dev>
References: <604845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604845/commits/cc4272207e4d7bbafa4a3ae6060442490e7b127a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/non-generated/moveline-nvim/default.nix  |  6 +++---
 pkgs/by-name/ad/add-determinism/package.nix          |  2 +-
 pkgs/by-name/ca/camilladsp/package.nix               |  2 +-
 pkgs/by-name/ca/cargo-ament-build/package.nix        |  2 +-
 pkgs/by-name/ca/cargo-minimal-versions/package.nix   |  9 +--------
 pkgs/by-name/cx/cxx-rs/package.nix                   |  2 +-
 pkgs/by-name/fi/fim-rs/package.nix                   |  2 +-
 pkgs/by-name/gn/gnfc/package.nix                     |  2 +-
 pkgs/by-name/hi/hindsight-cli/package.nix            |  2 +-
 pkgs/by-name/je/jellytui/package.nix                 |  6 +++---
 pkgs/by-name/ka/kafka-delta-ingest/package.nix       |  6 +++---
 pkgs/by-name/kr/krakatau2/package.nix                | 12 +++++-------
 pkgs/by-name/kr/kryoptic/package.nix                 |  2 +-
 pkgs/by-name/li/libdovi/package.nix                  |  2 +-
 pkgs/by-name/li/libimagequant/package.nix            |  2 +-
 pkgs/by-name/ma/markdown2html-converter/package.nix  |  2 +-
 pkgs/by-name/ma/maturin/pyo3-test/default.nix        |  2 +-
 pkgs/by-name/me/measureme/package.nix                |  2 +-
 pkgs/by-name/ne/netease-cloud-music-gtk/package.nix  |  2 +-
 pkgs/by-name/op/openbangla-keyboard/package.nix      |  2 +-
 pkgs/by-name/os/ostree-rs-ext/package.nix            | 11 +++++------
 pkgs/by-name/pr/proxmox-backup-client/package.nix    |  6 +++---
 pkgs/by-name/re/rewrk/package.nix                    |  2 +-
 pkgs/by-name/ro/rot8/package.nix                     |  2 +-
 pkgs/by-name/ru/runiq/package.nix                    |  6 +++---
 pkgs/by-name/ru/rustc-demangle/package.nix           |  2 +-
 pkgs/by-name/ru/rusty-bash/package.nix               |  2 +-
 pkgs/by-name/sa/sapling/package.nix                  |  6 +++---
 pkgs/by-name/sc/screen-pipe/package.nix              |  8 ++++----
 pkgs/by-name/st/stellar-core/package.nix             |  2 +-
 pkgs/by-name/su/sus-compiler/package.nix             |  2 +-
 pkgs/by-name/ta/tantivy-go/package.nix               |  2 +-
 pkgs/by-name/te/techmino/libcoldclear.nix            |  6 +++---
 pkgs/by-name/te/termbg/package.nix                   |  2 +-
 pkgs/by-name/te/terracotta/package.nix               |  2 +-
 pkgs/by-name/to/toml2nix/package.nix                 |  2 +-
 pkgs/by-name/vi/vidmerger/package.nix                |  2 +-
 pkgs/by-name/vt/vtracer/package.nix                  |  2 +-
 pkgs/by-name/wa/watchman/package.nix                 |  2 +-
 pkgs/by-name/wc/wcc/package.nix                      |  2 +-
 pkgs/by-name/wi/witx-codegen/package.nix             |  2 +-
 pkgs/by-name/xh/xhosts/package.nix                   |  6 +++---
 pkgs/by-name/zr/zram-generator/package.nix           |  2 +-
 pkgs/development/python-modules/base2048/default.nix | 10 +++++-----
 pkgs/development/python-modules/breezy/default.nix   |  2 +-
 pkgs/development/python-modules/fastuuid/default.nix | 10 +++++-----
 .../python-modules/graspologic-native/default.nix    |  8 ++++----
 .../development/python-modules/jellyfish/default.nix | 10 +++++-----
 pkgs/development/python-modules/jiter/default.nix    |  2 +-
 pkgs/development/python-modules/kbnf/default.nix     |  8 ++++----
 .../python-modules/py-rust-stemmers/default.nix      |  8 ++++----
 pkgs/development/python-modules/pycrdt/default.nix   |  2 +-
 pkgs/development/python-modules/pyheck/default.nix   | 10 +++++-----
 .../python-modules/python-flirt/default.nix          |  2 +-
 .../python-modules/safetensors/default.nix           |  2 +-
 pkgs/development/python-modules/slixmpp/default.nix  |  2 +-
 pkgs/tools/misc/android-tools/default.nix            |  8 ++++----
 .../security/aflplusplus/nyx_mode/libnyx/libnyx.nix  |  6 +++---
 58 files changed, 115 insertions(+), 125 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
index ae50b2e4bb3e..1bf0ae67349d 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
@@ -14,7 +14,7 @@ let
     rev = "570603637be8af20e97b91cf554fef29cab73ca6";
     hash = "sha256-hq/n48JC1EgJbmb6b/1jQ8MNhbcsJD3wIYaKE1UiU30=";
   };
-  moveline-lib = rustPlatform.buildRustPackage {
+  moveline-lib = rustPlatform.buildRustPackage (finalAttrs: {
     inherit src version;
     pname = "moveline-lib";
 
@@ -24,11 +24,11 @@ let
     };
 
     postPatch = ''
-      ln -s ${./Cargo.lock} Cargo.lock
+      ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
     '';
 
     env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
-  };
+  });
 in
 vimUtils.buildVimPlugin {
   inherit src version;
diff --git a/pkgs/by-name/ad/add-determinism/package.nix b/pkgs/by-name/ad/add-determinism/package.nix
index 32b8f92bedfc..eadc55b90903 100644
--- a/pkgs/by-name/ad/add-determinism/package.nix
+++ b/pkgs/by-name/ad/add-determinism/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   postInstall = ''
diff --git a/pkgs/by-name/ca/camilladsp/package.nix b/pkgs/by-name/ca/camilladsp/package.nix
index 5e07ce723b70..e9772dfaa385 100644
--- a/pkgs/by-name/ca/camilladsp/package.nix
+++ b/pkgs/by-name/ca/camilladsp/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ca/cargo-ament-build/package.nix b/pkgs/by-name/ca/cargo-ament-build/package.nix
index d453f34dba96..d09b841a0ccb 100644
--- a/pkgs/by-name/ca/cargo-ament-build/package.nix
+++ b/pkgs/by-name/ca/cargo-ament-build/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/ca/cargo-minimal-versions/package.nix b/pkgs/by-name/ca/cargo-minimal-versions/package.nix
index a8b9ef145ba5..b19e74eba963 100644
--- a/pkgs/by-name/ca/cargo-minimal-versions/package.nix
+++ b/pkgs/by-name/ca/cargo-minimal-versions/package.nix
@@ -1,14 +1,7 @@
 {
   lib,
-  rustc,
   rustPlatform,
   fetchFromGitHub,
-  pkg-config,
-  rustup,
-  openssl,
-  stdenv,
-  makeWrapper,
-  nix-update-script,
   cargo-hack,
 }:
 
@@ -25,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Upstream doesn't include the lockfile so we need to add it back
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   cargoLock = {
diff --git a/pkgs/by-name/cx/cxx-rs/package.nix b/pkgs/by-name/cx/cxx-rs/package.nix
index ea9b3bdbe9f9..0b7656fd7120 100644
--- a/pkgs/by-name/cx/cxx-rs/package.nix
+++ b/pkgs/by-name/cx/cxx-rs/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   cargoBuildFlags = [
diff --git a/pkgs/by-name/fi/fim-rs/package.nix b/pkgs/by-name/fi/fim-rs/package.nix
index 5f199511652c..de5a32e51a67 100644
--- a/pkgs/by-name/fi/fim-rs/package.nix
+++ b/pkgs/by-name/fi/fim-rs/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gn/gnfc/package.nix b/pkgs/by-name/gn/gnfc/package.nix
index 1f78d0cb3773..52031f2f4c9e 100644
--- a/pkgs/by-name/gn/gnfc/package.nix
+++ b/pkgs/by-name/gn/gnfc/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   # The meson build only builds the cargo release profile when the meson
diff --git a/pkgs/by-name/hi/hindsight-cli/package.nix b/pkgs/by-name/hi/hindsight-cli/package.nix
index 70adcf94709a..402fa4afc8d0 100644
--- a/pkgs/by-name/hi/hindsight-cli/package.nix
+++ b/pkgs/by-name/hi/hindsight-cli/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} hindsight-cli/Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} hindsight-cli/Cargo.lock
   '';
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/je/jellytui/package.nix b/pkgs/by-name/je/jellytui/package.nix
index 1bf19ed0aba4..0b46d7cd1326 100644
--- a/pkgs/by-name/je/jellytui/package.nix
+++ b/pkgs/by-name/je/jellytui/package.nix
@@ -7,7 +7,7 @@
   openssl,
   makeWrapper,
 }:
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jellytui";
   version = "0.1.5";
 
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage {
   ];
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   postInstall = ''
@@ -48,4 +48,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ yanek ];
     mainProgram = "jellytui";
   };
-}
+})
diff --git a/pkgs/by-name/ka/kafka-delta-ingest/package.nix b/pkgs/by-name/ka/kafka-delta-ingest/package.nix
index 10358309fbcd..6eb703cd59ac 100644
--- a/pkgs/by-name/ka/kafka-delta-ingest/package.nix
+++ b/pkgs/by-name/ka/kafka-delta-ingest/package.nix
@@ -14,7 +14,7 @@
 }:
 
 assert lib.assertMsg (enableS3 || enableAzure) "Either S3 or azure support needs to be enabled";
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kafka-delta-ingest";
   version = "0-unstable-2025-05-05";
 
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   # many tests seem to require a running kafka instance
@@ -64,4 +64,4 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
diff --git a/pkgs/by-name/kr/krakatau2/package.nix b/pkgs/by-name/kr/krakatau2/package.nix
index 342f0086e014..0e347a2034b0 100644
--- a/pkgs/by-name/kr/krakatau2/package.nix
+++ b/pkgs/by-name/kr/krakatau2/package.nix
@@ -3,16 +3,14 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Storyyeller";
     repo = "Krakatau";
     rev = "6da0abc20603fecaaa0e3300ebd97e04f07c2fb6";
     hash = "sha256-4ROx/XAWRzP8NWDYndDMBUXPw+nAu4nH4ukkyzS8eZ8=";
   };
-in
-rustPlatform.buildRustPackage {
-  inherit src;
+
   pname = "krakatau2";
   version = "0-unstable-2025-02-01";
 
@@ -24,11 +22,11 @@ rustPlatform.buildRustPackage {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   meta = {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/Storyyeller/Krakatau";
     description = "Java decompiler, assembler, and disassembler";
     license = lib.licenses.gpl3Only;
     mainProgram = "krak2";
@@ -36,4 +34,4 @@ rustPlatform.buildRustPackage {
       rhendric
     ];
   };
-}
+})
diff --git a/pkgs/by-name/kr/kryoptic/package.nix b/pkgs/by-name/kr/kryoptic/package.nix
index e4e5d5c3f3c8..3a5ece9b262b 100644
--- a/pkgs/by-name/kr/kryoptic/package.nix
+++ b/pkgs/by-name/kr/kryoptic/package.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   cargoBuildFlags = [
diff --git a/pkgs/by-name/li/libdovi/package.nix b/pkgs/by-name/li/libdovi/package.nix
index f690d34b5872..642605896d2a 100644
--- a/pkgs/by-name/li/libdovi/package.nix
+++ b/pkgs/by-name/li/libdovi/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [ cargo-c ];
diff --git a/pkgs/by-name/li/libimagequant/package.nix b/pkgs/by-name/li/libimagequant/package.nix
index 6c0b0c7ae95e..5d56c4c2266d 100644
--- a/pkgs/by-name/li/libimagequant/package.nix
+++ b/pkgs/by-name/li/libimagequant/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [ cargo-c ];
diff --git a/pkgs/by-name/ma/markdown2html-converter/package.nix b/pkgs/by-name/ma/markdown2html-converter/package.nix
index 58591715191a..739010a6614b 100644
--- a/pkgs/by-name/ma/markdown2html-converter/package.nix
+++ b/pkgs/by-name/ma/markdown2html-converter/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   meta = {
diff --git a/pkgs/by-name/ma/maturin/pyo3-test/default.nix b/pkgs/by-name/ma/maturin/pyo3-test/default.nix
index 75d0ae5f8648..f504d0d6dcfe 100644
--- a/pkgs/by-name/ma/maturin/pyo3-test/default.nix
+++ b/pkgs/by-name/ma/maturin/pyo3-test/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   inherit
diff --git a/pkgs/by-name/me/measureme/package.nix b/pkgs/by-name/me/measureme/package.nix
index f05e4b680a45..fd41d4b93735 100644
--- a/pkgs/by-name/me/measureme/package.nix
+++ b/pkgs/by-name/me/measureme/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.RUSTFLAGS = "-A unused-unsafe";
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   passthru.updateScript = ./update.sh;
diff --git a/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix b/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix
index 2ca4dce00f25..0126efdce620 100644
--- a/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix
+++ b/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/openbangla-keyboard/package.nix b/pkgs/by-name/op/openbangla-keyboard/package.nix
index 7830bab1fe4c..f1fc4b3c2350 100644
--- a/pkgs/by-name/op/openbangla-keyboard/package.nix
+++ b/pkgs/by-name/op/openbangla-keyboard/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoRoot = "src/engine/riti";
   postPatch = ''
-    cp ${./Cargo.lock} ${finalAttrs.cargoRoot}/Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} ${finalAttrs.cargoRoot}/Cargo.lock
   '';
 
   meta = {
diff --git a/pkgs/by-name/os/ostree-rs-ext/package.nix b/pkgs/by-name/os/ostree-rs-ext/package.nix
index 1e0eb299f688..340b93285045 100644
--- a/pkgs/by-name/os/ostree-rs-ext/package.nix
+++ b/pkgs/by-name/os/ostree-rs-ext/package.nix
@@ -8,21 +8,20 @@
   openssl,
   zlib,
   ostree,
-  stdenv,
   util-linux,
   skopeo,
   gnutar,
   ima-evm-utils,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ostree-rs-ext";
   version = "0.10.6";
 
   src = fetchFromGitHub {
     owner = "ostreedev";
     repo = "ostree-rs-ext";
-    rev = "ostree-ext-v${version}";
+    rev = "ostree-ext-v${finalAttrs.version}";
     hash = "sha256-kk/icUevzKMpAQ6IoruUxuKwTxXHlKLrr63Hch1w7po=";
   };
 
@@ -31,7 +30,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
@@ -65,7 +64,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    wrapProgram "$out/bin/${meta.mainProgram}" --prefix PATH : ${
+    wrapProgram "$out/bin/${finalAttrs.meta.mainProgram}" --prefix PATH : ${
       lib.makeBinPath [
         util-linux
         skopeo
@@ -86,4 +85,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ nickcao ];
     mainProgram = "ostree-ext-cli";
   };
-}
+})
diff --git a/pkgs/by-name/pr/proxmox-backup-client/package.nix b/pkgs/by-name/pr/proxmox-backup-client/package.nix
index d36199f7ee0e..f31b411036bd 100644
--- a/pkgs/by-name/pr/proxmox-backup-client/package.nix
+++ b/pkgs/by-name/pr/proxmox-backup-client/package.nix
@@ -54,7 +54,7 @@ let
   };
 in
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   inherit pname version;
 
   srcs = [
@@ -80,7 +80,7 @@ rustPlatform.buildRustPackage {
   ];
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
     rm .cargo/config.toml
 
     # avoid some unnecessary dependencies, stemming from greedy linkage by rustc
@@ -162,4 +162,4 @@ rustPlatform.buildRustPackage {
     platforms = lib.platforms.linux;
     mainProgram = "proxmox-backup-client";
   };
-}
+})
diff --git a/pkgs/by-name/re/rewrk/package.nix b/pkgs/by-name/re/rewrk/package.nix
index 6e866499ef5f..bd4938f37920 100644
--- a/pkgs/by-name/re/rewrk/package.nix
+++ b/pkgs/by-name/re/rewrk/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   meta = {
diff --git a/pkgs/by-name/ro/rot8/package.nix b/pkgs/by-name/ro/rot8/package.nix
index ebb591f17969..110b4cc8a191 100644
--- a/pkgs/by-name/ro/rot8/package.nix
+++ b/pkgs/by-name/ro/rot8/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   meta = {
diff --git a/pkgs/by-name/ru/runiq/package.nix b/pkgs/by-name/ru/runiq/package.nix
index 710f3c6c802f..2a2a069ac084 100644
--- a/pkgs/by-name/ru/runiq/package.nix
+++ b/pkgs/by-name/ru/runiq/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "runiq";
   version = "2.0.0-unstable-2024-08-19";
 
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   meta = {
@@ -28,4 +28,4 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
diff --git a/pkgs/by-name/ru/rustc-demangle/package.nix b/pkgs/by-name/ru/rustc-demangle/package.nix
index 5106a9999ead..7ea44d80f37d 100644
--- a/pkgs/by-name/ru/rustc-demangle/package.nix
+++ b/pkgs/by-name/ru/rustc-demangle/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   postInstall = ''
diff --git a/pkgs/by-name/ru/rusty-bash/package.nix b/pkgs/by-name/ru/rusty-bash/package.nix
index 9b21227fe1b0..5ef3fcdbd973 100644
--- a/pkgs/by-name/ru/rusty-bash/package.nix
+++ b/pkgs/by-name/ru/rusty-bash/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    cp ${./Cargo.lock} ./Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} ./Cargo.lock
   '';
 
   cargoLock.lockFile = ./Cargo.lock;
diff --git a/pkgs/by-name/sa/sapling/package.nix b/pkgs/by-name/sa/sapling/package.nix
index 9c698f495815..b79209bfd588 100644
--- a/pkgs/by-name/sa/sapling/package.nix
+++ b/pkgs/by-name/sa/sapling/package.nix
@@ -101,7 +101,7 @@ let
   };
 in
 # Builds the main `sl` binary and its Python extensions
-python312Packages.buildPythonApplication {
+python312Packages.buildPythonApplication (finalAttrs: {
   format = "setuptools";
   pname = "sapling";
   inherit src version;
@@ -122,7 +122,7 @@ python312Packages.buildPythonApplication {
   };
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
 
     substituteInPlace sapling/thirdparty/pysocks/setup.py \
       --replace-fail 'os.path.dirname(__file__)' "\"$out/lib/${python312Packages.python.libPrefix}/site-packages/sapling/thirdparty/pysocks\""
@@ -200,4 +200,4 @@ python312Packages.buildPythonApplication {
     platforms = lib.platforms.unix;
     mainProgram = "sl";
   };
-}
+})
diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
index c19dfb46cd01..216bd4069d59 100644
--- a/pkgs/by-name/sc/screen-pipe/package.nix
+++ b/pkgs/by-name/sc/screen-pipe/package.nix
@@ -12,14 +12,14 @@
   alsa-lib,
   libxcb,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "screen-pipe";
   version = "0.1.48";
 
   src = fetchFromGitHub {
     owner = "screenpipe";
     repo = "screenpipe";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-rWKRCqWFuPO84C52mMrrS4euD6XdJU8kqZsAz28+vWE=";
   };
 
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
@@ -69,4 +69,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ ];
     mainProgram = "screen-pipe";
   };
-}
+})
diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index de6b473e9ae7..8967c6e994d3 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -34,7 +34,7 @@ let
     cargoLock.lockFile = ./Cargo.lock;
 
     postPatch = ''
-      cp ${./Cargo.lock} Cargo.lock
+      cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
     '';
 
     cargoBuildFlags = [
diff --git a/pkgs/by-name/su/sus-compiler/package.nix b/pkgs/by-name/su/sus-compiler/package.nix
index f23757a12818..4de84a4de2b8 100644
--- a/pkgs/by-name/su/sus-compiler/package.nix
+++ b/pkgs/by-name/su/sus-compiler/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   # Do the install version check only on stable versions of this compiler, when the build platform
diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index d3111db09393..2a2f9a095a52 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
     chmod +w ../bindings.h
   '';
 
diff --git a/pkgs/by-name/te/techmino/libcoldclear.nix b/pkgs/by-name/te/techmino/libcoldclear.nix
index fd805ef21d50..bbe26c5fb549 100644
--- a/pkgs/by-name/te/techmino/libcoldclear.nix
+++ b/pkgs/by-name/te/techmino/libcoldclear.nix
@@ -15,7 +15,7 @@ let
   };
 in
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libcoldclear";
   version = "0.1.0";
 
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage {
     sed -i 's%git = "https://github.com/MinusKelvin/pcf", rev = "64cd955"%path = "../pcf"%g' */Cargo.toml
     ln -s ${pcf} pcf
     cd c-api
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   cargoLock = {
@@ -48,4 +48,4 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ chayleaf ];
   };
-}
+})
diff --git a/pkgs/by-name/te/termbg/package.nix b/pkgs/by-name/te/termbg/package.nix
index 2ec2d99a6cfb..7d2cf12d31ad 100644
--- a/pkgs/by-name/te/termbg/package.nix
+++ b/pkgs/by-name/te/termbg/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/by-name/te/terracotta/package.nix b/pkgs/by-name/te/terracotta/package.nix
index 5742cd787dbc..c2c22b44ce07 100644
--- a/pkgs/by-name/te/terracotta/package.nix
+++ b/pkgs/by-name/te/terracotta/package.nix
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # remove android-specific git dependency
     sed -i '/EasyTier.git/d' Cargo.toml
 
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     daemon_plist="$out/Library/LaunchAgents/org.nixos.terracotta.daemon.plist"
diff --git a/pkgs/by-name/to/toml2nix/package.nix b/pkgs/by-name/to/toml2nix/package.nix
index 9496fd5b5491..a83211f2042e 100644
--- a/pkgs/by-name/to/toml2nix/package.nix
+++ b/pkgs/by-name/to/toml2nix/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
index fa7cfbd8cc89..db6775be8a6f 100644
--- a/pkgs/by-name/vi/vidmerger/package.nix
+++ b/pkgs/by-name/vi/vidmerger/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   # Running cargo test -- . fails because it expects to have two mp4 files so that it can test the video merging functionalities
diff --git a/pkgs/by-name/vt/vtracer/package.nix b/pkgs/by-name/vt/vtracer/package.nix
index 4cd86c1a5e8e..26d4faa4caf9 100644
--- a/pkgs/by-name/vt/vtracer/package.nix
+++ b/pkgs/by-name/vt/vtracer/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   meta = {
diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index fd7b00c1cb61..8ffb97662675 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs .
 
-    cp ${./Cargo.lock} ${finalAttrs.cargoRoot}/Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} ${finalAttrs.cargoRoot}/Cargo.lock
 
     # The build system looks for `/usr/bin/python3`. It falls back
     # gracefully if it’s not found, but let’s dodge the potential
diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
index 7f81b18f57a0..c7ab4d40bcf8 100644
--- a/pkgs/by-name/wc/wcc/package.nix
+++ b/pkgs/by-name/wc/wcc/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
     sed -i src/wsh/include/libwitch/wsh.h src/wsh/scripts/INDEX \
       -e "s#/usr/share/wcc#$out/share/wcc#"
 
diff --git a/pkgs/by-name/wi/witx-codegen/package.nix b/pkgs/by-name/wi/witx-codegen/package.nix
index 2f64e64756c9..d7245d2372a2 100644
--- a/pkgs/by-name/wi/witx-codegen/package.nix
+++ b/pkgs/by-name/wi/witx-codegen/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Upstream does not provide a Cargo.lock file
   cargoLock.lockFile = ./Cargo.lock;
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/xh/xhosts/package.nix b/pkgs/by-name/xh/xhosts/package.nix
index 3a2ddd582d37..22be7e05d1b1 100644
--- a/pkgs/by-name/xh/xhosts/package.nix
+++ b/pkgs/by-name/xh/xhosts/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nss-xhosts";
   version = "0-unstable-2023-12-30";
 
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   postFixup = "mv $out/lib/*.so $out/lib/libnss_xhosts.so.2";
@@ -33,4 +33,4 @@ rustPlatform.buildRustPackage {
     mainProgram = "nss-xhosts";
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix
index 9952bcf85764..c194d5437d60 100644
--- a/pkgs/by-name/zr/zram-generator/package.nix
+++ b/pkgs/by-name/zr/zram-generator/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
     substituteInPlace Makefile \
       --replace-fail 'target/$(BUILDTYPE)' 'target/${stdenv.hostPlatform.rust.rustcTargetSpec}/$(BUILDTYPE)'
     substituteInPlace src/generator.rs \
diff --git a/pkgs/development/python-modules/base2048/default.nix b/pkgs/development/python-modules/base2048/default.nix
index 693e4af50a9f..78443975a479 100644
--- a/pkgs/development/python-modules/base2048/default.nix
+++ b/pkgs/development/python-modules/base2048/default.nix
@@ -11,7 +11,7 @@
   rustPlatform,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "base2048";
   version = "0.1.3";
   pyproject = true;
@@ -19,14 +19,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ionite34";
     repo = "base2048";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-OXlfycJB1IrW2Zq0xPDGjjwCdRTWtX/ixPGWcd+YjAg=";
   };
 
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
@@ -49,8 +49,8 @@ buildPythonPackage rec {
   meta = {
     description = "Binary encoding with base-2048 in Python with Rust";
     homepage = "https://github.com/ionite34/base2048";
-    changelog = "https://github.com/ionite34/base2048/releases/tag/v${version}";
+    changelog = "https://github.com/ionite34/base2048/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/breezy/default.nix b/pkgs/development/python-modules/breezy/default.nix
index 396766f72055..0efcf2d2eeee 100644
--- a/pkgs/development/python-modules/breezy/default.nix
+++ b/pkgs/development/python-modules/breezy/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/fastuuid/default.nix b/pkgs/development/python-modules/fastuuid/default.nix
index 8c4cbe6d623f..691efcf0c8ed 100644
--- a/pkgs/development/python-modules/fastuuid/default.nix
+++ b/pkgs/development/python-modules/fastuuid/default.nix
@@ -7,7 +7,7 @@
   rustPlatform,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fastuuid";
   version = "0.14.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "fastuuid";
     repo = "fastuuid";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-EXyd94NR4P+FLPxDCa3LmwfpIHwGduoaPL0qULqcj00=";
   };
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
@@ -44,10 +44,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/fastuuid/fastuuid/releases/tag/${src.tag}";
+    changelog = "https://github.com/fastuuid/fastuuid/releases/tag/${finalAttrs.src.tag}";
     description = "CPython bindings to Rust's UUID library";
     homepage = "https://github.com/fastuuid/fastuuid";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/graspologic-native/default.nix b/pkgs/development/python-modules/graspologic-native/default.nix
index e191f6dd0022..ba4be1cdd236 100644
--- a/pkgs/development/python-modules/graspologic-native/default.nix
+++ b/pkgs/development/python-modules/graspologic-native/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "graspologic-native";
   version = "1.2.5";
   pyproject = true;
@@ -15,14 +15,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "graspologic-org";
     repo = "graspologic-native";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-JIFg+JIxRKXgWLAGgOyKZTe2gXa8wZW5pEubTBLqwmQ=";
   };
 
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   buildAndTestSubdir = "packages/pyo3";
@@ -47,4 +47,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/jellyfish/default.nix b/pkgs/development/python-modules/jellyfish/default.nix
index 44e5a50d1bd1..adaf798c7b4b 100644
--- a/pkgs/development/python-modules/jellyfish/default.nix
+++ b/pkgs/development/python-modules/jellyfish/default.nix
@@ -9,7 +9,7 @@
   unicodecsv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jellyfish";
   version = "1.2.1";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jamesturk";
     repo = "jellyfish";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-jKz7FYzV66TUkJZfWDTy8GXmTZ6SU5jEdtkjYLDfS/8=";
   };
 
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   build-system = [
@@ -46,8 +46,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for doing approximate and phonetic matching of strings";
     homepage = "https://github.com/jamesturk/jellyfish";
-    changelog = "https://github.com/jamesturk/jellyfish/releases/tag/v${version}";
+    changelog = "https://github.com/jamesturk/jellyfish/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ koral ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/jiter/default.nix b/pkgs/development/python-modules/jiter/default.nix
index 2eebf0726e50..723dc5ab4b0c 100644
--- a/pkgs/development/python-modules/jiter/default.nix
+++ b/pkgs/development/python-modules/jiter/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
diff --git a/pkgs/development/python-modules/kbnf/default.nix b/pkgs/development/python-modules/kbnf/default.nix
index fa60abf8505c..71299e0fc331 100644
--- a/pkgs/development/python-modules/kbnf/default.nix
+++ b/pkgs/development/python-modules/kbnf/default.nix
@@ -8,7 +8,7 @@
   torch,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kbnf";
   version = "0.4.2";
   pyproject = true;
@@ -16,13 +16,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Dan-wanna-M";
     repo = "kbnf";
-    rev = "v${version}-python";
+    rev = "v${finalAttrs.version}-python";
     hash = "sha256-reefuqS0eExky9qtxBTqwxnZgK8AWFfkrN+VL/lFLyg=";
   };
 
   # Manually unarchived from tarball from pypi
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   cargoDeps = rustPlatform.importCargoLock {
@@ -60,4 +60,4 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [ BatteredBunny ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/py-rust-stemmers/default.nix b/pkgs/development/python-modules/py-rust-stemmers/default.nix
index a9af333fbff2..6e076cfde6df 100644
--- a/pkgs/development/python-modules/py-rust-stemmers/default.nix
+++ b/pkgs/development/python-modules/py-rust-stemmers/default.nix
@@ -9,7 +9,7 @@
   rustc,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "py-rust-stemmers";
   version = "0.1.5";
   pyproject = true;
@@ -17,14 +17,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "qdrant";
     repo = "py-rust-stemmers";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-WpTbS8XoOKhyyt1/YGagulopFKiqNI0ETkhjpiX0TL8=";
   };
 
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   build-system = [
@@ -42,4 +42,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/pycrdt/default.nix b/pkgs/development/python-modules/pycrdt/default.nix
index ed39f31474bd..7d152e61cc80 100644
--- a/pkgs/development/python-modules/pycrdt/default.nix
+++ b/pkgs/development/python-modules/pycrdt/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   postPatch = ''
-    cp ${./Cargo.lock} Cargo.lock
+    cp ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
diff --git a/pkgs/development/python-modules/pyheck/default.nix b/pkgs/development/python-modules/pyheck/default.nix
index cb4dd01bfd0e..84c404b23d0d 100644
--- a/pkgs/development/python-modules/pyheck/default.nix
+++ b/pkgs/development/python-modules/pyheck/default.nix
@@ -11,7 +11,7 @@
   stdenv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyheck";
   version = "0.1.5";
   pyproject = true;
@@ -19,14 +19,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "kevinheavey";
     repo = "pyheck";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-mfXkrCbBaJ0da+taKJvfyU5NS43tYJWqtTUXiCLVoGQ=";
   };
 
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
@@ -46,8 +46,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings for heck, the Rust case conversion library";
     homepage = "https://github.com/kevinheavey/pyheck";
-    changelog = "https://github.com/kevinheavey/pyheck/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/kevinheavey/pyheck/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/python-flirt/default.nix b/pkgs/development/python-modules/python-flirt/default.nix
index dc553a334dea..7d26ad1a2259 100644
--- a/pkgs/development/python-modules/python-flirt/default.nix
+++ b/pkgs/development/python-modules/python-flirt/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = with rustPlatform; [
diff --git a/pkgs/development/python-modules/safetensors/default.nix b/pkgs/development/python-modules/safetensors/default.nix
index 8e88ba6a37c1..ea2119f0c349 100644
--- a/pkgs/development/python-modules/safetensors/default.nix
+++ b/pkgs/development/python-modules/safetensors/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
   cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/slixmpp/default.nix b/pkgs/development/python-modules/slixmpp/default.nix
index 5ccb3d18885a..c6480fdc1902 100644
--- a/pkgs/development/python-modules/slixmpp/default.nix
+++ b/pkgs/development/python-modules/slixmpp/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} Cargo.lock
   '';
 
   build-system = [
diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
index 9db87b7f8bd9..83a9bc16280e 100644
--- a/pkgs/tools/misc/android-tools/default.nix
+++ b/pkgs/tools/misc/android-tools/default.nix
@@ -26,12 +26,12 @@ let
   pythonEnv = python3.withPackages (ps: [ ps.protobuf ]);
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "android-tools";
   version = "37.0.1";
 
   src = fetchurl {
-    url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
+    url = "https://github.com/nmeum/android-tools/releases/download/${finalAttrs.version}/android-tools-${finalAttrs.version}.tar.xz";
     hash = "sha256-v5ZH3Zzf6/lUB2XAdcACtKViuukR0ibvR75Ns4o3zAM=";
   };
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   cargoRoot = "vendor/adb/client/adbmdns";
 
   postPatch = ''
-    ln -s ${./Cargo.lock} vendor/adb/client/adbmdns/Cargo.lock
+    ln -s ${finalAttrs.cargoDeps.lockFile} vendor/adb/client/adbmdns/Cargo.lock
   '';
 
   nativeBuildInputs = [
@@ -100,4 +100,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     teams = [ lib.teams.android ];
   };
-}
+})
diff --git a/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix b/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix
index 5a7649691575..b55b6cfc90b6 100644
--- a/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix
+++ b/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix
@@ -6,14 +6,14 @@
   python3,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   version = builtins.readFile (aflplusplus.src + "/nyx_mode/LIBNYX_VERSION");
   pname = "libnyx";
 
   src = aflplusplus.src;
   postUnpack = ''
     sourceRoot="$sourceRoot/nyx_mode/libnyx/libnyx"
-    cp ${./Cargo.lock} "$sourceRoot/Cargo.lock"
+    cp ${finalAttrs.cargoDeps.lockFile} "$sourceRoot/Cargo.lock"
   '';
 
   cargoLock = {
@@ -36,4 +36,4 @@ rustPlatform.buildRustPackage {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ekzyis ];
   };
-}
+})
