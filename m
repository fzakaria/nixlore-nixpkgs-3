From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] berd: init at 0.6.5
Date: Thu, 29 Oct 2026 18:04:13 +0000
Message-ID: <580616.patch.c01cf7182d18@nixpkgs.nixlore.dev>
In-Reply-To: <580616@nixpkgs.nixlore.dev>
References: <580616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580616/commits/c01cf7182d182a4c463ea2e5347617e6846a9f25
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Antigravity (Gemini 4 Hydrogen)
---
 .../add-plugin-path-for-swift-macros.patch    |  13 +
 pkgs/by-name/be/berd/package.nix              | 462 +++++++++++++
 pkgs/by-name/be/berd/sherpa-onnx-2.patch      | 652 ++++++++++++++++++
 3 files changed, 1127 insertions(+)
 create mode 100644 pkgs/by-name/be/berd/add-plugin-path-for-swift-macros.patch
 create mode 100644 pkgs/by-name/be/berd/package.nix
 create mode 100644 pkgs/by-name/be/berd/sherpa-onnx-2.patch

diff --git a/pkgs/by-name/be/berd/add-plugin-path-for-swift-macros.patch b/pkgs/by-name/be/berd/add-plugin-path-for-swift-macros.patch
new file mode 100644
index 000000000000..b3ecf0085a86
--- /dev/null
+++ b/pkgs/by-name/be/berd/add-plugin-path-for-swift-macros.patch
@@ -0,0 +1,13 @@
+diff -ur a/berd-@berd-version@-vendor/source-registry-0/swift-rs-@swift-rs-version@/src-rs/build.rs b/berd-@berd-version@-vendor/source-registry-0/swift-rs-@swift-rs-version@/src-rs/build.rs
+--- a/berd-@berd-version@-vendor/source-registry-0/swift-rs-@swift-rs-version@/src-rs/build.rs	2026-11-19 09:21:14.735208832 -0500
++++ b/berd-@berd-version@-vendor/source-registry-0/swift-rs-@swift-rs-version@/src-rs/build.rs	2026-11-19 09:20:58.252592671 -0500
+@@ -270,6 +270,9 @@
+                 // Necessary for iOS compilation.
+                 .args(["-Xswiftc", "-sdk"])
+                 .args(["-Xswiftc", sdk_path.trim()])
++                .args(["-Xswiftc", "-external-plugin-path"])
++                .args(["-Xswiftc", "@open-apple-macros@/lib/swift/host/plugins#@open-apple-macros@/libexec/swift/plugins/OpenAppleMacrosServer"])
++                .args(["--disable-sandbox"]) // Because Nixpkgs builds already happen in a sandbox.
+                 // Override target triple for each swiftc instance.
+                 // Necessary for iOS compilation.
+                 .args(["-Xswiftc", "-target"])
diff --git a/pkgs/by-name/be/berd/package.nix b/pkgs/by-name/be/berd/package.nix
new file mode 100644
index 000000000000..714138ea50ce
--- /dev/null
+++ b/pkgs/by-name/be/berd/package.nix
@@ -0,0 +1,462 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  runCommand,
+  cargo-tauri,
+  cmake,
+  pkg-config,
+  nodejs_24,
+  nodejs-slim_24,
+  pnpm_10,
+  pnpmConfigHook,
+  wrapGAppsHook3,
+  makeBinaryWrapper,
+  alsa-lib,
+  aws-lc,
+  bashNonInteractive,
+  gtk3,
+  libsoup_3,
+  webkitgtk_4_1,
+  glib-networking,
+  gst_all_1,
+  onnxruntime,
+  sherpa-onnx,
+  sqlite,
+  zstd,
+  goose-cli,
+  block-catch,
+  cacert,
+  coreutils,
+  open-apple-macros,
+  swift,
+  swiftpm,
+  xcbuild,
+  replaceVars,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+  jq,
+  websocat,
+}:
+
+let
+  # Upstream pins pnpm 10 (`packageManager` in package.json) and builds with Node.js 24
+  # (node-version in .github/workflows/release.yml).
+  pnpm = pnpm_10.override {
+    nodejs-slim = nodejs-slim_24;
+  };
+
+  rustTarget = stdenv.hostPlatform.rust.rustcTarget;
+
+  # The vendored swift-rs the Darwin macro patch applies to; must match src-tauri/Cargo.lock.
+  swiftRsVersion = "1.0.7";
+
+  # `cargo test` arguments that skip the given tests
+  skipArgs =
+    tests:
+    lib.optionalString (tests != [ ]) (" -- " + lib.concatMapStringsSep " " (t: "--skip ${t}") tests);
+
+  # Sidecars built from the same Cargo workspace (scripts/prepare-berdctl-sidecar.sh); Berd Call,
+  # the voice-call CLI, ships with the app on macOS only.
+  sidecarCrates = [
+    "berdctl"
+    "berd-monitor"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "berd-call" ];
+
+  # WebKit plays Berd's sounds and voice audio through GStreamer and aborts without an audio
+  # sink (the AppImage variant of this is block/berd#195).
+  gstreamerPlugins = with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+  ];
+
+  # Tests that can't work in the build sandbox
+  # Set an ACL with macOS's /bin/chmod, which the sandbox doesn't allow
+  berdctlPluginTestSkips = lib.optionals stdenv.hostPlatform.isDarwin [
+    "discovery::tests::write_removes_inherited_macos_acls_before_publishing"
+  ];
+  berdctlTestSkips = lib.optionals stdenv.hostPlatform.isDarwin [
+    "extended_acl_on_file_or_directory_is_rejected_despite_private_modes"
+  ];
+  berdCallTestSkips =
+    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # They expect an empty stderr, but onnxruntime's CPU detection warns there without /sys.
+      "global_help_is_successful_and_lists_only_supported_commands"
+      "command_help_is_available_in_prefix_and_suffix_forms"
+      "version_is_successful_and_machine_readable_as_one_line"
+      "suffix_help_after_a_complete_boolean_option_is_successful"
+      "local_model_management_is_process_stable_without_network_or_root_creation"
+      "unsupported_platform_management_contract_is_process_stable"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Reads the system's Siri voice catalog
+      "siri::tests::exact_uninstalled_voice_is_rejected_without_synthesis"
+      # Compiles and runs a CoreAudio AudioUnit
+      "native_health_latches_offline_render_errors_while_engine_is_running"
+    ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "berd";
+  version = "0.6.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "block";
+    repo = "berd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dGpMXPE9qV4rrpdO2VsHeMSoaUKUQCAKeoIhliTC81s=";
+  };
+
+  patchFlags = [
+    "-p1"
+    "-d"
+    ".."
+  ];
+
+  # Nixpkgs-specific: swift-rs does not yet support external Swift macro plugins, so pass
+  # open-apple-macros explicitly (NixOS/nixpkgs#590363) until swift-rs lets consumers pass
+  # extra `swift build` arguments (upstream: Brendonovich/swift-rs#87).
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    (replaceVars ./add-plugin-path-for-swift-macros.patch {
+      inherit open-apple-macros;
+      berd-version = finalAttrs.version;
+      swift-rs-version = swiftRsVersion;
+    })
+  ];
+
+  # Berd pins the sherpa-onnx Rust bindings at 1.12.40, which segfault against the 2.x C library
+  # (its recognizer config structs grew); move them to the bindings for nixpkgs' sherpa-onnx
+  # (upstream: block/berd#495).
+  cargoPatches = [ ./sherpa-onnx-2.patch ];
+  # Cargo.lock patches need the same `-d ..` as `patches` in the vendor fetch.
+  depsExtraArgs = { inherit (finalAttrs) patchFlags; };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
+  cargoHash = "sha256-A0D3PEl+x91ylY4tcLVEZvjoLlulmbgTrruEYfRrBbA=";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-CzaBe2MbZnMbBNH0nONVWHSfcq/r19nSsenZLuBr1b4=";
+  };
+
+  # Name the stale pin instead of failing on a patch for a missing file.
+  prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    lockedSwiftRs=$(awk '$0 == "name = \"swift-rs\"" { getline; gsub(/version = |"/, ""); print }' src-tauri/Cargo.lock)
+    if [ "$lockedSwiftRs" != "${swiftRsVersion}" ]; then
+      echo "Cargo.lock has swift-rs $lockedSwiftRs, swiftRsVersion is ${swiftRsVersion}" >&2
+      exit 1
+    fi
+  '';
+
+  postPatch = ''
+    # Link against sherpa-onnx from nixpkgs instead of downloading prebuilt static libraries
+    # in the build script. Every dependent must opt out of the default `static` feature, or
+    # Cargo unifies both (block/berd#449).
+    substituteInPlace src-tauri/Cargo.toml \
+      --replace-fail 'berd-call = { path = "crates/berd-call", features = ["static"] }' \
+        'berd-call = { path = "crates/berd-call", default-features = false, features = ["shared"] }'
+    substituteInPlace src-tauri/crates/berd-call/Cargo.toml \
+      --replace-fail 'default = ["static"]' 'default = []'
+
+    # Tauri checks that every `externalBin` exists, with the target triple appended, at build
+    # time. Upstream's release builds Goose from the commit in goose-backend.lock.json; this
+    # package uses nixpkgs' goose-cli instead (Berd only needs `goose serve`, see GOOSE_BIN in
+    # upstream's README), so Goose stays maintained in one place. Each Berd release's notes name
+    # the goose commit it was built with (block/berd#456).
+    mkdir -p src-tauri/binaries
+    ln -s ${lib.getExe goose-cli} src-tauri/binaries/goosed-${rustTarget}
+
+    # Test helpers the sandbox doesn't have at their FHS paths
+    substituteInPlace src-tauri/crates/berd-call/src/host_session.rs \
+      --replace-fail '"/bin/cat"' '"${lib.getExe' coreutils "cat"}"' \
+      --replace-fail '"/bin/sleep"' '"${lib.getExe' coreutils "sleep"}"' \
+      --replace-fail '"/usr/bin/true"' '"${lib.getExe' coreutils "true"}"'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Catch (block/catch) is macOS-only; upstream's script stages its own stub on other platforms.
+    bash scripts/prepare-catch-sidecar.sh ${rustTarget}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Upstream's release downloads a prebuilt Catch (block/catch) for the global shortcut, at
+    # the CATCH_VERSION its script pins; block-catch must be that version.
+    expectedCatch=$(grep -m1 '^CATCH_VERSION=' scripts/prepare-catch-sidecar.sh | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')
+    if [ "$expectedCatch" != "${block-catch.version}" ]; then
+      echo "Berd pins Catch $expectedCatch, block-catch is ${block-catch.version}" >&2
+      exit 1
+    fi
+    ln -s ${lib.getExe block-catch} src-tauri/binaries/catch-${rustTarget}
+
+    # Unless it runs from an Applications folder, Berd asks at start (until "Do not ask again") to
+    # move itself into /Applications; accepting copies the bundle out of the Nix store, where
+    # updates never reach it.
+    # Skip the prompt as upstream does for debug builds; nix-darwin or Home Manager link the
+    # app into an Applications folder. Build switch asked for in block/berd#457.
+    substituteInPlace src-tauri/src/services/installer_media.rs \
+      --replace-fail 'if cfg!(debug_assertions) {' 'if true {'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    cargo-tauri.hook
+    nodejs_24
+    pnpm
+    pnpmConfigHook
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # build.rs compiles the AirPods bridge (a SwiftPM package) through swift-rs.
+    swift
+    swiftpm
+    xcbuild
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    aws-lc
+    # shared sherpa-onnx links against onnxruntime
+    onnxruntime
+    sherpa-onnx
+    sqlite
+    # sherpa-onnx-sys build dependency (zip -> zstd-sys); on Darwin it insists on pkg-config
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux (
+    [
+      # patchShebangs needs sh in the host inputs for the Catch stub (strictDeps)
+      bashNonInteractive
+      alsa-lib
+      gtk3
+      libsoup_3
+      webkitgtk_4_1
+      glib-networking
+    ]
+    ++ gstreamerPlugins
+  );
+
+  env = {
+    SHERPA_ONNX_LIB_DIR = "${lib.getLib sherpa-onnx}/lib";
+    # Renderer gates as in upstream's public builds (`just bundle`): no Block sign-in gate,
+    # bring-your-own-key providers on.
+    VITE_AUTH_GATE = "0";
+    VITE_BYO_KEY_PROVIDERS = "1";
+    VITE_APP_VERSION = finalAttrs.version;
+    BERD_APP_VERSION = finalAttrs.version;
+    # Updates come from nixpkgs. Without the release overlay (tauri.release.conf.json) there is
+    # no updater public key, so the backend never registers the updater; this hides its UI.
+    VITE_UPDATER_ENABLED = "false";
+    # As in upstream's release: telemetry stays off until the user opts in (TELEMETRY.md).
+    VITE_ENVIRONMENT = "production";
+    # `pnpm build` type-checks the whole frontend; upstream's CI gives Node the same heap (ci.yml).
+    NODE_OPTIONS = "--max-old-space-size=4096";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # swift-rs asks this clang for its compiler-rt directory (default /usr/bin/clang).
+    SWIFT_RS_CLANG = "${stdenv.cc}/bin/clang";
+  };
+
+  # cmake is only used by dependency build scripts
+  dontUseCmakeConfigure = true;
+
+  buildFeatures = [
+    # The app-control server the bundled berdctl CLI talks to; on in upstream releases.
+    "berdctl"
+    # Don't download Node.js and install the Claude Code/Codex ACP bridges at startup. Agents
+    # from nixpkgs on PATH (e.g. claude-agent-acp, codex-acp) work; the installers in Settings
+    # stay available and run only when the user asks.
+    "no-managed-acp-tools"
+    # Don't offer to symlink berdctl into /usr/local/bin; it is in $out/bin.
+    "no-bb-cli-install"
+  ];
+
+  preBuild = ''
+    # The frontend imports the vendored @aaif/goose-sdk from its build output (upstream's
+    # `just setup` builds it before `pnpm build`).
+    pnpm --filter @aaif/goose-sdk build:ts
+
+    (
+      cd src-tauri
+      cargo build --release --offline --frozen -j $NIX_BUILD_CORES --target ${rustTarget} \
+        ${lib.concatMapStringsSep " " (crate: "-p ${crate}") sidecarCrates} \
+        ${lib.optionalString stdenv.hostPlatform.isDarwin "--features berd-call/shared"}
+    )
+    for executable in ${toString sidecarCrates}; do
+      install -Dm755 "src-tauri/target/${rustTarget}/release/$executable" \
+        "src-tauri/binaries/$executable-${rustTarget}"
+    done
+  '';
+
+  tauriBuildFlags = [ "--no-sign" ];
+
+  # The telemetry tests build a reqwest client, which needs CA certificates even for the local
+  # test gateway.
+  nativeCheckInputs = [ cacert ];
+  # The berdctl server tests listen on 127.0.0.1.
+  __darwinAllowLocalNetworking = true;
+
+  # The Rust test lanes of upstream's `just tauri-test`, which its CI runs on ubuntu-latest in
+  # the dev profile, with the sidecars and resources left out of the Tauri config like there.
+  # The frontend tests (`just test`) run on macOS only upstream.
+  checkPhase = ''
+    runHook preCheck
+
+    export TAURI_CONFIG='{"bundle":{"externalBin":[],"resources":[]}}'
+    (
+      cd src-tauri
+      for args in \
+        "-p tauri-plugin-berdctl --features server${skipArgs berdctlPluginTestSkips}" \
+        "-p berdctl${skipArgs berdctlTestSkips}" \
+        "-p berd-call --features shared${skipArgs berdCallTestSkips}" \
+        "--lib services::acp::goose_serve::tests::storage_identity_guard" \
+        "--lib services::goose_config::tests" \
+        "--lib commands::message_search::tests" \
+        "--lib telemetry" \
+        "--lib --features block-telemetry-enforced telemetry" \
+        "--lib --features block-skill-discovery skill_marketplace"; do
+        # sherpa-onnx-sys copies its libraries from the store, read-only, next to the test
+        # binaries; a lane that rebuilds it with other features must be able to replace them.
+        chmod -R u+w "$CARGO_TARGET_DIR"
+        # shellcheck disable=SC2086 # word splitting is the point
+        cargo test --offline --frozen -j $NIX_BUILD_CORES --target ${rustTarget} --no-fail-fast $args
+      done
+    )
+
+    runHook postCheck
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # The app finds its sidecars next to its own executable and its resources (distro/,
+    # runtime-config.json, sounds) at ../lib/Berd relative to the executable's directory;
+    # without that directory Tauri falls back to /usr/lib/Berd. Keep all of it together under
+    # libexec, so $out/bin holds only `berd` and `berdctl` and not goosed, catch and
+    # berd-monitor.
+    mkdir -p $out/libexec/berd/bin
+    mv $out/bin/* $out/libexec/berd/bin/
+    mv $out/lib $out/libexec/berd/lib
+
+    # Run the wrapper; upstream sets no category (block/berd#450).
+    substituteInPlace $out/share/applications/Berd.desktop \
+      --replace-fail 'Exec=Berd' 'Exec=berd' \
+      --replace-fail 'Categories=' 'Categories=Development;Utility;'
+  '';
+
+  # Wrap only the app, not the sidecars; see postFixup. No SSL_CERT_FILE: Berd and goosed find
+  # the system CA store, which includes certificates added with security.pki.
+  dontWrapGApps = true;
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      makeWrapper $out/libexec/berd/bin/Berd $out/bin/berd "''${gappsWrapperArgs[@]}"
+      # berdctl talks to a running Berd; agents started by Berd get it via BERDCTL_BIN.
+      ln -s ../libexec/berd/bin/berdctl $out/bin/berdctl
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/bin
+      # Not a symlink: Tauri refuses to start on macOS when current_exe() goes through one.
+      makeWrapper $out/Applications/Berd.app/Contents/MacOS/Berd $out/bin/berd
+      ln -s ../Applications/Berd.app/Contents/MacOS/berdctl $out/bin/berdctl
+    '';
+
+  passthru =
+    let
+      # Next to the executable, and Tauri's resource dir.
+      layout =
+        if stdenv.hostPlatform.isDarwin then
+          {
+            bin = "Applications/Berd.app/Contents/MacOS";
+            resources = "Applications/Berd.app/Contents/Resources";
+          }
+        else
+          {
+            bin = "libexec/berd/bin";
+            resources = "libexec/berd/lib/Berd";
+          };
+      bin = "${finalAttrs.finalPackage}/${layout.bin}";
+      resources = "${finalAttrs.finalPackage}/${layout.resources}";
+      acpInitialize = ''{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":1,"clientCapabilities":{}}}'';
+    in
+    {
+      tests.sidecars = runCommand "berd-sidecars-test" { } ''
+        # goose writes its logs under HOME even for --help.
+        export HOME=$(mktemp -d)
+        for executable in Berd goosed ${toString sidecarCrates} catch; do
+          test -x ${bin}/$executable
+        done
+        test -f ${resources}/runtime-config.json
+        # The updater registers only with a public key in the config, and release channels come
+        # from this catalog; both are only in upstream's release overlay.
+        if [ -e ${resources}/release-channels.json ]; then
+          echo "release-channels.json is bundled: the updater would be active" >&2
+          exit 1
+        fi
+        ${bin}/goosed serve --help | grep -q -- '--allowed-origin'
+        ${finalAttrs.finalPackage}/bin/berdctl --help | grep -q 'Control the Berd desktop app'
+        ${bin}/berd-monitor --help | grep -q 'Berd session'
+        ${lib.optionalString stdenv.hostPlatform.isLinux ''
+          # berd:// links open the app, with the link as its argument (%U from cargo-tauri 2.13.0,
+          # https://github.com/tauri-apps/tauri/pull/15929).
+          grep -q '^MimeType=x-scheme-handler/berd' ${finalAttrs.finalPackage}/share/applications/Berd.desktop
+          grep -q '^Exec=berd %[uU]$' ${finalAttrs.finalPackage}/share/applications/Berd.desktop
+        ''}
+        touch $out
+      '';
+
+      # The bundled goosed is nixpkgs' goose-cli, not the commit Berd was built with: check that it
+      # still starts the way Berd starts it (services/acp/goose_serve.rs) and speaks the ACP
+      # version of Berd's client.
+      tests.goose-acp =
+        runCommand "berd-goose-acp-test"
+          {
+            nativeBuildInputs = [
+              jq
+              websocat
+            ];
+            __darwinAllowLocalNetworking = true;
+          }
+          ''
+            export HOME=$(mktemp -d)
+            port=$((20000 + RANDOM % 10000))
+            GOOSE_SERVER__SECRET_KEY=secret ${bin}/goosed serve --enable-scheduler \
+              --host 127.0.0.1 --port $port --allowed-origin http://tauri.localhost &
+            goosePid=$!
+            for _ in $(seq 300); do
+              (exec 3<>/dev/tcp/127.0.0.1/$port) 2>/dev/null && break
+              sleep 0.1
+            done
+
+            echo '${acpInitialize}' \
+              | timeout 30 websocat -n1 "ws://127.0.0.1:$port/acp?token=secret" \
+              | jq -e '.result.protocolVersion == 1 and .result.agentInfo.name == "goose"'
+            if echo '${acpInitialize}' \
+              | timeout 30 websocat -n1 "ws://127.0.0.1:$port/acp?token=wrong"; then
+              echo "goose serve accepted a wrong token" >&2
+              exit 1
+            fi
+
+            kill $goosePid
+            touch $out
+          '';
+
+      updateScript = nix-update-script { };
+    };
+
+  meta = {
+    description = "Desktop app for working with AI agents, built on Goose";
+    homepage = "https://github.com/block/berd";
+    changelog = "https://github.com/block/berd/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    mainProgram = "berd";
+    maintainers = [ lib.maintainers.kleinbem ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/be/berd/sherpa-onnx-2.patch b/pkgs/by-name/be/berd/sherpa-onnx-2.patch
new file mode 100644
index 000000000000..d8b3ea46a7ce
--- /dev/null
+++ b/pkgs/by-name/be/berd/sherpa-onnx-2.patch
@@ -0,0 +1,652 @@
+diff --git a/source/src-tauri/Cargo.lock b/source/src-tauri/Cargo.lock
+index 43d7eff..628d5b0 100644
+--- a/source/src-tauri/Cargo.lock
++++ b/source/src-tauri/Cargo.lock
+@@ -48,7 +48,7 @@ dependencies = [
+  "semver",
+  "serde",
+  "serde_json",
+- "sha2",
++ "sha2 0.10.9",
+  "sqlx",
+  "swift-rs",
+  "sysinfo",
+@@ -87,6 +87,18 @@ version = "2.0.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "320119579fcad9c21884f5c4861d16174d0e06250625266f50fe6898340abefa"
+ 
++[[package]]
++name = "aes"
++version = "0.9.4"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "fc0fc36d7440d015b45468ba08a21e80e056ebbd014c611c6298bb7503e04bd1"
++dependencies = [
++ "cipher",
++ "cpubits",
++ "cpufeatures 0.3.0",
++ "zeroize",
++]
++
+ [[package]]
+ name = "ahash"
+ version = "0.8.12"
+@@ -615,7 +627,7 @@ dependencies = [
+  "sentencepiece-model",
+  "serde",
+  "serde_json",
+- "sha2",
++ "sha2 0.10.9",
+  "sherpa-onnx",
+  "swift-rs",
+  "tar",
+@@ -691,6 +703,16 @@ dependencies = [
+  "generic-array",
+ ]
+ 
++[[package]]
++name = "block-buffer"
++version = "0.12.3"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "43e7eabd7bc4da18c621ff9b7b3c6709f373bc4894616cdc37a72d4cf98b5e88"
++dependencies = [
++ "hybrid-array",
++ "zeroize",
++]
++
+ [[package]]
+ name = "block2"
+ version = "0.6.2"
+@@ -764,7 +786,7 @@ dependencies = [
+  "serde",
+  "serde_json",
+  "serde_yaml",
+- "sha2",
++ "sha2 0.10.9",
+  "url",
+ ]
+ 
+@@ -988,6 +1010,16 @@ dependencies = [
+  "windows-link 0.2.1",
+ ]
+ 
++[[package]]
++name = "cipher"
++version = "0.5.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "e8cf2a2c93cd704877c0858356ed03480ff301ee950b43f1cbe4573b088bfa6c"
++dependencies = [
++ "crypto-common 0.2.2",
++ "inout",
++]
++
+ [[package]]
+ name = "clap"
+ version = "4.6.6"
+@@ -1053,6 +1085,12 @@ dependencies = [
+  "cc",
+ ]
+ 
++[[package]]
++name = "cmov"
++version = "0.5.4"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "0c9ea0ac24bc397ab3c98583a3c9ba74fa56b09a4449bbe172b9b1ddb016027a"
++
+ [[package]]
+ name = "colorchoice"
+ version = "1.0.5"
+@@ -1099,6 +1137,12 @@ version = "0.9.6"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "c2459377285ad874054d797f3ccebf984978aa39129f6eafde5cdc8315b612f8"
+ 
++[[package]]
++name = "const-oid"
++version = "0.10.3"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "be95d4a884358a21a199689323c29e9256b4a1b315e22f183d155422041d3a9a"
++
+ [[package]]
+ name = "const-random"
+ version = "0.1.18"
+@@ -1119,6 +1163,15 @@ dependencies = [
+  "tiny-keccak",
+ ]
+ 
++[[package]]
++name = "constant_time_eq"
++version = "0.6.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "144e7f1de087984240b7816d47f698b414979faa6f40839c5b86d6bd47db57b7"
++dependencies = [
++ "rustversion",
++]
++
+ [[package]]
+ name = "cookie"
+ version = "0.18.2"
+@@ -1242,6 +1295,12 @@ dependencies = [
+  "windows 0.62.2",
+ ]
+ 
++[[package]]
++name = "cpubits"
++version = "0.1.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "15b85f9c39137c3a891689859392b1bd49812121d0d61c9caf00d46ed5ce06ae"
++
+ [[package]]
+ name = "cpufeatures"
+ version = "0.2.17"
+@@ -1343,6 +1402,15 @@ dependencies = [
+  "typenum",
+ ]
+ 
++[[package]]
++name = "crypto-common"
++version = "0.2.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "ce6e4c961d6cd6c9a86db418387425e8bdeaf05b3c8bc1411e6dca4c252f1453"
++dependencies = [
++ "hybrid-array",
++]
++
+ [[package]]
+ name = "cssparser"
+ version = "0.36.0"
+@@ -1382,6 +1450,15 @@ version = "0.0.7"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "52560adf09603e58c9a7ee1fe1dcb95a16927b17c127f0ac02d6e768a0e25bc1"
+ 
++[[package]]
++name = "ctutils"
++version = "0.4.9"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "46e5308b8efe0682b61acf9a49226e64aadfad52dfe9d6e21566550b0bc3ae13"
++dependencies = [
++ "cmov",
++]
++
+ [[package]]
+ name = "darling"
+ version = "0.20.11"
+@@ -1494,6 +1571,12 @@ dependencies = [
+  "zeroize",
+ ]
+ 
++[[package]]
++name = "deflate64"
++version = "0.1.12"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "ac6b926516df9c60bfa16e107b21086399f8285a44ca9711344b9e553c5146e2"
++
+ [[package]]
+ name = "defmt"
+ version = "1.1.1"
+@@ -1531,7 +1614,7 @@ version = "0.7.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "e7c1832837b905bbfb5101e07cc24c8deddf52f93225eee6ead5f4d63d53ddcb"
+ dependencies = [
+- "const-oid",
++ "const-oid 0.9.6",
+  "pem-rfc7468",
+  "zeroize",
+ ]
+@@ -1614,12 +1697,25 @@ version = "0.10.7"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "9ed9a281f7bc9b7576e61468ba615a66a5c8cfdff42420a70aa82701a3b1e292"
+ dependencies = [
+- "block-buffer",
+- "const-oid",
+- "crypto-common",
++ "block-buffer 0.10.4",
++ "const-oid 0.9.6",
++ "crypto-common 0.1.7",
+  "subtle",
+ ]
+ 
++[[package]]
++name = "digest"
++version = "0.11.3"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "f1dd6dbb5841937940781866fa1281a1ff7bd3bf827091440879f9994983d5c2"
++dependencies = [
++ "block-buffer 0.12.3",
++ "const-oid 0.10.3",
++ "crypto-common 0.2.2",
++ "ctutils",
++ "zeroize",
++]
++
+ [[package]]
+ name = "dirs"
+ version = "6.0.0"
+@@ -2051,6 +2147,7 @@ checksum = "843fba2746e448b37e26a819579957415c8cef339bf08564fe8b7ddbd959573c"
+ dependencies = [
+  "crc32fast",
+  "miniz_oxide",
++ "zlib-rs",
+ ]
+ 
+ [[package]]
+@@ -2678,7 +2775,7 @@ version = "0.12.4"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7b5f8eb2ad728638ea2c7d47a21db23b7b58a72ed6a38256b8a1849f15fbbdf7"
+ dependencies = [
+- "hmac",
++ "hmac 0.12.1",
+ ]
+ 
+ [[package]]
+@@ -2687,7 +2784,16 @@ version = "0.12.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "6c49c37c09c17a53d937dfbb742eb3a961d65a994e6bcdcf37e7399d0cc8ab5e"
+ dependencies = [
+- "digest",
++ "digest 0.10.7",
++]
++
++[[package]]
++name = "hmac"
++version = "0.13.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "6303bc9732ae41b04cb554b844a762b4115a61bfaa81e3e83050991eeb56863f"
++dependencies = [
++ "digest 0.11.3",
+ ]
+ 
+ [[package]]
+@@ -2766,6 +2872,15 @@ version = "1.0.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "df3b46402a9d5adb4c86a0cf463f42e19994e3ee891101b1841f30a545cb49a9"
+ 
++[[package]]
++name = "hybrid-array"
++version = "0.4.16"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "bddab54b28b8a2c2c8b5c976a5a325b3f166910cf5b0f64f0a415e9317072a89"
++dependencies = [
++ "typenum",
++]
++
+ [[package]]
+ name = "hyper"
+ version = "1.11.0"
+@@ -3034,6 +3149,15 @@ dependencies = [
+  "cfb",
+ ]
+ 
++[[package]]
++name = "inout"
++version = "0.2.6"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "3a580c13f0ffc335ef42dd3f6b1a41b726051c5e1656d9a3aa6fddb3c5dfbbf9"
++dependencies = [
++ "hybrid-array",
++]
++
+ [[package]]
+ name = "ipnet"
+ version = "2.12.1"
+@@ -3472,6 +3596,15 @@ version = "0.1.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "112b39cec0b298b6c1999fee3e31427f74f676e4cb9879ed1a121b43661a4154"
+ 
++[[package]]
++name = "lzma-rust2"
++version = "0.26.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "77b1ef24c57b441d91c7f70c72848ba55b1cf17838843d0a4ea75a9115284221"
++dependencies = [
++ "sha2 0.11.3",
++]
++
+ [[package]]
+ name = "mac-notification-sys"
+ version = "0.6.15"
+@@ -3545,7 +3678,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d89e7ee0cfbedfc4da3340218492196241d89eefb6dab27de5df917a6d2e78cf"
+ dependencies = [
+  "cfg-if",
+- "digest",
++ "digest 0.10.7",
+ ]
+ 
+ [[package]]
+@@ -4360,7 +4493,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7d8fae84b431384b68627d0f9b3b1245fcf9f46f6c0e3dc902e9dce64edd1967"
+ dependencies = [
+  "libc",
+- "windows-sys 0.45.0",
++ "windows-sys 0.61.2",
+ ]
+ 
+ [[package]]
+@@ -4443,6 +4576,16 @@ version = "0.2.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "2ee67f1008b1ba2321834326597b8e186293b049a023cdef258527550b9935b4"
+ 
++[[package]]
++name = "pbkdf2"
++version = "0.13.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "112d82ceb8c5bf524d9af484d4e4970c9fd5a0cc15ba14ad93dccd28873b0629"
++dependencies = [
++ "digest 0.11.3",
++ "hmac 0.13.0",
++]
++
+ [[package]]
+ name = "pem-rfc7468"
+ version = "0.7.0"
+@@ -4686,6 +4829,12 @@ version = "0.2.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "439ee305def115ba05938db6eb1644ff94165c5ab5e9420d1c1bcedbba909391"
+ 
++[[package]]
++name = "ppmd-rust"
++version = "1.6.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "4edb17caef3dff99bf51ec861740f49c9f101414b977badc7799eaa8e3f5784c"
++
+ [[package]]
+ name = "ppv-lite86"
+ version = "0.2.21"
+@@ -5329,8 +5478,8 @@ version = "0.9.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "b8573f03f5883dcaebdfcf4725caa1ecb9c15b2ef50c43a07b816e06799bb12d"
+ dependencies = [
+- "const-oid",
+- "digest",
++ "const-oid 0.9.6",
++ "digest 0.10.7",
+  "num-bigint-dig",
+  "num-integer",
+  "num-traits",
+@@ -5866,7 +6015,18 @@ checksum = "a978451301f4db1d02937a4ab3ccce137717b81826e79b7d49ffe3244a13c3b8"
+ dependencies = [
+  "cfg-if",
+  "cpufeatures 0.2.17",
+- "digest",
++ "digest 0.10.7",
++]
++
++[[package]]
++name = "sha1"
++version = "0.11.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "aacc4cc499359472b4abe1bf11d0b12e688af9a805fa5e3016f9a386dc2d0214"
++dependencies = [
++ "cfg-if",
++ "cpufeatures 0.3.0",
++ "digest 0.11.3",
+ ]
+ 
+ [[package]]
+@@ -5877,7 +6037,18 @@ checksum = "a7507d819769d01a365ab707794a4084392c824f54a7a6a7862f8c3d0892b283"
+ dependencies = [
+  "cfg-if",
+  "cpufeatures 0.2.17",
+- "digest",
++ "digest 0.10.7",
++]
++
++[[package]]
++name = "sha2"
++version = "0.11.3"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "820083d430c52864bf834423fc988cbcf61685d6f9d22a765a64e3f6cfe3521c"
++dependencies = [
++ "cfg-if",
++ "cpufeatures 0.3.0",
++ "digest 0.11.3",
+ ]
+ 
+ [[package]]
+@@ -5909,9 +6080,9 @@ checksum = "dc6fe69c597f9c37bfeeeeeb33da3530379845f10be461a66d16d03eca2ded77"
+ 
+ [[package]]
+ name = "sherpa-onnx"
+-version = "1.12.40"
++version = "2.0.4"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "bc1492cdcbd945259ea6871f1ed8e1f5b48ef78cd54c1c057f63eb11c862406f"
++checksum = "94bbe65b8f630a618f47a4dd3a38719059723ea11a7500cb92348f76dc491b85"
+ dependencies = [
+  "serde",
+  "serde_json",
+@@ -5920,13 +6091,14 @@ dependencies = [
+ 
+ [[package]]
+ name = "sherpa-onnx-sys"
+-version = "1.12.40"
++version = "2.0.4"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c6f669fe60877fb48f151f44d9e3423c90b6b49e6fc7cf503da29224a893b099"
++checksum = "1ee2ef90bb91b86238e1a5537c3bd054819019e4e6bb9bd0a8bb15f597348cd9"
+ dependencies = [
+  "bzip2 0.4.4",
+  "tar",
+  "ureq 2.12.1",
++ "zip 9.10.0",
+ ]
+ 
+ [[package]]
+@@ -5972,7 +6144,7 @@ version = "2.2.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "77549399552de45a898a580c1b41d445bf730df867cc44e6c0233bbc4b8329de"
+ dependencies = [
+- "digest",
++ "digest 0.10.7",
+  "rand_core 0.6.4",
+ ]
+ 
+@@ -6147,7 +6319,7 @@ dependencies = [
+  "rustls",
+  "serde",
+  "serde_json",
+- "sha2",
++ "sha2 0.10.9",
+  "smallvec",
+  "thiserror 2.0.20",
+  "tokio",
+@@ -6185,7 +6357,7 @@ dependencies = [
+  "quote",
+  "serde",
+  "serde_json",
+- "sha2",
++ "sha2 0.10.9",
+  "sqlx-core",
+  "sqlx-sqlite",
+  "syn 2.0.119",
+@@ -6205,7 +6377,7 @@ dependencies = [
+  "byteorder",
+  "bytes",
+  "crc",
+- "digest",
++ "digest 0.10.7",
+  "dotenvy",
+  "either",
+  "futures-channel",
+@@ -6215,7 +6387,7 @@ dependencies = [
+  "generic-array",
+  "hex",
+  "hkdf",
+- "hmac",
++ "hmac 0.12.1",
+  "itoa",
+  "log",
+  "md-5",
+@@ -6224,8 +6396,8 @@ dependencies = [
+  "percent-encoding",
+  "rand 0.8.7",
+  "rsa",
+- "sha1",
+- "sha2",
++ "sha1 0.10.7",
++ "sha2 0.10.9",
+  "smallvec",
+  "sqlx-core",
+  "stringprep",
+@@ -6252,7 +6424,7 @@ dependencies = [
+  "futures-util",
+  "hex",
+  "hkdf",
+- "hmac",
++ "hmac 0.12.1",
+  "home",
+  "itoa",
+  "log",
+@@ -6262,7 +6434,7 @@ dependencies = [
+  "rand 0.8.7",
+  "serde",
+  "serde_json",
+- "sha2",
++ "sha2 0.10.9",
+  "smallvec",
+  "sqlx-core",
+  "stringprep",
+@@ -6628,7 +6800,7 @@ dependencies = [
+  "semver",
+  "serde",
+  "serde_json",
+- "sha2",
++ "sha2 0.10.9",
+  "syn 2.0.119",
+  "tauri-utils",
+  "thiserror 2.0.20",
+@@ -7053,7 +7225,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "32497e9a4c7b38532efcdebeef879707aa9f794296a4f0244f6f69e9bc8574bd"
+ dependencies = [
+  "fastrand",
+- "getrandom 0.3.4",
++ "getrandom 0.4.3",
+  "once_cell",
+  "rustix",
+  "windows-sys 0.61.2",
+@@ -7139,6 +7311,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "cdb87b95ec50ddfa440816d227a17b2ccbdda963a316a727fda0fc4334f7d134"
+ dependencies = [
+  "deranged",
++ "js-sys",
+  "libc",
+  "num-conv",
+  "num_threads",
+@@ -7570,11 +7743,17 @@ dependencies = [
+  "rand 0.9.5",
+  "rustls",
+  "rustls-pki-types",
+- "sha1",
++ "sha1 0.10.7",
+  "thiserror 2.0.20",
+  "utf-8",
+ ]
+ 
++[[package]]
++name = "typed-path"
++version = "0.13.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "9ce898823d8cd0f028662d2f349694b1af0a5cc9be83f1d213a00d3147445e1e"
++
+ [[package]]
+ name = "typeid"
+ version = "1.0.3"
+@@ -8947,7 +9126,7 @@ dependencies = [
+  "once_cell",
+  "percent-encoding",
+  "raw-window-handle",
+- "sha2",
++ "sha2 0.10.9",
+  "soup3",
+  "tao-macros",
+  "thiserror 2.0.20",
+@@ -9238,6 +9417,42 @@ dependencies = [
+  "memchr",
+ ]
+ 
++[[package]]
++name = "zip"
++version = "9.10.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "9fffaf455379727f22cc7e9c3cbb53957829e61d7d92d8462d626e7f9114d304"
++dependencies = [
++ "aes",
++ "bzip2 0.6.1",
++ "constant_time_eq",
++ "crc32fast",
++ "deflate64",
++ "flate2",
++ "getrandom 0.4.3",
++ "hmac 0.13.0",
++ "indexmap 2.13.1",
++ "libc",
++ "lzma-rust2",
++ "memchr",
++ "nix 0.31.3",
++ "pbkdf2",
++ "ppmd-rust",
++ "sha1 0.11.0",
++ "time",
++ "typed-path",
++ "windows-sys 0.61.2",
++ "zeroize",
++ "zopfli",
++ "zstd",
++]
++
++[[package]]
++name = "zlib-rs"
++version = "0.6.10"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "7e4ed0bf7436019eef56a2c8f4a7a7b420b63852ef94040b93a82877682feb14"
++
+ [[package]]
+ name = "zmij"
+ version = "1.0.23"
+@@ -9256,6 +9471,34 @@ dependencies = [
+  "simd-adler32",
+ ]
+ 
++[[package]]
++name = "zstd"
++version = "0.14.5"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "465cb081cac3a28a84ef547702dba1fe0f4a9f22e4e57a0b675ceee028c2af80"
++dependencies = [
++ "zstd-safe",
++]
++
++[[package]]
++name = "zstd-safe"
++version = "8.4.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "9b09bddd92c53b91833f4df03e0ea07e02d8367cfcd15a3b9acda94fc273f793"
++dependencies = [
++ "zstd-sys",
++]
++
++[[package]]
++name = "zstd-sys"
++version = "2.2.0+zstd.1.6.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "c3f4089cda6dda4dc43c43dd9f8964140064fd2f752f3da46c3a483c3c175160"
++dependencies = [
++ "cc",
++ "pkg-config",
++]
++
+ [[package]]
+ name = "zune-core"
+ version = "0.5.3"
+diff --git a/source/src-tauri/crates/berd-call/Cargo.toml b/source/src-tauri/crates/berd-call/Cargo.toml
+index fc17031..bf2f9f6 100644
+--- a/source/src-tauri/crates/berd-call/Cargo.toml
++++ b/source/src-tauri/crates/berd-call/Cargo.toml
+@@ -55,7 +55,7 @@ tempfile = "3"
+ # held at 1.12.40 by Cargo.lock alone. A bare `cargo update` floats it back to
+ # 1.13.5 and reintroduces the CI failure; re-pin it with
+ # `cargo update -p sherpa-onnx-sys --precise 1.12.40`.
+-sherpa-onnx = { version = "~1.12.40", default-features = false }
++sherpa-onnx = { version = "2.0.4", default-features = false }
+ tokenizers = { version = "0.22", default-features = false, features = ["fancy-regex"] }
+ tokio = { version = "1", features = ["fs", "io-util", "rt-multi-thread", "macros", "net", "sync", "time"] }
+ tokio-tungstenite = { version = "0.27", features = ["rustls-tls-webpki-roots"] }
