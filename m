From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] driftwm: init at 0.21.0
Date: Mon, 21 Dec 2026 11:30:50 +0000
Message-ID: <605456.patch.c455d6c2e143@nixpkgs.nixlore.dev>
In-Reply-To: <605456@nixpkgs.nixlore.dev>
References: <605456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605456/commits/c455d6c2e14389f137b543a21fdfa5a461225613
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/dr/driftwm/package.nix | 123 ++++++++++++++++++++++++++++
 1 file changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/dr/driftwm/package.nix

diff --git a/pkgs/by-name/dr/driftwm/package.nix b/pkgs/by-name/dr/driftwm/package.nix
new file mode 100644
index 000000000000..bde3621449f3
--- /dev/null
+++ b/pkgs/by-name/dr/driftwm/package.nix
@@ -0,0 +1,123 @@
+{
+  autoPatchelfHook,
+  fetchFromGitHub,
+  lib,
+  libdisplay-info_0_3,
+  libdrm,
+  libgbm,
+  libglvnd,
+  libinput,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  seatd,
+  stdenv,
+  systemd,
+  versionCheckHook,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "driftwm";
+  version = "0.21.0";
+
+  src = fetchFromGitHub {
+    owner = "malbiruk";
+    repo = "driftwm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/3+YoKyj3lhdD0RPH08UdtyYl5mTODqZ06phqmxw5WY=";
+  };
+
+  cargoHash = "sha256-hFu0TgDABUbIeO6j4KfVCrzOcK7IsV0V1/xK2AvDc8Q=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    pkg-config
+  ];
+
+  # Based on upstream's flake.nix
+  buildInputs = [
+    # libdisplay-info-sys requires libdisplay-info below 0.4
+    libdisplay-info_0_3
+    libdrm
+    libgbm
+    libglvnd
+    libinput
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    seatd
+    systemd
+    wayland
+  ];
+
+  # Libraries loaded with dlopen at runtime
+  runtimeDependencies = [
+    libglvnd
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    wayland
+  ];
+
+  # Tests dlopen libwayland-client before autoPatchelfHook runs
+  preCheck = ''
+    export LD_LIBRARY_PATH=${lib.makeLibraryPath [ wayland ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
+  '';
+
+  # Cargo builds into a per-target directory, so point the Makefile at it
+  postInstall = ''
+    make install PREFIX=$out SYSCONFDIR=$out/etc \
+      TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}
+
+    substituteInPlace $out/share/wayland-sessions/driftwm.desktop \
+      --replace-fail "Exec=driftwm-session" "Exec=$out/bin/driftwm-session"
+    substituteInPlace $out/lib/systemd/user/driftwm.service \
+      --replace-fail "ExecStart=driftwm" "ExecStart=$out/bin/driftwm"
+
+    # Point the example wallpaper paths at the NixOS system profile
+    substituteInPlace $out/etc/driftwm/config.reference.toml \
+      --replace-fail "/usr/local/share/driftwm" "/run/current-system/sw/share/driftwm"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    providedSessions = [ "driftwm" ];
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Trackpad-first infinite canvas Wayland compositor";
+    longDescription = ''
+      Traditional window managers arrange windows to fit your screen.
+      driftwm flips this: windows float on an infinite 2D canvas and
+      you move the viewport around them.  Designed with laptops in
+      mind; trackpad support keeps getting better while display size
+      stays limited, so treating your screen as a camera onto a larger
+      canvas makes sense.  Pan, zoom, and navigate with trackpad
+      gestures.  No workspaces, no tiling, just drift.
+    '';
+    homepage = "https://github.com/malbiruk/driftwm";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "driftwm";
+    platforms = lib.platforms.linux;
+  };
+})
