From: "SHADOW-x78" <107577376+shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] orbiscreen: init at 0.53.3
Date: Thu, 17 Dec 2026 20:43:16 +0000
Message-ID: <603919.patch.18899d4b5cde@nixpkgs.nixlore.dev>
In-Reply-To: <603919@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919/commits/18899d4b5cde7cb7aaf648e3796ae93ab08b7500
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217204316.9gEJtoT7gNY_Fj3lhNezSh1B_sKNF8VvbgymmUGpcpM@z>

---
 pkgs/by-name/or/orbiscreen/package.nix | 106 +++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/or/orbiscreen/package.nix

diff --git a/pkgs/by-name/or/orbiscreen/package.nix b/pkgs/by-name/or/orbiscreen/package.nix
new file mode 100644
index 000000000000..de1a6a8be1b1
--- /dev/null
+++ b/pkgs/by-name/or/orbiscreen/package.nix
@@ -0,0 +1,106 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, cmake
+, qt6
+, gst_all_1
+, libxkbcommon
+, wayland
+, wayland-protocols
+, libGL
+, libdrm
+, pipewire
+, pulseaudio
+, makeWrapper
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "orbiscreen";
+  version = "0.53.3";
+
+  src = fetchFromGitHub {
+    owner = "shadow-x78";
+    repo = "orbiscreen";
+    tag = "v${version}";
+    hash = "sha256-MUUo0nGY8S8BWRXH/i43g5pnWzivaFcpYfemCZRoJQM=";
+  };
+
+  cargoLock.lockFile = ./Cargo.lock;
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
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${lib.makeSearchPath "lib/gstreamer-1.0" [ gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-ugly gst_all_1.gst-libav ]}"
+  '';
+
+  qtWrapperArgs = [
+    "--set" "ORBISCREEN_CLIENT_DIR" "$out/share/orbiscreen/client"
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Turn Android devices into high-performance secondary monitors for Linux";
+    homepage = "https://orbiscreen.com";
+    changelog = "https://github.com/shadow-x78/orbiscreen/releases";
+    license = licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = platforms.linux;
+    mainProgram = "orbiscreen-gui";
+  };
+}
