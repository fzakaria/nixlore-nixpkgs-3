From: "trayres" <trayres@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsandbox: init at 0.8.7
Date: Thu, 31 Dec 2026 03:16:43 +0000
Message-ID: <609692.patch.91537d2e289a@nixpkgs.nixlore.dev>
In-Reply-To: <609692@nixpkgs.nixlore.dev>
References: <609692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609692/commits/91537d2e289aaf6a73feb891cc7db9b132f742fe
X-GitHub-Login: trayres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsandbox/libkrunfw.nix |  80 ++++++++++++++
 pkgs/by-name/mi/microsandbox/package.nix   | 116 +++++++++++++++++++++
 2 files changed, 196 insertions(+)
 create mode 100644 pkgs/by-name/mi/microsandbox/libkrunfw.nix
 create mode 100644 pkgs/by-name/mi/microsandbox/package.nix

diff --git a/pkgs/by-name/mi/microsandbox/libkrunfw.nix b/pkgs/by-name/mi/microsandbox/libkrunfw.nix
new file mode 100644
index 000000000000..607ed9ca2365
--- /dev/null
+++ b/pkgs/by-name/mi/microsandbox/libkrunfw.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  bc,
+  bison,
+  elfutils,
+  flex,
+  openssl,
+  perl,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libkrunfw-msb";
+  version = "5.6.1-unstable-2026-11-18";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "superradcompany";
+    repo = "libkrunfw";
+    rev = "f0493b6f1873ed6031bc0bb87568db0095a6d3b6";
+    hash = "sha256-hCYN1My9++hpS3anb9l065+wYKXyn/i0Dyjqb2rD6Gs=";
+  };
+
+  kernelSrc = fetchurl {
+    url = "mirror://kernel/linux/kernel/v6.x/linux-6.12.118.tar.gz";
+    hash = "sha256-dO8ClRQj4bpL2V4r5vA0rbjEe2CcsBD8Pu895lV4gAs=";
+  };
+
+  # Stage the prefetched kernel tarball so `make` does not invoke `curl` in the sandbox.
+  postUnpack = ''
+    mkdir -p "$sourceRoot/tarballs"
+    ln -s "${finalAttrs.kernelSrc}" "$sourceRoot/tarballs/linux-6.12.118.tar.gz"
+  '';
+
+  postPatch = ''
+    patchShebangs scripts
+  '';
+
+  nativeBuildInputs = [
+    bc
+    bison
+    elfutils
+    flex
+    perl
+    python3
+    python3.pkgs.pyelftools
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "LIBDIR_Linux=lib"
+  ];
+
+  # Fixes https://github.com/containers/libkrunfw/issues/55
+  env = lib.optionalAttrs stdenv.targetPlatform.isAarch64 {
+    NIX_CFLAGS_COMPILE = "-march=armv8-a+crypto";
+  };
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Guest kernel shared library for microsandbox (superradcompany libkrunfw fork)";
+    homepage = "https://github.com/superradcompany/libkrunfw";
+    license = with lib.licenses; [
+      gpl2Only
+      lgpl21Only
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/mi/microsandbox/package.nix b/pkgs/by-name/mi/microsandbox/package.nix
new file mode 100644
index 000000000000..04f12943617d
--- /dev/null
+++ b/pkgs/by-name/mi/microsandbox/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pkgsStatic,
+  pkg-config,
+  makeWrapper,
+  aws-lc,
+  sqlite,
+  zstd,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  version = "0.8.7";
+
+  src = fetchFromGitHub {
+    owner = "superradcompany";
+    repo = "microsandbox";
+    tag = "v${version}";
+    hash = "sha256-5KtgvQYHy8EJV2J4J+9KjgxzmlqCxPL5O35y0C2cDKs=";
+  };
+
+  cargoHash = "sha256-V6wzCJkErcXsG/w9E2KV3/8sA8YeeOYAWEVft52QA9A=";
+
+  libkrunfw-msb = callPackage ./libkrunfw.nix { };
+
+  # The guest agent (`agentd`) is injected into Linux microVM guests and must be
+  # a statically linked musl ELF binary matching the target architecture.
+  agentd = pkgsStatic.rustPlatform.buildRustPackage {
+    pname = "microsandbox-agentd";
+    inherit version src cargoHash;
+    __structuredAttrs = true;
+
+    cargoBuildFlags = [
+      "-p"
+      "microsandbox-agentd"
+    ];
+
+    nativeBuildInputs = [
+      pkgsStatic.buildPackages.pkg-config
+    ];
+
+    # Guest agent tests require a running microVM / KVM environment.
+    doCheck = false;
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "microsandbox";
+  inherit version src cargoHash;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+    zstd
+  ];
+
+  env = {
+    MSB_EMBED_AGENTD_PATH = "${agentd}/bin/agentd";
+  };
+
+  cargoBuildFlags = [
+    "-p"
+    "microsandbox-cli"
+  ];
+
+  # Keep `download-binaries` disabled for sandbox purity, while enabling
+  # `embed-binaries` so `agentd` is embedded at build time along with its
+  # compile-time capability markers.
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "net"
+    "embed-binaries"
+    "keyring"
+    "ssh"
+  ];
+
+  # Integration tests require KVM (/dev/kvm) and network access.
+  doCheck = false;
+
+  postInstall = ''
+    wrapProgram $out/bin/msb \
+      --set-default MSB_LIBKRUNFW_PATH "${libkrunfw-msb}/lib/libkrunfw.so.5"
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    inherit agentd libkrunfw-msb;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Self-hosted microVM sandboxes powered by libkrun";
+    homepage = "https://github.com/superradcompany/microsandbox";
+    changelog = "https://github.com/superradcompany/microsandbox/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "msb";
+  };
+})
