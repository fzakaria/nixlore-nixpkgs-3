From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-music-kontrollers.synthpod: unstable-2021-10-22 -> 0.1.6715
Date: Wed, 16 Dec 2026 09:57:00 +0000
Message-ID: <603127.patch.1eedbf255a7f@nixpkgs.nixlore.dev>
In-Reply-To: <603127@nixpkgs.nixlore.dev>
References: <603127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603127/commits/1eedbf255a7f1189a44a25dc55979e67f2216c15
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../audio/open-music-kontrollers/synthpod.nix | 121 ++++++++++++------
 1 file changed, 82 insertions(+), 39 deletions(-)

diff --git a/pkgs/applications/audio/open-music-kontrollers/synthpod.nix b/pkgs/applications/audio/open-music-kontrollers/synthpod.nix
index ed3c03f7de44..56c212e59906 100644
--- a/pkgs/applications/audio/open-music-kontrollers/synthpod.nix
+++ b/pkgs/applications/audio/open-music-kontrollers/synthpod.nix
@@ -1,45 +1,88 @@
 {
-  callPackage,
-  lilv,
+  lib,
+  stdenv,
+  fetchgit,
+  meson,
+  ninja,
+  pkg-config,
+  cairo,
+  fontconfig,
+  glew,
+  libGL,
+  libGLU,
   libjack2,
-  alsa-lib,
-  zita-alsa-pcmi,
+  libvterm-neovim,
+  libx11,
   libxcb,
-  xcbutilxrm,
+  libxcb-wm,
+  libxext,
+  lilv,
+  lv2,
+  makeFontsConf,
+  serd,
+  sord,
   sratom,
-  gtk2,
-  qt5,
-  libvterm-neovim,
-  robodoc,
-  cmake,
-  ...
-}@args:
-
-callPackage ./generic.nix (
-  args
-  // {
-    pname = "synthpod";
-    version = "unstable-2021-10-22";
-
-    url = "https://git.open-music-kontrollers.ch/lv2/synthpod/snapshot/synthpod-6f284bdad882037a522c120af92b96d8abf2de60.tar.xz";
-    sha256 = "sha256-59WBlOKum5Pcmq2CfFfRHCNEa8uPCoBk0kSjFlIcypw=";
-
-    additionalBuildInputs = [
-      lilv
-      libjack2
-      alsa-lib
-      zita-alsa-pcmi
-      libxcb
-      xcbutilxrm
-      sratom
-      gtk2
-      qt5.qtbase
-      qt5.wrapQtAppsHook
-      libvterm-neovim
-      robodoc
-      cmake
-    ];
+  xcbutilxrm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "synthpod";
+  version = "0.1.6715";
+
+  src = fetchgit {
+    url = "https://git.ventosus.ch/synthpod";
+    rev = "54c285cfe0fbd80dc574101a8a2952cf3374fc38";
+    hash = "sha256-DDx/OGjX+xO6H0L+wSrlFEi8f0kozQ9Jm6mLlo07q6s=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    fontconfig
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    fontconfig
+    glew
+    libGL
+    libGLU
+    libjack2
+    libvterm-neovim
+    libx11
+    libxcb
+    libxcb-wm
+    libxext
+    lilv
+    lv2
+    serd
+    sord
+    sratom
+    xcbutilxrm
+  ];
+
+  nativeCheckInputs = [
+    lv2
+    sord
+  ];
+
+  doCheck = true;
+
+  # d2tk's tests check with fc-list that its fonts are installed; they are
+  # bundled in the source
+  env.FONTCONFIG_FILE = makeFontsConf {
+    fontDirectories = [ "${finalAttrs.src}/subprojects/d2tk/ttf" ];
+  };
 
+  meta = {
     description = "Lightweight Nonlinear LV2 Plugin Container";
-  }
-)
+    homepage = "https://www.ventosus.ch/synthpod/";
+    license = lib.licenses.artistic2;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+  };
+})
