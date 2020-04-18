From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_treewide:_don=E2=80=99t_manually_set_LIBCLANG=5FPAT?= =?utf-8?q?H?=
Date: Sat, 18 Apr 2020 10:18:06 +0000
Message-ID: <85489.patch.920266a49802@nixpkgs.nixlore.dev>
In-Reply-To: <85489@nixpkgs.nixlore.dev>
References: <85489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85489/commits/920266a4980294daee82551f326f38edcf9140e1
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is set by clang’s setup-hook.
---
 pkgs/applications/version-management/pijul/default.nix | 3 +--
 pkgs/development/interpreters/wasmtime/default.nix     | 1 -
 pkgs/development/tools/rq/default.nix                  | 1 -
 pkgs/development/tools/rust/bindgen/default.nix        | 4 ----
 pkgs/development/tools/rust/cargo-expand/default.nix   | 2 --
 pkgs/tools/backup/rdedup/default.nix                   | 8 ++------
 pkgs/tools/security/sequoia/default.nix                | 4 +---
 7 files changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index 74b793f0e77b..f37704f55fd4 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -40,6 +40,7 @@ in rustPlatform.buildRustPackage rec {
   '';
 
   nativeBuildInputs = [ pkgconfig clang ];
+  bulidInputs = [ libclang ];
 
   postInstall = ''
     mkdir -p $out/share/{bash-completion/completions,zsh/site-functions,fish/vendor_completions.d}
@@ -48,8 +49,6 @@ in rustPlatform.buildRustPackage rec {
     $out/bin/pijul generate-completions --fish > $out/share/fish/vendor_completions.d/pijul.fish
   '';
 
-  LIBCLANG_PATH = libclang + "/lib";
-
   buildInputs = [ openssl libsodium nettle_34 libclang ] ++ stdenv.lib.optionals stdenv.isDarwin
     (with darwin.apple_sdk.frameworks; [ CoreServices Security ]);
 
diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index 6bb17e70958c..0ef689fa3a1f 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -17,7 +17,6 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ python cmake clang ];
   buildInputs = [ llvmPackages.libclang ] ++
    lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
-  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
 
   doCheck = false; # https://github.com/bytecodealliance/wasmtime/issues/1197
 
diff --git a/pkgs/development/tools/rq/default.nix b/pkgs/development/tools/rq/default.nix
index 5fe73ed33f0a..add1d2847945 100644
--- a/pkgs/development/tools/rq/default.nix
+++ b/pkgs/development/tools/rq/default.nix
@@ -16,7 +16,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ llvmPackages.clang-unwrapped v8 ];
 
   configurePhase = ''
-    export LIBCLANG_PATH="${llvmPackages.clang-unwrapped}/lib"
     export V8_SOURCE="${v8}"
   '';
 
diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
index 2ca4b8070aaa..fea6a4115505 100644
--- a/pkgs/development/tools/rust/bindgen/default.nix
+++ b/pkgs/development/tools/rust/bindgen/default.nix
@@ -22,10 +22,6 @@ rustPlatform.buildRustPackage rec {
 
   propagatedBuildInputs = [ clang ]; # to populate NIX_CXXSTDLIB_COMPILE
 
-  configurePhase = ''
-    export LIBCLANG_PATH="${libclang}/lib"
-  '';
-
   postInstall = ''
     mv $out/bin/{bindgen,.bindgen-wrapped};
     substituteAll ${./wrapper.sh} $out/bin/bindgen
diff --git a/pkgs/development/tools/rust/cargo-expand/default.nix b/pkgs/development/tools/rust/cargo-expand/default.nix
index 73dcb96201ed..cb37d7211e98 100644
--- a/pkgs/development/tools/rust/cargo-expand/default.nix
+++ b/pkgs/development/tools/rust/cargo-expand/default.nix
@@ -16,8 +16,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ llvmPackages.libclang ]
     ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
 
-  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
-
   meta = with stdenv.lib; {
     description = "A utility and Cargo subcommand designed to let people expand macros in their Rust source code";
     homepage = "https://github.com/dtolnay/cargo-expand";
diff --git a/pkgs/tools/backup/rdedup/default.nix b/pkgs/tools/backup/rdedup/default.nix
index e2d415d92f6a..56e09f117996 100644
--- a/pkgs/tools/backup/rdedup/default.nix
+++ b/pkgs/tools/backup/rdedup/default.nix
@@ -19,14 +19,10 @@ rustPlatform.buildRustPackage rec {
     ./v3.1.1-fix-Cargo.lock.patch
   ];
 
-  nativeBuildInputs = [ pkgconfig llvmPackages.libclang clang ];
-  buildInputs = [ openssl libsodium lzma ]
+  nativeBuildInputs = [ pkgconfig clang ];
+  buildInputs = [ openssl libsodium lzma llvmPackages.libclang ]
     ++ (stdenv.lib.optional stdenv.isDarwin Security);
 
-  configurePhase = ''
-    export LIBCLANG_PATH="${llvmPackages.libclang}/lib"
-  '';
-
   meta = with stdenv.lib; {
     description = "Data deduplication with compression and public key encryption";
     homepage = "https://github.com/dpc/rdedup";
diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
index e6081fbf472d..1f1bcb247a80 100644
--- a/pkgs/tools/security/sequoia/default.nix
+++ b/pkgs/tools/security/sequoia/default.nix
@@ -25,7 +25,6 @@ rustPlatform.buildRustPackage rec {
     cargo
     rustc
     git
-    llvmPackages.libclang
     llvmPackages.clang
     ensureNewerSourcesForZipFilesHook
     capnproto
@@ -42,6 +41,7 @@ rustPlatform.buildRustPackage rec {
     openssl
     sqlite
     nettle
+    llvmPackages.libclang
   ] ++ lib.optionals pythonSupport [ pythonPackages.python pythonPackages.cffi ]
     ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ]
   ;
@@ -54,8 +54,6 @@ rustPlatform.buildRustPackage rec {
     "build-release"
   ];
 
-  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
-
   postPatch = ''
     # otherwise, the check fails because we delete the `.git` in the unpack phase
     substituteInPlace openpgp-ffi/Makefile \
