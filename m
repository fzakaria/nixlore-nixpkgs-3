From: "dr6m6" <zelegor6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asciispace: init at 0.15.0
Date: Sat, 26 Dec 2026 22:16:06 +0000
Message-ID: <607793.patch.5d6aa8548048@nixpkgs.nixlore.dev>
In-Reply-To: <607793@nixpkgs.nixlore.dev>
References: <607793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607793/commits/5d6aa85480481656f3d21a2f6dcedce2b10691e6
X-GitHub-Login: dr6m6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/as/asciispace/package.nix | 94 ++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/as/asciispace/package.nix

diff --git a/pkgs/by-name/as/asciispace/package.nix b/pkgs/by-name/as/asciispace/package.nix
new file mode 100644
index 000000000000..35b9296e564b
--- /dev/null
+++ b/pkgs/by-name/as/asciispace/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  coreutils,
+  desktop-file-utils,
+  ffmpeg-headless,
+  nodejs,
+  pkg-config,
+  qt6,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "asciispace";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "dr6m6";
+    repo = "asciispace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BShTXZ9dxhOlgAzYU78MeV3WBHmOINL18wvNoaZ2QtM=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  nativeBuildInputs = [
+    nodejs
+    pkg-config
+    qt6.wrapQtAppsHook
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    wayland
+  ];
+
+  env.WAYLAND_PROTOCOLS = "${wayland-protocols}/share/wayland-protocols";
+  enableParallelBuilding = true;
+  buildFlags = [ "studio" ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    desktop-file-utils
+    ffmpeg-headless
+  ];
+  checkTarget = [
+    "check-desktop"
+    "check-studio-ui"
+  ];
+  postCheck = ''
+    desktop-file-validate packaging/asciispace.desktop
+  '';
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+  postInstall = ''
+    substituteInPlace "$out/lib/asciispace/asciispace" \
+      --replace-fail 'set -eu' 'set -eu
+    export PATH="${
+      lib.makeBinPath [
+        coreutils
+        nodejs
+        ffmpeg-headless
+      ]
+    }:$PATH"'
+  '';
+
+  dontWrapQtApps = true;
+  preFixup = ''
+    wrapQtApp "$out/lib/asciispace/desktop/asciispace-studio"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    bash packaging/check-install.sh "$out"
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Animated ASCII wallpapers for Linux";
+    homepage = "https://github.com/dr6m6/asciispace";
+    changelog = "https://github.com/dr6m6/asciispace/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.dr6m6 ];
+    mainProgram = "asciispace";
+    platforms = lib.platforms.linux;
+    badPlatforms = [ lib.systems.inspect.patterns.isBigEndian ];
+  };
+})
