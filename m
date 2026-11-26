From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] scx.rustcheds: 1.1.4 -> 1.1.5
Date: Thu, 26 Nov 2026 14:40:31 +0000
Message-ID: <593662.patch.021f59231c04@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/021f59231c04fd082adf27db6e179d6b2d1bdca6
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144031.j4qor5attdq9TYM5scJ-bavN6TVl96zABp_QWmazbss@z>

---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 86 +++++++++++++++----
 1 file changed, 68 insertions(+), 18 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index cd5f2678bccd..a2b1c314d337 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -1,50 +1,84 @@
 {
   lib,
   stdenv,
-  rustPlatform,
-  llvmPackages_22, # scx_mavd fails to build on clang <= 21. FIXME: Remove once llvmPackages defaults to clang >= 22
+  rust,
+  symlinkJoin,
+  makeRustPlatform,
+  bpf-linker,
   pkg-config,
   installShellFiles,
   elfutils,
   zlib,
   zstd,
   fetchFromGitHub,
+  fetchpatch2,
   protobuf,
-  libseccomp,
   nix-update-script,
   nixosTests,
   openssl,
+  removeReferencesTo,
 }:
+let
+  rustPackages = rust.packages.stable;
+  inherit (rustPackages.rustc) llvmPackages;
+  inherit (rustPackages.rustPlatform) rustLibSrc;
+  sysroot = symlinkJoin {
+    name = "rustc-sysroot-with-libsrc";
+    paths = [ rustPackages.rustc-unwrapped ];
+    postBuild = ''
+      mkdir -p $out/lib/rustlib/src/rust
+      ln -s ${rustLibSrc} $out/lib/rustlib/src/rust/library
+    '';
+  };
+  rustcWithLibSrc = rustPackages.rustc.override {
+    inherit sysroot;
+  };
+  rustPlatform = makeRustPlatform {
+    rustc = rustcWithLibSrc;
+    inherit (rustPackages) cargo;
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx_rustscheds";
-  version = "1.1.4";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "sched-ext";
     repo = "scx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V+YokID74tDLR1urSeinsX3HePLBP9HFeo/NYMolH1A=";
+    hash = "sha256-7UkjIKpuyqcCiS7lU0QedsmUdfmffrdISrH+a9YYNVk=";
   };
 
-  cargoHash = "sha256-ZXn8wko5rthNkpu6BaVciKDYb1CXUQvfSmH3iSSjLZ0=";
+  cargoHash = "sha256-ewOWDef+YKKbGBdImQUIpIm918T5hz2VCPAiCL0mLZ4=";
+
+  # remove next release
+  patches = [
+    (fetchpatch2 {
+      name = "refresh_rust_bpf_lockfiles.patch";
+      url = "https://github.com/sched-ext/scx/commit/bb91c83b0e4be49961ffe970a0874f18ff21cecb.patch?full_index=1";
+      hash = "sha256-fUVx2pDCaUpmtTFGjIYtu5nnXkrbBgqTUiny6r2E150=";
+    })
+  ];
 
   nativeBuildInputs = [
     pkg-config
     installShellFiles
     rustPlatform.bindgenHook
     protobuf
+    bpf-linker
+    llvmPackages.bintools-unwrapped
+    removeReferencesTo
   ];
 
   buildInputs = [
     elfutils
     zlib
     zstd
-    libseccomp
     openssl
   ];
 
   env = {
-    BPF_CLANG = lib.getExe llvmPackages_22.clang;
+    BPF_CLANG = lib.getExe llvmPackages.clang;
     RUSTFLAGS = lib.concatStringsSep " " [
       "-C relocation-model=pic"
       "-C link-args=-lelf"
@@ -62,19 +96,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # which is not available in the sandbox
   doCheck = false;
 
+  # required for rebuilding std for rust eBPF schedulers
+  postPatch = ''
+    cp -a ${rustPlatform.rustVendorSrc}/. "$cargoDepsCopy/source-registry-0/"
+  '';
+
   postInstall = ''
     # we don't need these
-    rm $out/bin/{scx_arena_selftests,vmlinux_docify,xtask}
+    rm $out/bin/{scx_arena_*selftests,vmlinux_docify,xtask}
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd scxtop \
       --bash <($out/bin/scxtop generate-completions --shell bash) \
       --fish <($out/bin/scxtop generate-completions --shell fish) \
       --zsh <($out/bin/scxtop generate-completions --shell zsh)
-    installShellCompletion --cmd scx_flow \
-      --bash <($out/bin/scx_flow --completions bash) \
-      --fish <($out/bin/scx_flow --completions fish) \
-      --zsh <($out/bin/scx_flow --completions zsh)
+    for sched in scx_flow scx_mlfq; do
+      installShellCompletion --cmd "$sched" \
+        --bash <("$out/bin/$sched" --completions bash) \
+        --fish <("$out/bin/$sched" --completions fish) \
+        --zsh <("$out/bin/$sched" --completions zsh)
+    done
   '';
 
   __structuredAttrs = true;
@@ -83,20 +124,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    cd $out/bin
+    pushd $out/bin
     found=(scx_*)
     if [[ "''${found[@]}" != "''${EXPECTED_SCHEDULERS[@]}" ]]; then
       echo "List of available schedulers changed, expected: ''${EXPECTED_SCHEDULERS[@]}, found: ''${found[@]}"
       exit 1
     fi
+    popd
 
     runHook postInstallCheck
   '';
 
+  postFixup = ''
+    for file in $out/bin/*; do
+      remove-references-to -t ${rustLibSrc} -t ${sysroot} $file
+    done
+  '';
+
   passthru.tests.basic = nixosTests.scx-loader;
   passthru.updateScript = nix-update-script { };
   passthru.schedulers = [
-    "scx_arena_libarena_selftests" # tool
     "scx_beerland"
     "scx_bpfland"
     "scx_cake"
@@ -114,10 +161,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "scx_mlfq"
     "scx_nitosis"
     "scx_p2dq"
+    "scx_panda"
     "scx_pandemonium"
-    "scx_rlfifo"
-    "scx_rustland"
+    "scx_rburst"
+    "scx_reevdf"
+    "scx_rlocal"
     "scx_rusty"
+    "scx_rvtime"
     "scx_tickless"
   ];
 
@@ -125,7 +175,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Sched-ext Rust userspace schedulers";
     longDescription = ''
       This includes Rust based schedulers such as
-      scx_rustland, scx_bpfland, scx_lavd, scx_layered, scx_rlfifo.
+      scx_bpfland, scx_lavd, scx_layered.
 
       ::: {.note}
       Sched-ext schedulers are only available on kernels version 6.12 or later.
