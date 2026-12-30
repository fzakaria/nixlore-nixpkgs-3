From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gearcoleco: init at 1.8.3
Date: Wed, 30 Dec 2026 18:26:26 +0000
Message-ID: <609523.patch.4bfc78570bc8@nixpkgs.nixlore.dev>
In-Reply-To: <609523@nixpkgs.nixlore.dev>
References: <609523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609523/commits/4bfc78570bc8dfd4613e4aa415646c4bd6c78399
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ge/gearcoleco/package.nix | 96 ++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/ge/gearcoleco/package.nix

diff --git a/pkgs/by-name/ge/gearcoleco/package.nix b/pkgs/by-name/ge/gearcoleco/package.nix
new file mode 100644
index 000000000000..458b6f627153
--- /dev/null
+++ b/pkgs/by-name/ge/gearcoleco/package.nix
@@ -0,0 +1,96 @@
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
+  pname = "gearcoleco";
+  version = "1.8.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "Gearcoleco";
+    tag = finalAttrs.version;
+    hash = "sha256-oe4JCUGsDy9ErDmuAqx7uYzNGj6ZUJnD5PwQfj/3bYo=";
+  };
+
+  postPatch = ''
+    substituteInPlace platforms/linux/debian/gearcoleco.desktop \
+      --replace-fail /usr/games/gearcoleco gearcoleco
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
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm755 platforms/linux/gearcoleco -t $out/lib/gearcoleco
+    install -Dm644 platforms/shared/gamecontrollerdb.txt -t $out/lib/gearcoleco
+    cp -r platforms/shared/desktop/shaders $out/lib/gearcoleco/
+    mkdir -p $out/lib/gearcoleco/mcp $out/bin
+    cp -r platforms/shared/desktop/mcp/resources $out/lib/gearcoleco/mcp/
+    ln -s ../lib/gearcoleco/gearcoleco $out/bin/gearcoleco
+
+    install -Dm644 platforms/linux/debian/gearcoleco.desktop -t $out/share/applications
+    install -Dm644 platforms/linux/debian/gearcoleco.xml -t $out/share/mime/packages
+    for size in 16 24 32 48 64 128 256 512; do
+      install -Dm644 platforms/shared/desktop/icons/gearcoleco-$size.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/gearcoleco.png
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    make "''${makeFlags[@]}" bundle
+    mkdir -p $out/Applications
+    cp -r platforms/macos/Gearcoleco.app $out/Applications/
+    makeWrapper $out/Applications/Gearcoleco.app/Contents/MacOS/gearcoleco $out/bin/gearcoleco
+  ''
+  + ''
+    installManPage platforms/linux/debian/gearcoleco.6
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
+    description = "ColecoVision and ADAM emulator and debugger";
+    homepage = "https://github.com/drhelius/Gearcoleco";
+    changelog = "https://github.com/drhelius/Gearcoleco/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "gearcoleco";
+    mainDarwinApp = "Gearcoleco.app";
+  };
+})
