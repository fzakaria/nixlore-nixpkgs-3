From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] geardox: init at 1.1.0
Date: Wed, 30 Dec 2026 18:26:27 +0000
Message-ID: <609523.patch.1678490fb1e3@nixpkgs.nixlore.dev>
In-Reply-To: <609523@nixpkgs.nixlore.dev>
References: <609523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609523/commits/1678490fb1e3b76b9237aa6e3287eb5082be13f9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ge/geardox/package.nix | 110 ++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/ge/geardox/package.nix

diff --git a/pkgs/by-name/ge/geardox/package.nix b/pkgs/by-name/ge/geardox/package.nix
new file mode 100644
index 000000000000..be927cb999dd
--- /dev/null
+++ b/pkgs/by-name/ge/geardox/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  installShellFiles,
+  libGL,
+  makeBinaryWrapper,
+  nix-update-script,
+  pkg-config,
+  sdl3,
+  soundfont-generaluser-gs,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "geardox";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "Geardox";
+    tag = finalAttrs.version;
+    hash = "sha256-djqfcM/l0BrWFrlXAQ7GfdWFJKDFvuXDGyS2iIyK63I=";
+  };
+
+  postPatch = ''
+    substituteInPlace platforms/linux/debian/geardox.desktop \
+      --replace-fail /usr/games/geardox geardox
+    substituteInPlace platforms/shared/desktop/emu_synth.cpp \
+      --replace-fail '"/usr/share", "soundfonts"' '"${soundfont-generaluser-gs}/share", "soundfonts"'
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeBinaryWrapper ];
+
+  buildInputs = [
+    sdl3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libGL
+  ];
+
+  makeFlags = [
+    "-C"
+    "platforms/${if stdenv.hostPlatform.isDarwin then "macos" else "linux"}"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "GIT_VERSION=${finalAttrs.version}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm755 platforms/linux/geardox -t $out/lib/geardox
+    install -Dm644 platforms/shared/gamecontrollerdb.txt -t $out/lib/geardox
+    cp -r platforms/shared/desktop/shaders $out/lib/geardox/
+    mkdir -p $out/lib/geardox/mcp $out/bin
+    cp -r platforms/shared/desktop/mcp/resources $out/lib/geardox/mcp/
+    ln -s ../lib/geardox/geardox $out/bin/geardox
+
+    install -Dm644 platforms/linux/debian/geardox.desktop -t $out/share/applications
+    install -Dm644 platforms/linux/debian/geardox.xml -t $out/share/mime/packages
+    for size in 16 24 32 48 64 128 256 512; do
+      install -Dm644 platforms/shared/desktop/icons/geardox-$size.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/geardox.png
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    make "''${makeFlags[@]}" bundle
+    mkdir -p $out/Applications
+    cp -r platforms/macos/Geardox.app $out/Applications/
+    makeWrapper $out/Applications/Geardox.app/Contents/MacOS/geardox $out/bin/geardox
+  ''
+  + ''
+    installManPage platforms/linux/debian/geardox.6
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MS-DOS PC emulator and debugger";
+    homepage = "https://github.com/drhelius/Geardox";
+    changelog = "https://github.com/drhelius/Geardox/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryFirmware
+    ];
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "geardox";
+    mainDarwinApp = "Geardox.app";
+  };
+})
