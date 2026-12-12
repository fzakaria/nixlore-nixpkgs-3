From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesh-llm: 0.80.0 -> 0.81.0, skippy-native-runtime: 0.80.0 -> 0.80.13
Date: Sat, 12 Dec 2026 08:51:56 +0000
Message-ID: <601200.patch.0108c30e9b69@nixpkgs.nixlore.dev>
In-Reply-To: <601200@nixpkgs.nixlore.dev>
References: <601200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601200/commits/0108c30e9b69ff75e6a4e913b1ae08100e89b7d4
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212085156.RECxGrnAxnALOfE2gcYhcKAsftHMfiBORPnniH7_iPA@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm/package.nix          | 69 +++++----------
 pkgs/by-name/me/mesh-llm/update.sh            | 16 ++--
 .../sk/skippy-native-runtime/package.nix      | 84 ++++++++-----------
 .../skippy-native-runtime/update-release.sh   | 24 +++---
 4 files changed, 83 insertions(+), 110 deletions(-)

diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
index cc1015f4cf75..5615a267f128 100644
--- a/pkgs/by-name/me/mesh-llm/package.nix
+++ b/pkgs/by-name/me/mesh-llm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   buildPackages,
+  fetchFromGitHub,
   fetchPnpmDeps,
   cacert,
   aws-lc,
@@ -11,11 +12,10 @@
   pnpm_10,
   pnpmConfigHook,
   pkg-config,
-  python3,
+  oniguruma,
   sqlite,
   curl,
   fetchurl,
-  gitMinimal,
   jq,
   versionCheckHook,
   skippy-native-runtime,
@@ -84,13 +84,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mesh-llm";
+  version = "0.81.0";
 
   __structuredAttrs = true;
-  # The runtime is built from the same MeshLLM release and shares its vendored crates.
-  inherit (runtime) version;
-  src = runtime.meshLlmSrc;
+  src = fetchFromGitHub {
+    owner = "Mesh-LLM";
+    repo = "mesh-llm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-50tsntWyH4K3rv51iyXxQZ2juhSuMj88iUhm16IOfD4=";
+  };
 
-  inherit (runtime.automation) cargoDeps;
+  cargoHash = "sha256-lj6wvSDKBi+qDHLDZ+skvXAiXnz7oxS/aGCz4cm9iqE=";
   cargoBuildFlags = [
     "--package"
     "mesh-llm"
@@ -99,39 +103,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # upstream's CI runs them: the release profile links every test binary with
   # LTO and one codegen unit, which needs more memory than a builder may have.
   checkType = "debug";
-  cargoTestFlags = [
-    "--workspace"
-    # The release automation tool: its tests need git, curl, Swift and network
-    # (see skippy-native-runtime's passthru.automation;
-    # https://github.com/Mesh-LLM/mesh-llm/issues/2740).
-    "--exclude"
-    "xtask"
-  ];
+  cargoTestFlags = [ "--workspace" ];
   checkFlags = [
-    # Runs the skippy-package-builder binary, which never loads the runtime:
-    # upstream builds and tests it statically, but the workspace-wide test run
-    # gives it the dynamic one
-    # (https://github.com/Mesh-LLM/mesh-llm/issues/2740). This package doesn't
-    # install it.
-    "--skip=inspect_local_gguf_does_not_prepare_download_caches"
-    # Expects a cancellation after 50 ms to land before a 200 ms deadline,
-    # which a loaded builder misses.
-    "--skip=deadline_cancellation_and_normal_exit_clean_only_owned_tree"
     # Uses a 2 s SSE response timeout across two test servers, which misses
     # under workspace test load on loaded builders.
     "--skip=logs_events_sends_semantic_replay_and_fans_out_live_updates"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Spawns the setuid /usr/bin/top, which the darwin sandbox refuses to run
-    # (https://github.com/Mesh-LLM/mesh-llm/issues/2740).
-    "--skip=macos_group_membership_inspects_setuid_member_without_eperm"
     # Spawns /bin/chmod and /bin/ls, which are absent in strict darwin
     # sandboxes (https://github.com/Mesh-LLM/mesh-llm/issues/2740).
     "--skip=a_replaced_file_does_not_take_the_directory_inherited_acl_on_macos"
-    # Compares `ls -le` output before and after: in the darwin sandbox the
-    # second listing sometimes shows the ACL entry's UUID instead of user:nobody
-    # (https://github.com/Mesh-LLM/mesh-llm/pull/3232).
-    "--skip=a_replaced_file_keeps_its_acl_on_macos"
     # Runs a copy of the test binary and deletes it; on the darwin builder the
     # process is reported gone right after the delete.
     "--skip=a_running_process_keeps_its_identity_when_its_executable_is_renamed_or_deleted"
@@ -156,9 +137,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  # Found through pkg-config by aws-lc-sys and rusqlite's libsqlite3-sys.
+  # Found through pkg-config by aws-lc-sys, rusqlite's libsqlite3-sys and
+  # tokenizers' onig_sys.
   buildInputs = [
     aws-lc
+    oniguruma
     sqlite
   ];
 
@@ -173,27 +156,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     (allow process-exec (literal "/bin/chmod") (literal "/bin/ls"))
   '';
 
-  # curl and python3 run the QA harnesses in scripts/, and runner-cleanup's
-  # tests create git worktrees. The analytics tests need a CA bundle: their
-  # HTTP client can't be built without roots
-  # (https://github.com/Mesh-LLM/mesh-llm/issues/2740).
-  nativeCheckInputs = [
-    cacert
-    curl
-    gitMinimal
-    python3
-  ];
+  # Some tests send loopback HTTP requests with reqwest, whose client can't be
+  # built without CA roots (https://github.com/Mesh-LLM/mesh-llm/issues/2740).
+  nativeCheckInputs = [ cacert ];
 
   preCheck = ''
-    patchShebangs scripts
     # Without debug info: the workspace's test binaries are large, and linking
     # several of them in parallel with it exhausts the builder's memory.
     export CARGO_PROFILE_DEV_DEBUG=0
-    # The tests that load the runtime find it here, and skippy-quantize's tests
-    # read the quantization table of the pinned llama.cpp from .deps/llama.cpp.
+    # The tests that load the runtime find it here.
     export MESH_LLM_NATIVE_RUNTIME_BUNDLE_DIR=${runtime}/share/mesh-llm/runtimes
-    mkdir -p .deps
-    ln -s ${runtime.src} .deps/llama.cpp
   '';
 
   postPatch = ''
@@ -202,6 +174,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   env = {
+    RUSTONIG_SYSTEM_LIBONIG = true;
     # nixpkgs' protoc instead of the prebuilt one from protoc-bin-vendored.
     PROTOC = lib.getExe' buildPackages.protobuf "protoc";
   };
@@ -246,7 +219,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # The bundle, its environment and the programs mesh-llm runs, for programs
     # that embed mesh-llm.
     inherit runtime runtimeEnvironment runtimePrograms;
-    # Also updates skippy-native-runtime, which pins the release.
+    # Also updates skippy-native-runtime to the Skippy release mesh-llm pins.
     updateScript = ./update.sh;
     tests = {
       # Upstream's package QA (Mesh-LLM/mesh-packaging): mesh-llm lists the
@@ -362,7 +335,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       `services.mesh-llm`.
     '';
     homepage = "https://github.com/Mesh-LLM/mesh-llm";
-    inherit (runtime.meta) changelog;
+    changelog = "https://github.com/Mesh-LLM/mesh-llm/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       asl20
       mit
diff --git a/pkgs/by-name/me/mesh-llm/update.sh b/pkgs/by-name/me/mesh-llm/update.sh
index 7e0542501f7e..a58a57d0394e 100755
--- a/pkgs/by-name/me/mesh-llm/update.sh
+++ b/pkgs/by-name/me/mesh-llm/update.sh
@@ -3,7 +3,7 @@
 # shellcheck shell=bash
 
 # Updates mesh-llm and skippy-native-runtime together: the runtime is built
-# from the same MeshLLM release and the llama.cpp release that release pins.
+# from the Skippy release that the mesh-llm release pins.
 
 set -euo pipefail
 
@@ -12,10 +12,16 @@ cd "$(git rev-parse --show-toplevel)"
 version="$(curl -sSfL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
   https://api.github.com/repos/Mesh-LLM/mesh-llm/releases/latest | jq -er '.tag_name | ltrimstr("v")')"
 
+# scripts/skippy-pin.sh prints the Skippy repository, commit and version.
+skippy_version="$(curl -sSfL "https://raw.githubusercontent.com/Mesh-LLM/mesh-llm/v$version/scripts/skippy-pin.sh" |
+  sed -n 's/^pin_version="\([0-9][0-9.]*\)"$/\1/p')"
+if [[ -z "$skippy_version" ]]; then
+  echo "mesh-llm $version pins no Skippy release in scripts/skippy-pin.sh" >&2
+  exit 1
+fi
+
 # The runtime's own script, found through its package file.
 runtime="$(nix-instantiate --eval -E 'with import ./. { }; skippy-native-runtime.meta.position' | tr -d '"' | cut -d: -f1)"
-"$(dirname "$runtime")/update-release.sh" "$version"
+"$(dirname "$runtime")/update-release.sh" "$skippy_version"
 
-# mesh-llm takes its version, source and cargo hash from the runtime; refresh the
-# web console's dependency hash.
-nix-update mesh-llm --version skip
+nix-update mesh-llm --version "$version"
diff --git a/pkgs/by-name/sk/skippy-native-runtime/package.nix b/pkgs/by-name/sk/skippy-native-runtime/package.nix
index 29980098c70f..1d2591179b6e 100644
--- a/pkgs/by-name/sk/skippy-native-runtime/package.nix
+++ b/pkgs/by-name/sk/skippy-native-runtime/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch2,
   autoAddDriverRunpath,
+  bashInteractive,
   cmake,
   ninja,
   pkg-config,
@@ -12,7 +13,6 @@
   python3,
   shaderc,
   nixosTests,
-  rustPlatform,
   spirv-headers,
   vulkan-headers,
   vulkan-loader,
@@ -40,15 +40,16 @@ assert lib.assertMsg (
   ] <= 1
 ) "skippy-native-runtime: at most one GPU backend may be enabled";
 let
-  # The MeshLLM release; mesh-llm's update script refreshes these hashes.
+  # The Skippy release mesh-llm pins; mesh-llm's update script refreshes these hashes.
   release = {
-    version = "0.80.0";
-    hash = "sha256-XvLNOr29Vew9lIU245htmTmvMxBtFgZc6H4acdeHg9E=";
+    version = "0.80.13";
+    hash = "sha256-fjLiQ3Mnzxx3HggT2ZSpPdaflYZ5XmeEZ1B/lyvWgNo=";
     # The bNNNNN tag of the llama.cpp commit this release pins.
-    llamaCppHash = "sha256-E+sPENtKV7VerB1TOOeDIsMbEdUQ2k+5AgLsM93TJjw=";
-    llamaCppBuild = "12340";
-    # Cargo vendor hash of the release's lockfile (shared with mesh-llm).
-    cargoHash = "sha256-IrwiVrsNmA395R3YqKTLkT0RBYGnx2gb0gaCW8Xvyfo=";
+    llamaCppHash = "sha256-hc4/BYzHJoWlbvrwUUKCQKZIP7dcDVtw0CPzEg/oloU=";
+    llamaCppBuild = "12843";
+    # The whisper.cpp commit this release pins, built into libllama for speech recognition.
+    whisperCppRev = "231638a0717b7822784297e5980965ffcec05810";
+    whisperCppHash = "sha256-9d0VAIgRkBkcinBQGSDdfK3ShBiFbziZrgEYYhtnRGs=";
   };
 
   inherit (lib) cmakeBool cmakeFeature optionals;
@@ -84,7 +85,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
-  # Upstream llama.cpp at the release MeshLLM pins, plus its patch queue.
+  # Upstream llama.cpp at the release Skippy pins, plus its patch queue.
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
@@ -156,7 +157,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # Apply the patch queue as upstream's scripts/prepare-llama.sh does
     # (core, model_support, generated; `git am --3way`).
-    llamaDir=${finalAttrs.passthru.meshLlmSrc}/skippy/llama_cpp
+    llamaDir=${finalAttrs.passthru.skippySrc}/llama_cpp
     patchDir=$llamaDir/patches
     queue=("$patchDir"/*.patch)
     for set in model_support generated; do
@@ -198,6 +199,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (cmakeBool "GGML_CPU_ALL_VARIANTS" true)
     (cmakeBool "GGML_BACKEND_DL" true)
     (cmakeFeature "GGML_BACKEND_DIR" "${placeholder "out"}/lib/ggml-backends")
+    # Speech recognition, on by default in upstream's builds (build-llama.sh).
+    (cmakeFeature "SKIPPY_WHISPER_SOURCE_DIR" "${finalAttrs.passthru.whisperCppSrc}")
   ]
   ++ optionals cudaSupport [
     (cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
@@ -219,11 +222,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   # last, after the postFixupHooks that patch runpaths, because mesh-llm checksums
   # every bundled file. --keep-runpath keeps the store paths after $ORIGIN;
   # --no-model-package-tool skips skippy-package-builder, an offline publishing tool
-  # mesh-llm doesn't call. The script also writes a release archive of the bundle,
-  # which the package doesn't need: it installs the unpacked bundle.
+  # mesh-llm doesn't call.
   preFixup = ''
     packageNativeRuntime() {
-      cp -r ${finalAttrs.passthru.meshLlmSrc} mesh-llm && chmod -R u+w mesh-llm
+      cp -r ${finalAttrs.passthru.skippySrc} skippy && chmod -R u+w skippy
       ${lib.optionalString (gpuBackendLib != null) ''
         # The GPU benchmark tool links with the runpath of the backend it measures
         # (driver libraries included); --keep-runpath keeps it after $ORIGIN.
@@ -232,7 +234,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       ${lib.optionalString cudaSupport ''
         # Upstream's CUDA bundles carry libcudart and its license for that tool.
         export CUDA_LIBRARY_PATH=${cudaPackages.cuda_cudart}/lib
-        export MESH_LLM_CUDA_LICENSE_FILE=${cudaPackages.cuda_cudart}/LICENSE
+        export SKIPPY_CUDA_LICENSE_FILE=${cudaPackages.cuda_cudart}/LICENSE
         # The tool's GPU architectures, as the backend's.
         export LLAMA_STAGE_CUDA_ARCHITECTURES="${cudaPackages.flags.cmakeCudaArchitecturesString}"
       ''}
@@ -241,56 +243,44 @@ effectiveStdenv.mkDerivation (finalAttrs: {
         export HIPCC=${rocmPackages.clr}/bin/hipcc
         export LLAMA_STAGE_AMDGPU_TARGETS="${lib.concatStringsSep ";" rocmGpuTargets}"
       ''}
-      # The script runs upstream's automation (manifest, versions, runtime deps).
-      export MESH_LLM_AUTOMATION_BIN=${lib.getExe finalAttrs.passthru.automation}
       # The top rank: mesh-llm prefers this bundle over upstream's downloads.
-      export MESH_LLM_NATIVE_RUNTIME_RANK=1000
+      export SKIPPY_NATIVE_RUNTIME_RANK=1000
+      # Only the unpacked bundle, without upstream's release archive.
+      export SKIPPY_NATIVE_RUNTIME_ARCHIVE=0
       mkdir core && cp -P $out/lib/lib*${effectiveStdenv.hostPlatform.extensions.sharedLibrary}* core/
-      LLAMA_STAGE_BUILD_DIR=$PWD/core \
-        bash mesh-llm/skippy/scripts/package-native-runtime.sh --backend ${backend} \
+      patchShebangs skippy/scripts
+      # The bundle carries llama.cpp's license, read from the llama.cpp checkout.
+      # The script uses compgen, which the non-interactive bash lacks.
+      LLAMA_STAGE_BUILD_DIR=$PWD/core LLAMA_WORKDIR=${finalAttrs.src} \
+        ${lib.getExe bashInteractive} skippy/scripts/package-native-runtime.sh --backend ${backend} \
           --keep-runpath --no-model-package-tool --out $out/share/mesh-llm/runtimes \
           --id-suffix nixpkgs
-      rm $out/share/mesh-llm/runtimes/*.tar.gz*
     }
     postFixupHooks+=(packageNativeRuntime)
   '';
 
   passthru = {
     inherit backend;
-    # Upstream's automation tool (xtask), which package-native-runtime.sh calls.
-    automation = rustPlatform.buildRustPackage {
-      pname = "mesh-llm-automation";
-      inherit (finalAttrs) version;
-      src = finalAttrs.passthru.meshLlmSrc;
-      inherit (release) cargoHash;
-      cargoBuildFlags = [
-        "--package"
-        "xtask"
-        "--bin"
-        "xtask"
-      ];
-      # Upstream's cargo config routes builds through sccache and its own linker drivers.
-      postPatch = "rm .cargo/config.toml";
-      # The tests are for upstream's release and CI tooling: they need git, curl,
-      # Swift and network access, and compile xtask again for over an hour
-      # (https://github.com/Mesh-LLM/mesh-llm/issues/2740).
-      doCheck = false;
-      meta.mainProgram = "xtask";
-    };
     # Environment for the programs that load this bundle.
     hostEnvironment = lib.optionalAttrs cudaSupport {
       # mesh-llm accepts a CUDA bundle only when it detects a CUDA toolkit on the
       # host (ldconfig, LD_LIBRARY_PATH, /usr/local/cuda); this bundle finds CUDA
       # through its runpath instead. The variable is upstream's documented
-      # override (skippy/crates/skippy-native-runtime/README.md).
-      MESH_LLM_CUDA_TOOLKIT_MAJOR = cudaPackages.cudaMajorVersion;
+      # override (crates/skippy-native-runtime/README.md in Skippy).
+      SKIPPY_CUDA_TOOLKIT_MAJOR = cudaPackages.cudaMajorVersion;
     };
-    meshLlmSrc = fetchFromGitHub {
+    skippySrc = fetchFromGitHub {
       owner = "Mesh-LLM";
-      repo = "mesh-llm";
+      repo = "skippy";
       tag = "v${finalAttrs.version}";
       inherit (release) hash;
     };
+    whisperCppSrc = fetchFromGitHub {
+      owner = "ggml-org";
+      repo = "whisper.cpp";
+      rev = release.whisperCppRev;
+      hash = release.whisperCppHash;
+    };
     # llama.cpp release number of src (its bNNNNN tag), reported by the library.
     inherit (release) llamaCppBuild;
 
@@ -308,9 +298,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       `vulkanSupport` and `metalSupport` (the default on macOS), otherwise
       it is CPU only.
     '';
-    homepage = "https://github.com/Mesh-LLM/mesh-llm/tree/main/skippy";
-    changelog = "https://github.com/Mesh-LLM/mesh-llm/releases/tag/v${finalAttrs.version}";
-    # llama.cpp is MIT; MeshLLM's patches are MIT or Apache-2.0. CUDA bundles also
+    homepage = "https://github.com/Mesh-LLM/skippy";
+    changelog = "https://github.com/Mesh-LLM/skippy/releases/tag/v${finalAttrs.version}";
+    # llama.cpp and whisper.cpp are MIT; Skippy's patches are MIT or Apache-2.0. CUDA bundles also
     # carry a copy of NVIDIA's libcudart.
     license =
       with lib.licenses;
diff --git a/pkgs/by-name/sk/skippy-native-runtime/update-release.sh b/pkgs/by-name/sk/skippy-native-runtime/update-release.sh
index 64ad9dc0096e..9c77a6f5a71e 100755
--- a/pkgs/by-name/sk/skippy-native-runtime/update-release.sh
+++ b/pkgs/by-name/sk/skippy-native-runtime/update-release.sh
@@ -4,17 +4,16 @@
 
 # Usage: update-release.sh VERSION
 #
-# Points skippy-native-runtime's `release` at MeshLLM VERSION and the llama.cpp
-# release (bNNNNN tag) that VERSION pins, then lets nix-update refresh the
-# source hashes and the cargo vendor hash (shared with mesh-llm). Run from the
-# nixpkgs root.
+# Points skippy-native-runtime's `release` at Skippy VERSION, the llama.cpp
+# release (bNNNNN tag) and the whisper.cpp commit that VERSION pins, then lets
+# nix-update refresh the source hashes. Run from the nixpkgs root.
 
 set -euo pipefail
 
 version="$1"
 attr="skippy-native-runtime"
 file="$(dirname "${BASH_SOURCE[0]}")/package.nix"
-repo="Mesh-LLM/mesh-llm"
+repo="Mesh-LLM/skippy"
 
 value() {
   nix-instantiate --eval -E "with import ./. { }; $attr.$1" | tr -d '"'
@@ -30,13 +29,17 @@ replace() {
 
 old_version="$(value version)"
 if [[ "$version" == "$old_version" ]]; then
-  echo "$attr already uses MeshLLM $version"
+  echo "$attr already uses Skippy $version"
   exit 0
 fi
 
-llama_rev="$(curl -sSfL "https://raw.githubusercontent.com/$repo/v$version/skippy/llama_cpp/upstream.txt" | tr -d '[:space:]')" || true
-if [[ -z "$llama_rev" ]]; then
-  echo "MeshLLM $version has no llama.cpp upstream.txt" >&2
+pin() {
+  curl -sSfL "https://raw.githubusercontent.com/$repo/v$version/llama_cpp/$1" | tr -d '[:space:]'
+}
+llama_rev="$(pin upstream.txt)" || true
+whisper_rev="$(pin whisper-upstream.txt)" || true
+if [[ -z "$llama_rev" || -z "$whisper_rev" ]]; then
+  echo "Skippy $version has no llama.cpp or whisper.cpp pin" >&2
   exit 1
 fi
 # llama.cpp reports its release number (the bNNNNN tag), which the source tarball does not carry.
@@ -48,5 +51,6 @@ if [[ -z "$llama_build" ]]; then
 fi
 
 replace "$(value llamaCppBuild)" "$llama_build"
+replace "$(value whisperCppSrc.rev)" "$whisper_rev"
 replace "$old_version" "$version"
-nix-update "$attr" --version skip --override-filename "$file" --subpackage meshLlmSrc --subpackage automation
+nix-update "$attr" --version skip --override-filename "$file" --subpackage skippySrc --subpackage whisperCppSrc
