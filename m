From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsystem35-sdl2: init at 2.20.0
Date: Fri, 18 Dec 2026 12:16:27 +0000
Message-ID: <604188.patch.7fa85e1794c4@nixpkgs.nixlore.dev>
In-Reply-To: <604188@nixpkgs.nixlore.dev>
References: <604188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604188/commits/7fa85e1794c427b63e1d8006506de12bbe9fc5e9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xs/xsystem35-sdl2/package.nix | 74 ++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/xs/xsystem35-sdl2/package.nix

diff --git a/pkgs/by-name/xs/xsystem35-sdl2/package.nix b/pkgs/by-name/xs/xsystem35-sdl2/package.nix
new file mode 100644
index 000000000000..15f2e2dd6f27
--- /dev/null
+++ b/pkgs/by-name/xs/xsystem35-sdl2/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  asciidoctor,
+  cmake,
+  gettext,
+  pkg-config,
+  SDL2,
+  SDL2_mixer,
+  cjson,
+  freetype,
+  libintl,
+  libwebp,
+  portmidi,
+  zlib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xsystem35-sdl2";
+  version = "2.20.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kichikuou";
+    repo = "xsystem35-sdl2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tC6YlrFMbADMjpy/zInXmiYxGp6WT5jjc5qV3kW/9Wk=";
+  };
+
+  nativeBuildInputs = [
+    asciidoctor
+    cmake
+    gettext
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+    cjson
+    freetype
+    libintl
+    libwebp
+    portmidi
+    zlib
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Implementation of AliceSoft's System 3.x game engine";
+    homepage = "https://github.com/kichikuou/xsystem35-sdl2";
+    changelog = "https://github.com/kichikuou/xsystem35-sdl2/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl2Plus
+      asl20 # MTLc3m.ttf
+      ipa # mincho.ttf
+    ];
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "xsystem35";
+    platforms = lib.platforms.unix;
+  };
+})
