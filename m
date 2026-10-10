From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kata-runtime: 3.32.0 -> 4.4.0, switch to runtime-rs
Date: Sat, 10 Oct 2026 14:03:00 +0000
Message-ID: <572500.patch.d22c0a149bef@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500/commits/d22c0a149bef92c7ed767898d3e035684d395af8
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 4.0.0 upstream defaults to the Rust runtime and the Go runtime is
deprecated.
---
 pkgs/by-name/ka/kata-runtime/kata-images.nix |   4 +-
 pkgs/by-name/ka/kata-runtime/package.nix     | 117 ++++++++++++-------
 2 files changed, 77 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/ka/kata-runtime/kata-images.nix b/pkgs/by-name/ka/kata-runtime/kata-images.nix
index 70a02f5140ea..61e22b47df12 100644
--- a/pkgs/by-name/ka/kata-runtime/kata-images.nix
+++ b/pkgs/by-name/ka/kata-runtime/kata-images.nix
@@ -10,11 +10,11 @@ let
   images = {
     x86_64-linux = {
       suffix = "amd64";
-      hash = "sha256-ea4/6xjuoiqFebGF+NegGa4B+3Imf/4uULfQbJxqKtc=";
+      hash = "sha256-KQXril6wYOLQGxAimMfnLyGLbe1R2zFYKnsmt4gFA3A=";
     };
     aarch64-linux = {
       suffix = "arm64";
-      hash = "sha256-cPx6uHXyMZ0x56dLUKx91FjhgkJaYW0nUtLrnfHz0as=";
+      hash = "sha256-8WFKJzEqDNnLC+GzU2/aqjM4wgjjEAo5Py0jyU3gmaA=";
     };
   };
 
diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 144fbc2cac55..a3d0a4effd99 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -1,18 +1,26 @@
-# Derived from https://github.com/colemickens/nixpkgs-kubernetes
 {
-  buildGoModule,
+  OVMF,
+  aws-lc,
   callPackage,
+  cloud-hypervisor,
+  cmake,
   fetchFromGitHub,
   lib,
   nix-update-script,
+  openssl,
+  pkg-config,
+  protobuf,
   qemu_kvm,
+  rustPlatform,
+  shadow,
   stdenv,
   virtiofsd,
-  yq-go,
+  zstd,
+  withDragonball ? true,
 }:
 
 let
-  version = "3.32.0";
+  version = "4.4.0";
 
   kata-images-all = callPackage ./kata-images.nix { inherit version; };
 
@@ -20,61 +28,85 @@ let
     kata-images-all.${stdenv.hostPlatform.system}
       or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  qemuSystemBinary =
-    {
-      "x86_64-linux" = "qemu-system-x86_64";
-      "aarch64-linux" = "qemu-system-aarch64";
-    }
-    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
+  kataMakeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "BINDIR=${placeholder "out"}/bin"
+    "PKGDATADIR=${kata-images}/share/kata-containers"
+    "QEMUBINDIR=${qemu_kvm}/bin"
+    "CLHBINDIR=${lib.getBin cloud-hypervisor}/bin"
+    # Unset upstream on aarch64, which drops the cloud-hypervisor configuration
+    "CLHCMD=cloud-hypervisor"
+    "DEFVIRTIOFSDAEMON=${virtiofsd}/bin/virtiofsd"
+    # The openvmm package is too outdated for the OpenVMM integration
+    "USE_OPENVMM=false"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # cloud-hypervisor and Dragonball refuse a firmware next to a kernel, qemu gets it back in postInstall
+    "FIRMWAREPATH="
+    # https://github.com/kata-containers/kata-containers/issues/13768
+    "VMROOTFSDRIVER_DB=virtio-blk-mmio"
+    "DEFBLOCKSTORAGEDRIVER_DB=virtio-blk-mmio"
+  ]
+  ++ lib.optional (!withDragonball) "USE_BUILTIN_DB=false";
 in
-buildGoModule rec {
+rustPlatform.buildRustPackage {
   pname = "kata-runtime";
   inherit version;
 
-  # https://github.com/NixOS/nixpkgs/issues/25959
-  hardeningDisable = [ "fortify" ];
-
   src = fetchFromGitHub {
     owner = "kata-containers";
     repo = "kata-containers";
-    rev = version;
-    hash = "sha256-dnbzjYDKeAp0wFQcO5VK71vkf7ubVK5Lh9R9jjuro28=";
+    tag = version;
+    hash = "sha256-62rh9yMp/VPKYpU/oEAtcWnF2Y5/c0U2GKdDah2PIHs=";
   };
 
-  sourceRoot = "${src.name}/src/runtime";
+  cargoHash = "sha256-zQ/Wt80CeLKmeVavGRirOgTgyVwNWekS9SaqZSkLpKI=";
+
+  postPatch = ''
+    substituteInPlace src/runtime-rs/crates/hypervisor/src/utils.rs \
+      --replace-fail '&["/usr/sbin/useradd", "/sbin/useradd", "/bin/useradd"]' '&["${lib.getExe' shadow "useradd"}"]' \
+      --replace-fail '&["/usr/sbin/userdel", "/sbin/userdel", "/bin/userdel"]' '&["${lib.getExe' shadow "userdel"}"]' \
+      --replace-fail '&["/usr/sbin/nologin", "/sbin/nologin", "/bin/nologin"]' '&["${lib.getExe' shadow "nologin"}"]'
+  '';
 
-  vendorHash = "sha256-HAWobIcqwHL7jgawpOk1ZNx6vG8NApF5Nn60eZ9Fc1c=";
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    protobuf
+  ];
 
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "DEFAULT_HYPERVISOR=qemu"
-    "HYPERVISORS=qemu"
-    "QEMUPATH=${qemu_kvm}/bin/${qemuSystemBinary}"
+  buildInputs = [
+    aws-lc
+    openssl
+    zstd
   ];
 
-  buildPhase = ''
-    runHook preBuild
-    mkdir -p $TMPDIR/gopath/bin
-    ln -s ${yq-go}/bin/yq $TMPDIR/gopath/bin/yq
-    HOME=$TMPDIR GOPATH=$TMPDIR/gopath make ${toString makeFlags}
-    runHook postBuild
+  # cmake is only used by libz-sys to build its bundled zlib-ng
+  dontUseCmakeConfigure = true;
+
+  cargoBuildFlags = [
+    "-p"
+    "runtime-rs"
+  ];
+
+  buildFeatures = lib.optional withDragonball "dragonball";
+
+  # Generates crates/shim/src/config.rs and the configuration files
+  preBuild = ''
+    make -C src/runtime-rs static-checks-build ${lib.escapeShellArgs kataMakeFlags}
   '';
 
-  installPhase = ''
-    runHook preInstall
-    HOME=$TMPDIR GOPATH=$TMPDIR/gopath make ${toString makeFlags} install
-    ln -s $out/bin/containerd-shim-kata-v2 $out/bin/containerd-shim-kata-qemu-v2
-    ln -s $out/bin/containerd-shim-kata-v2 $out/bin/containerd-shim-kata-clh-v2
+  doCheck = false;
 
-    # Update a few paths to the Nix-provided versions: kata-images, virtiofsd, and qemu_kvm
-    sed -i \
-      -e "s!$out/share/kata-containers!${kata-images}/share/kata-containers!" \
-      -e "s!^virtio_fs_daemon.*!virtio_fs_daemon=\"${virtiofsd}/bin/virtiofsd\"!" \
-      -e "s!^valid_virtio_fs_daemon_paths.*!valid_virtio_fs_daemon_paths=[\"${qemu_kvm}/libexec/virtiofsd\"]!" \
-      "$out/share/defaults/kata-containers/"*.toml
+  postInstall = ''
+    make -C src/runtime-rs install-configs ${lib.escapeShellArgs kataMakeFlags}
 
-    runHook postInstall
+    ln -s $out/bin/containerd-shim-kata-v2 $out/bin/containerd-shim-kata-qemu-v2
+    ln -s $out/bin/containerd-shim-kata-v2 $out/bin/containerd-shim-kata-clh-v2
+  ''
+  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+    sed -i 's!^firmware = ""!firmware = "${OVMF.fd}/FV/AAVMF_CODE.fd"!' \
+      $out/share/defaults/kata-containers/runtime-rs/configuration-qemu*.toml
   '';
 
   passthru = {
@@ -97,6 +129,7 @@ buildGoModule rec {
     changelog = "https://github.com/kata-containers/kata-containers/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ thomasjm ];
+    mainProgram = "containerd-shim-kata-v2";
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
