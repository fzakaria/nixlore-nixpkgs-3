From: "berker-z" <berker.zor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] marcel-rs: init at 0-unstable-2027-01-02
Date: Sat, 02 Jan 2027 17:00:58 +0000
Message-ID: <610679.patch.c733c99d8fcc@nixpkgs.nixlore.dev>
In-Reply-To: <610679@nixpkgs.nixlore.dev>
References: <610679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610679/commits/c733c99d8fccbaff4308718b045ec52033de1506
X-GitHub-Login: berker-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102170058.z1gVKFCcAjxTVJKCImkDTisvmJNVHLk6Tu_uYP8LhQk@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ma/marcel-rs/package.nix | 133 ++++++++++++++++++++++++++
 1 file changed, 133 insertions(+)
 create mode 100644 pkgs/by-name/ma/marcel-rs/package.nix

diff --git a/pkgs/by-name/ma/marcel-rs/package.nix b/pkgs/by-name/ma/marcel-rs/package.nix
new file mode 100644
index 000000000000..d42f5adf98be
--- /dev/null
+++ b/pkgs/by-name/ma/marcel-rs/package.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+  pkg-config,
+  cmake,
+  lld,
+  appstream,
+  desktop-file-utils,
+  dbus,
+  alsa-lib,
+  expat,
+  fontconfig,
+  freetype,
+  glib,
+  libGL,
+  libheif,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxrandr,
+  poppler-utils,
+  _7zz,
+}:
+
+let
+  runtimeLibraries = [
+    alsa-lib
+    expat
+    fontconfig
+    freetype
+    libGL
+    libxkbcommon
+    vulkan-loader
+    wayland
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxrandr
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "marcel-rs";
+  version = "0-unstable-2027-01-02";
+
+  src = fetchFromGitHub {
+    owner = "berker-z";
+    repo = "marcel";
+    rev = "02083bac25f8b384f60e9ccb78d631f4788ce04f";
+    hash = "sha256-qrLCuFt6R+gwYYP3CfTfYHnN5ZCKlju7aqnkSgc4H3M=";
+  };
+
+  cargoHash = "sha256-XUB2vMxTRcs9Imbm20IB80OHRLj0bJYPsuHS5wTHI1I=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    makeWrapper
+    pkg-config
+    cmake
+    lld
+  ];
+
+  buildInputs = runtimeLibraries ++ [ libheif ];
+  nativeCheckInputs = [
+    dbus
+    _7zz
+  ];
+
+  preCheck = ''
+    export HOME="$TMPDIR"
+    export XDG_DATA_HOME="$TMPDIR/.local/share"
+    export MARCEL_TEST_DBUS_SESSION_CONFIG="$PWD/packaging/test-session.conf"
+    export MARCEL_TEST_REQUIRE_7ZZ=1
+    export LD_LIBRARY_PATH=${lib.makeLibraryPath [ libheif ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
+    mkdir -p "$XDG_DATA_HOME/Trash/files" "$XDG_DATA_HOME/Trash/info"
+  '';
+
+  postInstall = ''
+    make install-data PREFIX="$out" PORTAL=0 SEVENZIP=${lib.getExe' _7zz "7zz"}
+
+    # Install the service templates for the opt-in NixOS integrations.
+    install -Dm644 packaging/org.freedesktop.FileManager1.service \
+      "$out/share/marcel/org.freedesktop.FileManager1.service"
+    install -Dm644 packaging/org.freedesktop.impl.portal.desktop.marcel.service \
+      "$out/share/marcel/org.freedesktop.impl.portal.desktop.marcel.service"
+    install -Dm644 packaging/marcel.portal "$out/share/marcel/marcel.portal"
+
+    wrapProgram "$out/bin/marcel-rs" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          glib
+          poppler-utils
+        ]
+      } \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath (runtimeLibraries ++ [ libheif ])}
+  '';
+
+  nativeInstallCheckInputs = [
+    appstream
+    desktop-file-utils
+  ];
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    appstreamcli validate --no-net --explain "$out/share/metainfo/io.github.berker_z.Marcel.metainfo.xml"
+    desktop-file-validate "$out/share/applications/"*.desktop
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Preview-first graphical file explorer";
+    homepage = "https://github.com/berker-z/marcel";
+    changelog = "https://github.com/berker-z/marcel/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    # The app is MIT, the bundled icons are GPL-3.0-or-later, and the fonts are OFL.
+    license = with lib.licenses; [
+      mit
+      gpl3Plus
+      ofl
+    ];
+    maintainers = with lib.maintainers; [ berker-z ];
+    mainProgram = "marcel-rs";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
