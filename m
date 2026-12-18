From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system3-sdl2: init at 1.8.0
Date: Fri, 18 Dec 2026 12:39:19 +0000
Message-ID: <604194.patch.56ac696ce6a7@nixpkgs.nixlore.dev>
In-Reply-To: <604194@nixpkgs.nixlore.dev>
References: <604194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604194/commits/56ac696ce6a746db28b35b8028ec839cdc8e840e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sy/system3-sdl2/package.nix | 65 ++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/sy/system3-sdl2/package.nix

diff --git a/pkgs/by-name/sy/system3-sdl2/package.nix b/pkgs/by-name/sy/system3-sdl2/package.nix
new file mode 100644
index 000000000000..5a73fdecc660
--- /dev/null
+++ b/pkgs/by-name/sy/system3-sdl2/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  SDL2,
+  SDL2_ttf,
+  libx11,
+  nlohmann_json,
+  rtmidi,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "system3-sdl2";
+  version = "1.8.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kichikuou";
+    repo = "system3-sdl2";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-LvxxeX8y+9dg7mc9cAMs95RHq/Hlm/HDyOi49VG9WGU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_ttf
+    nlohmann_json
+    rtmidi
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libx11 ];
+
+  # RtMidi 6.0.0 aborts when CoreMIDI is unavailable, as in the darwin sandbox
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Implementation of AliceSoft's System 1-3 game engines";
+    homepage = "https://github.com/kichikuou/system3-sdl2";
+    changelog = "https://github.com/kichikuou/system3-sdl2/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl2Only
+      asl20 # MTLc3m.ttf
+    ];
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "system3";
+    platforms = lib.platforms.unix;
+  };
+})
