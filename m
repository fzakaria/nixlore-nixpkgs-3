From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_treewide:_don=E2=80=99t_manually_set_LIBCLANG=5FPAT?= =?utf-8?q?H?=
Date: Thu, 29 Aug 2019 20:07:36 +0000
Message-ID: <67725.patch.05c2bf725853@nixpkgs.nixlore.dev>
In-Reply-To: <67725@nixpkgs.nixlore.dev>
References: <67725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67725/commits/05c2bf725853304f63578e662965f4fcccdb6a57
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is set by clang’s setup-hook.
---
 pkgs/applications/version-management/pijul/default.nix | 3 +--
 pkgs/development/interpreters/wasmtime/default.nix     | 2 --
 pkgs/development/tools/rq/default.nix                  | 1 -
 pkgs/development/tools/rust/bindgen/default.nix        | 4 ----
 pkgs/development/tools/rust/cargo-expand/default.nix   | 2 --
 pkgs/tools/backup/rdedup/default.nix                   | 8 ++------
 pkgs/tools/security/sequoia/default.nix                | 4 +---
 7 files changed, 4 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index 180664d33863..0515fb64ee99 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -10,6 +10,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [ pkgconfig clang ];
+  bulidInputs = [ libclang ];
 
   postInstall = ''
     mkdir -p $out/share/{bash-completion/completions,zsh/site-functions,fish/vendor_completions.d}
@@ -18,8 +19,6 @@ rustPlatform.buildRustPackage rec {
     $out/bin/pijul generate-completions --fish > $out/share/fish/vendor_completions.d/pijul.fish
   '';
 
-  LIBCLANG_PATH = libclang + "/lib";
-
   buildInputs = [ openssl libsodium nettle libclang ] ++ stdenv.lib.optionals stdenv.isDarwin
     (with darwin.apple_sdk.frameworks; [ CoreServices Security ]);
 
diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index 90fc38afa061..4fcf1ecc3613 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -19,8 +19,6 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ python cmake clang ];
   buildInputs = [ llvmPackages.libclang ];
 
-  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
-
   meta = with lib; {
     description = "Standalone JIT-style runtime for WebAsssembly, using Cranelift";
     homepage = https://github.com/CraneStation/wasmtime;
diff --git a/pkgs/development/tools/rq/default.nix b/pkgs/development/tools/rq/default.nix
index 72b9406211cb..5a5f3643d344 100644
--- a/pkgs/development/tools/rq/default.nix
+++ b/pkgs/development/tools/rq/default.nix
@@ -18,7 +18,6 @@ buildRustPackage rec {
   buildInputs = [ llvmPackages.clang-unwrapped v8 ];
 
   configurePhase = ''
-    export LIBCLANG_PATH="${llvmPackages.clang-unwrapped}/lib"
     export V8_SOURCE="${v8}"
   '';
 
diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
index df782d935157..b6f85cf0dfd7 100644
--- a/pkgs/development/tools/rust/bindgen/default.nix
+++ b/pkgs/development/tools/rust/bindgen/default.nix
@@ -20,10 +20,6 @@ rustPlatform.buildRustPackage rec {
 
   propagatedBuildInputs = [ clang ]; # to populate NIX_CXXSTDLIB_COMPILE
 
-  configurePhase = ''
-    export LIBCLANG_PATH="${libclang}/lib"
-  '';
-
   postInstall = ''
     mv $out/bin/{bindgen,.bindgen-wrapped};
     substituteAll ${./wrapper.sh} $out/bin/bindgen
diff --git a/pkgs/development/tools/rust/cargo-expand/default.nix b/pkgs/development/tools/rust/cargo-expand/default.nix
index 43b3a88f6ee3..67ad0ac7fb24 100644
--- a/pkgs/development/tools/rust/cargo-expand/default.nix
+++ b/pkgs/development/tools/rust/cargo-expand/default.nix
@@ -16,8 +16,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ llvmPackages.libclang ]
     ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
 
-  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
-
   meta = with stdenv.lib; {
     description = "A utility and Cargo subcommand designed to let people expand macros in their Rust source code";
     homepage = https://github.com/dtolnay/cargo-expand;
diff --git a/pkgs/tools/backup/rdedup/default.nix b/pkgs/tools/backup/rdedup/default.nix
index e0ac2c3f2328..82881eb67048 100644
--- a/pkgs/tools/backup/rdedup/default.nix
+++ b/pkgs/tools/backup/rdedup/default.nix
@@ -19,14 +19,10 @@ rustPlatform.buildRustPackage rec {
     ./v3.1.1-fix-Cargo.lock.patch
   ];
 
-  nativeBuildInputs = [ pkgconfig llvmPackages.libclang clang_39 ];
-  buildInputs = [ openssl libsodium lzma ]
+  nativeBuildInputs = [ pkgconfig clang_39 ];
+  buildInputs = [ openssl libsodium lzma llvmPackages.libclang ]
     ++ (stdenv.lib.optional stdenv.isDarwin Security);
 
-  configurePhase = ''
-    export LIBCLANG_PATH="${llvmPackages.libclang}/lib"
-  '';
-
   meta = with stdenv.lib; {
     description = "Data deduplication with compression and public key encryption";
     homepage = https://github.com/dpc/rdedup;
diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
index 5d9ffca69375..c9cbc16be63f 100644
--- a/pkgs/tools/security/sequoia/default.nix
+++ b/pkgs/tools/security/sequoia/default.nix
@@ -25,7 +25,6 @@ rustPlatform.buildRustPackage rec {
     cargo
     rustc
     git
-    llvmPackages.libclang
     llvmPackages.clang
     ensureNewerSourcesForZipFilesHook
   ] ++
@@ -42,6 +41,7 @@ rustPlatform.buildRustPackage rec {
     sqlite
     nettle
     capnproto
+    llvmPackages.libclang
   ]
     ++ lib.optionals pythonSupport [ pythonPackages.python pythonPackages.cffi ]
     ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ]
@@ -55,8 +55,6 @@ rustPlatform.buildRustPackage rec {
     "build-release"
   ];
 
-  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
-
   postPatch = ''
     # otherwise, the check fails because we delete the `.git` in the unpack phase
     substituteInPlace openpgp-ffi/Makefile \
