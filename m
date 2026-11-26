From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrb-338: init at 2026.1230.1552
Date: Thu, 26 Nov 2026 20:58:26 +0000
Message-ID: <593842.patch.b9ccf940f65e@nixpkgs.nixlore.dev>
In-Reply-To: <593842@nixpkgs.nixlore.dev>
References: <593842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593842/commits/b9ccf940f65ebbcc51df03499d10cc4e4177326e
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Deepseek 4.1 flash
---
 pkgs/by-name/op/openrb-338/package.nix | 101 +++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/op/openrb-338/package.nix

diff --git a/pkgs/by-name/op/openrb-338/package.nix b/pkgs/by-name/op/openrb-338/package.nix
new file mode 100644
index 000000000000..68fd959af33c
--- /dev/null
+++ b/pkgs/by-name/op/openrb-338/package.nix
@@ -0,0 +1,101 @@
+{
+  alsa-lib,
+  dbus,
+  fetchFromGitHub,
+  lib,
+  libGL,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  nix-update-script,
+  pkg-config,
+  python3,
+  rustPlatform,
+  vulkan-loader,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openrb-338";
+  version = "2026.1230.1552";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pingw33n";
+    repo = "OpenRB-338";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G77JITwB8ixj21pKq9VNCVjCr026XsC8808dARfnjBc=";
+  };
+
+  cargoHash = "sha256-CQPGsHDBQt9RoiaVc4zLmI579m2+EgO4IMvGf+Lne5w=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxkbcommon
+    libGL
+    wayland
+    vulkan-loader
+    dbus
+  ];
+
+  # Some tests need a Python on PATH
+  nativeCheckInputs = [
+    python3
+  ];
+
+  preCheck = ''
+    cp -p target/*-*/release/liborb_plugin.so target/release/
+  '';
+
+  postInstall = ''
+    rm $out/bin/ui-art # developer icon-rendering tool, not a user command
+    rm $out/bin/xtask # developer task runner
+
+    mkdir -p $out/share/applications
+    substitute scripts/OpenRB-338.desktop.in $out/share/applications/OpenRB-338.desktop \
+      --replace-fail '@EXEC@' 'OpenRB-338' \
+      --replace-fail '@ICON@' 'OpenRB-338'
+
+    install -Dm644 assets/ui/app_icon.svg $out/share/icons/hicolor/scalable/apps/OpenRB-338.svg
+  '';
+
+  # winit dlopens its Wayland/X11/xkbcommon dependencies at runtime, so they get stripped by the nix builder
+  postFixup = ''
+    patchelf --add-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}" $out/bin/OpenRB-338
+  '';
+
+  # Neither binary implements --version, so smoke-test the help paths instead
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    "$out/bin/OpenRB-338" --help > /dev/null
+    "$out/bin/orb" --help > /dev/null
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ReBirth RB-338 reimplementation";
+    homepage = "https://pingw33n.github.io/OpenRB-338";
+    changelog = "https://github.com/pingw33n/OpenRB-338/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      gpl3Only
+      ofl
+      unfree
+    ];
+    maintainers = with lib.maintainers; [ gaelj ];
+    mainProgram = "OpenRB-338";
+    platforms = lib.platforms.linux;
+  };
+})
