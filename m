From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ai5-sdl2: init at 1.5.0
Date: Sun, 20 Dec 2026 08:37:05 +0000
Message-ID: <604982.patch.5e23b85e04a0@nixpkgs.nixlore.dev>
In-Reply-To: <604982@nixpkgs.nixlore.dev>
References: <604982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604982/commits/5e23b85e04a0356ecd1137658a2b20d42590c1f7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ai/ai5-sdl2/include-limits.patch | 21 +++++
 pkgs/by-name/ai/ai5-sdl2/package.nix          | 79 +++++++++++++++++++
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/ai/ai5-sdl2/include-limits.patch
 create mode 100644 pkgs/by-name/ai/ai5-sdl2/package.nix

diff --git a/pkgs/by-name/ai/ai5-sdl2/include-limits.patch b/pkgs/by-name/ai/ai5-sdl2/include-limits.patch
new file mode 100644
index 000000000000..a7a9183ab283
--- /dev/null
+++ b/pkgs/by-name/ai/ai5-sdl2/include-limits.patch
@@ -0,0 +1,21 @@
+From 932c653b1b9b35298b9b437bfc0b3447331955eb Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Sun, 20 Dec 2026 05:15:50 -0300
+Subject: [PATCH] Fix build on macOS
+
+---
+ src/main.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/main.c b/src/main.c
+index 7bcf3efd01f397815319d90d240eb58431efa311..5dbd6f785cc39cb988c5c1325c66936d478e69bd 100644
+--- a/src/main.c
++++ b/src/main.c
+@@ -17,6 +17,7 @@
+ #include <stdlib.h>
+ #include <string.h>
+ #include <errno.h>
++#include <limits.h>
+ #include <time.h>
+ #include <sys/stat.h>
+ #include <unistd.h>
diff --git a/pkgs/by-name/ai/ai5-sdl2/package.nix b/pkgs/by-name/ai/ai5-sdl2/package.nix
new file mode 100644
index 000000000000..e94b9002d88c
--- /dev/null
+++ b/pkgs/by-name/ai/ai5-sdl2/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  SDL2,
+  SDL2_ttf,
+  ffmpeg-headless,
+  libpng,
+  libsndfile,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ai5-sdl2";
+  version = "1.5.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nunuhara";
+    repo = "ai5-sdl2";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-Z/6uHhBbAvhrL1RETXDWfVwf3Ku0575T5OGaBx4XyaU=";
+  };
+
+  # Fix "use of undeclared identifier 'PATH_MAX'" on darwin
+  # https://github.com/nunuhara/ai5-sdl2/pull/14, remove once merged and released
+  patches = [ ./include-limits.patch ];
+
+  postPatch = ''
+    substituteInPlace version.h.in \
+      --replace-fail "@VCS_TAG@" "${finalAttrs.version}"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_ttf
+    ffmpeg-headless
+    libpng
+    libsndfile
+  ];
+
+  mesonBuildType = "release";
+
+  # Don't install the static libai5 library
+  mesonInstallFlags = [ "--skip-subprojects" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Implementation of elf's AI5WIN game engine";
+    homepage = "https://github.com/nunuhara/ai5-sdl2";
+    changelog = "https://github.com/nunuhara/ai5-sdl2/blob/${finalAttrs.src.tag}/VERSION.md";
+    license = with lib.licenses; [
+      gpl2Plus
+      asl20 # Kosugi-Regular.ttf
+      lgpl21Plus # wine_tahoma.ttf
+      ofl # DotGothic16-Regular.ttf, NotoSansJP-Thin.ttf
+    ];
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "ai5";
+    platforms = lib.platforms.unix;
+  };
+})
