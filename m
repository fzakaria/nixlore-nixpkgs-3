From: "adi1ahmad" <adilahmad@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crorust: init at 0.0.3
Date: Tue, 22 Dec 2026 17:03:01 +0000
Message-ID: <606035.patch.1950fd6e6f6f@nixpkgs.nixlore.dev>
In-Reply-To: <606035@nixpkgs.nixlore.dev>
References: <606035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606035/commits/1950fd6e6f6f4bce1eac712e1157333b0a6fc635
X-GitHub-Login: adi1ahmad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crorust/package.nix | 108 ++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/cr/crorust/package.nix

diff --git a/pkgs/by-name/cr/crorust/package.nix b/pkgs/by-name/cr/crorust/package.nix
new file mode 100644
index 000000000000..05578fd68861
--- /dev/null
+++ b/pkgs/by-name/cr/crorust/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  cacert,
+  zstd,
+  xz,
+  cargo,
+  rustc,
+  llvmPackages,
+  squashfsTools,
+  jdk17,
+  kotlin,
+  gradle ? null,
+  withGradle ? false,
+  android-tools ? null,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "crorust";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "adi1ahmad";
+    repo = "crorust";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CcaLf15SN1qnmxet2x2LPXzg77OuAE0PH3dAZMjQ8js=";
+  };
+
+  cargoHash = "sha256-porLgZoppvALB74n5MMjY7rJnuDXvm1vk74MFRprcEo=";
+
+  # Upstream .cargo/config.toml hardcodes target-dir = ".cache/target" and -fuse-ld=lld,
+  # which conflicts with Nixpkgs' stdenv linker and cargo-install-hook.
+  postPatch = ''
+    rm -f .cargo/config.toml
+  '';
+
+  cargoBuildFlags = [
+    "-p"
+    "crorust"
+  ];
+
+  # Explicitly test all 8 workspace crates (do NOT omit cargoTestFlags, because nixpkgs
+  # cargoCheckHook otherwise inherits cargoBuildFlags = [ "-p" "crorust" ]).
+  cargoTestFlags = [ "--workspace" ];
+
+  # Avoid Linux ETXTBSY ("Text file busy") race when crorust-runtime-stub integration tests
+  # fork-exec freshly written binaries concurrently across threads.
+  dontUseCargoParallelTests = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  nativeCheckInputs = [
+    cacert
+  ]
+  ++ lib.optional (
+    android-tools != null && lib.meta.availableOn stdenv.hostPlatform android-tools
+  ) android-tools;
+
+  preCheck = ''
+    export HOME=$TMPDIR
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
+  buildInputs = [
+    zstd
+    xz
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/crorust \
+      --suffix PATH : ${
+        lib.makeBinPath (
+          [
+            cargo
+            rustc
+            llvmPackages.clang
+            llvmPackages.lld
+            llvmPackages.llvm
+            jdk17
+            kotlin
+          ]
+          ++ lib.optional (
+            android-tools != null && lib.meta.availableOn stdenv.hostPlatform android-tools
+          ) android-tools
+          ++ lib.optional (withGradle && gradle != null) gradle
+          ++ lib.optional (!stdenv.hostPlatform.isDarwin) squashfsTools
+        )
+      } \
+      --set-default JAVA_HOME ${jdk17.home}
+  '';
+
+  meta = {
+    description = "Cross-platform build, packaging and signing tool for Rust desktop and mobile apps";
+    homepage = "https://crorust.com";
+    changelog = "https://github.com/adi1ahmad/crorust/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "crorust";
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.adi1ahmad ];
+  };
+})
