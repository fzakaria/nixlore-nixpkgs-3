From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsystem4: init at 1.0.0-unstable-2026-12-17
Date: Fri, 18 Dec 2026 11:28:53 +0000
Message-ID: <604172.patch.5bc9c4db4d92@nixpkgs.nixlore.dev>
In-Reply-To: <604172@nixpkgs.nixlore.dev>
References: <604172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604172/commits/5bc9c4db4d92dab0380a054dda935977f72d6a52
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xs/xsystem4/package.nix | 111 +++++++++++++++++++++++++++
 1 file changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/xs/xsystem4/package.nix

diff --git a/pkgs/by-name/xs/xsystem4/package.nix b/pkgs/by-name/xs/xsystem4/package.nix
new file mode 100644
index 000000000000..716ace751123
--- /dev/null
+++ b/pkgs/by-name/xs/xsystem4/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bison,
+  flex,
+  meson,
+  ninja,
+  pkg-config,
+  SDL2,
+  cglm,
+  chibi,
+  ffmpeg-headless,
+  freetype,
+  glew,
+  libffi,
+  libjpeg,
+  libpng,
+  libsndfile,
+  libwebp,
+  readline,
+  zlib,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xsystem4";
+  version = "1.0.0-unstable-2026-12-17";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nunuhara";
+    repo = "xsystem4";
+    rev = "65427de689f7df33538abe172b453dd1874a3851";
+    fetchSubmodules = true;
+    hash = "sha256-Ab3qxWjzu2H2/eZLqJTP2QW9HfLxA55iMwwyhKMOvfY=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/version.h.in \
+      --replace-fail "@VCS_TAG@" "${finalAttrs.version}"
+  '';
+
+  nativeBuildInputs = [
+    bison
+    flex
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    cglm
+    chibi
+    ffmpeg-headless
+    freetype
+    glew
+    libffi
+    libjpeg
+    libpng
+    libsndfile
+    libwebp
+    readline
+    zlib
+  ];
+
+  # Report game errors in a message box instead of the debugger
+  mesonBuildType = "release";
+
+  mesonFlags = [
+    (lib.mesonEnable "opengles" false)
+  ];
+
+  # Don't install the static libsys4 library
+  mesonInstallFlags = [ "--skip-subprojects" ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  checkPhase = ''
+    runHook preCheck
+
+    src/xsystem4 ../test/Run/test.ain
+
+    runHook postCheck
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # Ignore the "nightly" and "alpha-*" tags
+  passthru.updateScript = unstableGitUpdater { tagFormat = "[0-9]*"; };
+
+  meta = {
+    description = "Implementation of AliceSoft's System 4 game engine";
+    homepage = "https://github.com/nunuhara/xsystem4";
+    license = with lib.licenses; [
+      gpl2Plus
+      ofl # HanaMinA.ttf
+      bsd3 # VL-Gothic-Regular.ttf
+    ];
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "xsystem4";
+    platforms = lib.platforms.unix;
+  };
+})
