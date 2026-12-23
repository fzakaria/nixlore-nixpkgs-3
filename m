From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nightjar: init at 8.1.1
Date: Wed, 23 Dec 2026 22:25:28 +0000
Message-ID: <606673.patch.ca4a57d2f302@nixpkgs.nixlore.dev>
In-Reply-To: <606673@nixpkgs.nixlore.dev>
References: <606673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606673/commits/ca4a57d2f302f251effdf5309296d798fc730f39
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ni/nightjar/package.nix  | 221 ++++++++++++++++++++++++++
 pkgs/by-name/ni/nightjar/pyrowave.nix |  67 ++++++++
 pkgs/by-name/ni/nightjar/update.sh    |  22 +++
 3 files changed, 310 insertions(+)
 create mode 100644 pkgs/by-name/ni/nightjar/package.nix
 create mode 100644 pkgs/by-name/ni/nightjar/pyrowave.nix
 create mode 100755 pkgs/by-name/ni/nightjar/update.sh

diff --git a/pkgs/by-name/ni/nightjar/package.nix b/pkgs/by-name/ni/nightjar/package.nix
new file mode 100644
index 000000000000..ad45b04fcf6b
--- /dev/null
+++ b/pkgs/by-name/ni/nightjar/package.nix
@@ -0,0 +1,221 @@
+{
+  lib,
+  fetchFromGitHub,
+  addDriverRunpath,
+  alsa-lib,
+  callPackage,
+  cmake,
+  dbus,
+  ffmpeg-headless,
+  fontconfig,
+  gtk3,
+  libGL,
+  libayatana-appindicator,
+  libde265,
+  libdecor,
+  libdrm,
+  libgbm,
+  libopus,
+  libpulseaudio,
+  libusb1,
+  libx11,
+  libxcursor,
+  libxext,
+  libxfixes,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  libxscrnsaver,
+  libxtst,
+  makeBinaryWrapper,
+  nasm,
+  pipewire,
+  pkg-config,
+  pulseaudio,
+  rustPlatform,
+  systemdLibs,
+  util-linux,
+  versionCheckHook,
+  vulkan-loader,
+  wayland,
+  wayland-scanner,
+  wl-clipboard,
+  writableTmpDirAsHomeHook,
+  xdg-utils,
+}:
+
+let
+  # loaded at runtime by the vendored SDL and nightjar
+  dlopenLibs = [
+    alsa-lib
+    dbus
+    gtk3
+    libGL
+    libayatana-appindicator
+    libdecor
+    libdrm
+    libgbm
+    libpulseaudio
+    libx11
+    libxcursor
+    libxext
+    libxfixes
+    libxi
+    libxkbcommon
+    libxrandr
+    libxscrnsaver
+    libxtst
+    pipewire
+    systemdLibs
+    vulkan-loader
+    wayland
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nightjar";
+  version = "8.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "RamazanKara";
+    repo = "nightjar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cdob6iKLTvRPtqyzaBqoNaNb+psVIfEZ/xIzvgW1cIg=";
+    # patched SDL, can't use sdl3 from nixpkgs
+    fetchSubmodules = true;
+  };
+
+  # autostart must launch the wrapper
+  # usbip must match the running kernel
+  postPatch = ''
+    grep -qx 'pyrowave_commit=${finalAttrs.passthru.pyrowave.src.rev}' protocol/desktop-media/pyrowave-sdk.pin
+
+    substituteInPlace protocol/desktop-{media,usb}/Cargo.toml \
+      --replace-fail 'rusb = { version = "0.9", features = ["vendored"] }' 'rusb = "0.9"'
+
+    substituteInPlace protocol/desktop/src/autostart.rs \
+      --replace-fail 'let current = std::env::current_exe().ok();' \
+        "let current = Some(PathBuf::from(\"$out/bin/nightjar\"));"
+
+    substituteInPlace protocol/desktop-media/src/usb_linux.rs \
+      --replace-fail '[&str; 4] = [' '[&str; 5] = ["/run/current-system/sw/bin", '
+
+    substituteInPlace protocol/desktop-media/src/usb_linux/tests.rs \
+      --replace-fail ':/usr/bin:/bin"' ":$PATH\""
+
+    substituteInPlace protocol/desktop-media/src/usb_linux.rs protocol/desktop/packaging/linux/usb/* \
+      --replace-fail /usr/lib/nightjar $out/lib/nightjar
+
+    substituteInPlace protocol/desktop-media/src/usb_linux.rs protocol/desktop/packaging/linux/usb/nightjar-usb-helper \
+      --replace-fail /usr/lib/udev $out/lib/udev \
+      --replace-fail /usr/share/polkit-1 $out/share/polkit-1
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+    nasm
+    pkg-config
+    rustPlatform.bindgenHook
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    ffmpeg-headless
+    libde265
+    libopus
+    libusb1
+  ]
+  ++ dlopenLibs;
+
+  cargoHash = "sha256-u0j0Uu/hm+OthxFeX0dG6kPcYM3twMn9SHHN7HtmXKw=";
+
+  nativeCheckInputs = [
+    util-linux
+    writableTmpDirAsHomeHook
+  ];
+
+  # expects /usr paths
+  checkFlags = [
+    "--skip"
+    "usb_linux::tests::what_the_install_creates_is_not_writable_by_others"
+    "--skip"
+    "ui::tests::picture_tests::the_picture_chosen_before_comes_first_and_automatic_says_what_it_brings"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/nightjar
+    mv $out/bin/nightjar $out/lib/nightjar/nightjar
+    ln -s ${finalAttrs.passthru.pyrowave}/lib/libpyrowave-shared.so $out/lib/nightjar/
+
+    pushd protocol/desktop/packaging
+    install -Dm644 linux/io.github.ramazankara.nightjar.desktop -t $out/share/applications
+    install -Dm644 linux/io.github.ramazankara.nightjar.metainfo.xml -t $out/share/metainfo
+    for icon in icons/[0-9]*.png; do
+      size=$(basename $icon .png)
+      install -Dm644 $icon $out/share/icons/hicolor/''${size}x$size/apps/io.github.ramazankara.nightjar.png
+    done
+    install -Dm644 linux/udev/*.rules linux/usb/*.rules -t $out/lib/udev/rules.d
+    install -Dm644 linux/usb/*.policy -t $out/share/polkit-1/actions
+    install -Dm755 linux/usb/nightjar-usb-helper -t $out/lib/nightjar
+    popd
+
+    substituteInPlace $out/lib/nightjar/nightjar-usb-helper \
+      --replace-fail 'PATH=/usr/sbin:' 'PATH=/run/current-system/sw/bin:/usr/sbin:'
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postFixup = ''
+    patchelf $out/lib/nightjar/nightjar --add-rpath ${lib.makeLibraryPath dlopenLibs}:${addDriverRunpath.driverLink}/lib
+    makeWrapper $out/lib/nightjar/nightjar $out/bin/nightjar --suffix PATH : ${
+      lib.makeBinPath [
+        fontconfig
+        pulseaudio
+        wl-clipboard
+        xdg-utils
+      ]
+    }
+  '';
+
+  buildAndTestSubdir = "protocol";
+
+  cargoBuildFlags = [ "--package=nightjar-desktop" ];
+
+  cargoRoot = "protocol";
+
+  cargoTestFlags = [
+    "--package"
+    "nightjar-desktop"
+    "--package"
+    "nightjar-desktop-config"
+    "--package"
+    "nightjar-desktop-media"
+    "--package"
+    "nightjar-desktop-ui"
+    "--package"
+    "nightjar-desktop-usb"
+  ];
+
+  # same profile as upstream CI
+  checkType = "debug";
+  dontUseCmakeConfigure = true;
+  useNextest = true;
+
+  passthru = {
+    pyrowave = callPackage ./pyrowave.nix { nightjar-src = finalAttrs.src; };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Low-latency game streaming client for Moonlight-compatible hosts";
+    homepage = "https://rubylight.de/nightjar/";
+    changelog = "https://github.com/RamazanKara/nightjar/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nightjar";
+  };
+})
diff --git a/pkgs/by-name/ni/nightjar/pyrowave.nix b/pkgs/by-name/ni/nightjar/pyrowave.nix
new file mode 100644
index 000000000000..1c1c3cd03a7c
--- /dev/null
+++ b/pkgs/by-name/ni/nightjar/pyrowave.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nightjar-src,
+  ninja,
+  vulkan-headers,
+  vulkan-loader,
+  vulkan-volk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nightjar-pyrowave";
+  version = "0-unstable-2026-11-11";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Themaister";
+    repo = "pyrowave";
+    rev = "a32b05e03d70826b19d4d11ff74fe166ed74371b";
+    hash = "sha256-kUxx8fPohVoeNK3mDaowWrGgqMdD90Swr1MPge22uH8=";
+  };
+
+  # patch 0002 is omitted, it only affects the encoder
+  postPatch = ''
+    cp -r --no-preserve=mode ${finalAttrs.passthru.granite} Granite
+    rmdir Granite/third_party/{volk,khronos/vulkan-headers}
+    ln -s ${vulkan-volk.src} Granite/third_party/volk
+    ln -s ${vulkan-headers.src} Granite/third_party/khronos/vulkan-headers
+
+    for patch in ${nightjar-src}/app/src/main/jni/pyrowave-renderer/patches/*.patch; do
+      patch -p1 < $patch
+    done
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ];
+
+  postFixup = ''
+    patchelf $out/lib/libpyrowave-shared.so --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
+  '';
+
+  passthru.granite = fetchFromGitHub {
+    owner = "Themaister";
+    repo = "Granite";
+    rev = "53090429539bf3404250d18fe58db971f0907c04";
+    hash = "sha256-9ro0Tsf22ZQEG9CID5/7AbpZmrzZb0DyBlr/rnvvfHE=";
+  };
+
+  meta = {
+    description = "Intra-only GPU video codec, with Nightjar's decoder patches";
+    homepage = "https://github.com/Themaister/pyrowave";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ni/nightjar/update.sh b/pkgs/by-name/ni/nightjar/update.sh
new file mode 100755
index 000000000000..3e017be06316
--- /dev/null
+++ b/pkgs/by-name/ni/nightjar/update.sh
@@ -0,0 +1,22 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix-update
+# shellcheck shell=bash
+
+set -euo pipefail
+
+nix-update nightjar
+
+src=$(nix-build --no-out-link -A nightjar.src)
+rev=$(sed -n 's/^pyrowave_commit=//p' "$src/protocol/desktop-media/pyrowave-sdk.pin")
+
+if [[ $rev == "$(nix-instantiate --eval --raw -A nightjar.pyrowave.src.rev)" ]]; then
+  exit 0
+fi
+
+date=$(curl -fsSL ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
+  "https://api.github.com/repos/Themaister/pyrowave/commits/$rev" | jq -r '.commit.committer.date[:10]')
+update-source-version nightjar.pyrowave "0-unstable-$date" --rev="$rev"
+
+pyrowave=$(nix-build --no-out-link -A nightjar.pyrowave.src)
+granite=$(sed -n 's/^GRANITE_COMMIT=//p' "$pyrowave/checkout_granite.sh")
+update-source-version nightjar.pyrowave --ignore-same-version --source-key=granite --rev="$granite"
