From: "SHADOW-x78" <107577376+shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orbiscreen: init at 0.53.4
Date: Thu, 17 Dec 2026 20:43:17 +0000
Message-ID: <603919.patch.94479f36f122@nixpkgs.nixlore.dev>
In-Reply-To: <603919@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919/commits/94479f36f122612b72676a360de359fb51689d3b
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbiscreen/package.nix | 121 +++++++++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/or/orbiscreen/package.nix

diff --git a/pkgs/by-name/or/orbiscreen/package.nix b/pkgs/by-name/or/orbiscreen/package.nix
new file mode 100644
index 000000000000..d4bc6b69857a
--- /dev/null
+++ b/pkgs/by-name/or/orbiscreen/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  qt6,
+  gst_all_1,
+  libxkbcommon,
+  wayland,
+  wayland-protocols,
+  libGL,
+  libdrm,
+  pipewire,
+  pulseaudio,
+  makeWrapper,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "orbiscreen";
+  version = "0.53.4";
+
+  src = fetchFromGitHub {
+    owner = "shadow-x78";
+    repo = "orbiscreen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NwpksH2vgrpccaYW2F1R6V8cfIzkMtlKYUaNnw7w+IU=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-J5Sx9hACnB28EjqU9SWitPopoRFvPc0nTwe6Yxe9tv8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    makeWrapper
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
+    libxkbcommon
+    wayland
+    wayland-protocols
+    libGL
+    libdrm
+    pipewire
+    pulseaudio
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    cargo build --release --workspace --locked
+    cmake -S gui -B build-gui -DCMAKE_BUILD_TYPE=Release
+    cmake --build build-gui -j"$NIX_BUILD_CORES"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 target/release/orbiscreen "$out/bin/orbiscreen"
+    install -Dm755 build-gui/orbiscreen-gui "$out/bin/orbiscreen-gui"
+
+    scripts/stage-web-client.sh "$out/share/orbiscreen/client"
+
+    install -Dm644 data/com.orbiscreen.host.desktop "$out/share/applications/com.orbiscreen.host.desktop"
+    install -Dm644 data/com.orbiscreen.host.metainfo.xml \
+      "$out/share/metainfo/com.orbiscreen.host.metainfo.xml"
+    install -Dm644 data/orbiscreen.svg "$out/share/icons/hicolor/scalable/apps/orbiscreen.svg"
+    for size in 16 22 24 32 48 64 128 256 512; do
+      install -Dm644 "gui/icons/''${size}x''${size}.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/orbiscreen.png"
+      ln -sf orbiscreen.png "$out/share/icons/hicolor/''${size}x''${size}/apps/orbiscreen-gui.png"
+    done
+    ln -sf orbiscreen.svg "$out/share/icons/hicolor/scalable/apps/orbiscreen-gui.svg"
+    install -Dm644 data/99-orbiscreen-usb.rules "$out/lib/udev/rules.d/99-orbiscreen-usb.rules"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/orbiscreen" \
+      --set ORBISCREEN_CLIENT_DIR "$out/share/orbiscreen/client" \
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${
+        lib.makeSearchPath "lib/gstreamer-1.0" [
+          gst_all_1.gstreamer
+          gst_all_1.gst-plugins-base
+          gst_all_1.gst-plugins-good
+          gst_all_1.gst-plugins-bad
+          gst_all_1.gst-plugins-ugly
+          gst_all_1.gst-libav
+        ]
+      }"
+  '';
+
+  qtWrapperArgs = [
+    "--set"
+    "ORBISCREEN_CLIENT_DIR"
+    "$out/share/orbiscreen/client"
+  ];
+
+  # Tests need live DRM/EVDI/uinput/display and socket resources; upstream CI runs them.
+  doCheck = false;
+
+  meta = {
+    description = "Turn Android devices into high-performance secondary monitors for Linux";
+    homepage = "https://orbiscreen.com";
+    changelog = "https://github.com/shadow-x78/orbiscreen/releases";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.shadow-x78 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "orbiscreen-gui";
+  };
+})
