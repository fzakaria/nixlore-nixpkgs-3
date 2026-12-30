From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] geargrafx: init at 1.9.1
Date: Wed, 30 Dec 2026 18:26:31 +0000
Message-ID: <609523.patch.6a47875cc543@nixpkgs.nixlore.dev>
In-Reply-To: <609523@nixpkgs.nixlore.dev>
References: <609523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609523/commits/6a47875cc54342a8337802f371f1823eb1c2ac41
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ge/geargrafx/package.nix | 97 +++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/ge/geargrafx/package.nix

diff --git a/pkgs/by-name/ge/geargrafx/package.nix b/pkgs/by-name/ge/geargrafx/package.nix
new file mode 100644
index 000000000000..cc49c076c6d0
--- /dev/null
+++ b/pkgs/by-name/ge/geargrafx/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  libGL,
+  makeBinaryWrapper,
+  nix-update-script,
+  pkg-config,
+  sdl3,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "geargrafx";
+  version = "1.9.1";
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "Geargrafx";
+    tag = finalAttrs.version;
+    hash = "sha256-oJqVRlMgaeBvuyVNEEjpm2HD4I/q2e3EbLvW6ic+d9k=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace platforms/linux/debian/geargrafx.desktop \
+      --replace-fail /usr/games/geargrafx geargrafx
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeBinaryWrapper ];
+
+  buildInputs = [ sdl3 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libGL ];
+
+  makeFlags = [
+    "-C"
+    "platforms/${if stdenv.hostPlatform.isDarwin then "macos" else "linux"}"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "GIT_VERSION=${finalAttrs.version}"
+  ];
+
+  # Tests involve copyrighted ROMs
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm755 platforms/linux/geargrafx -t $out/lib/geargrafx
+    install -Dm644 platforms/shared/gamecontrollerdb.txt -t $out/lib/geargrafx
+    cp -r platforms/shared/desktop/shaders $out/lib/geargrafx/
+    mkdir -p $out/lib/geargrafx/mcp $out/bin
+    cp -r platforms/shared/desktop/mcp/resources $out/lib/geargrafx/mcp/
+    ln -s ../lib/geargrafx/geargrafx $out/bin/geargrafx
+
+    install -Dm644 platforms/linux/debian/geargrafx.desktop -t $out/share/applications
+    install -Dm644 platforms/linux/debian/geargrafx.xml -t $out/share/mime/packages
+    for size in 16 24 32 48 64 128 256 512; do
+      install -Dm644 platforms/shared/desktop/icons/geargrafx-$size.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/geargrafx.png
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    make "''${makeFlags[@]}" bundle
+    mkdir -p $out/Applications
+    cp -r platforms/macos/Geargrafx.app $out/Applications/
+    makeWrapper $out/Applications/Geargrafx.app/Contents/MacOS/geargrafx $out/bin/geargrafx
+  ''
+  + ''
+    installManPage platforms/linux/debian/geargrafx.6
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  enableParallelBuilding = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "PC Engine, TurboGrafx-16, SuperGrafx and CD-ROM² emulator and debugger";
+    homepage = "https://github.com/drhelius/Geargrafx";
+    changelog = "https://github.com/drhelius/Geargrafx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "geargrafx";
+    mainDarwinApp = "Geargrafx.app";
+  };
+})
