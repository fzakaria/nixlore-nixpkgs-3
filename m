From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qmplay2: use yt-dlp from nixpkgs, disable auto-updates and enable QML
Date: Sun, 02 Aug 2026 19:02:54 +0000
Message-ID: <548515.patch.4a442086501b@nixpkgs.nixlore.dev>
In-Reply-To: <548515@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515/commits/4a442086501b37bbc2b9442ff965b7f92153a9ca
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: blurrq <137473539+blurrq@github.com>
---
 pkgs/by-name/qm/qmplay2/package.nix | 94 ++++++++++++++++++-----------
 1 file changed, 60 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 2cfc80016ca9..a9ff4712211d 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -7,32 +7,31 @@
   ffmpeg,
   fribidi,
   game-music-emu,
-  libxdmcp,
-  libxv,
   libass,
   libcddb,
   libcdio,
+  libmpg123,
+  libogg,
+  libopenmpt,
   libpulseaudio,
   libsidplayfp,
+  libsysprof-capture,
   libva,
+  libvorbis,
+  libx11,
   libxcb,
+  libxdmcp,
+  libxv,
   ninja,
+  pipewire,
   pkg-config,
-  shaderc,
   qt5,
   qt6,
+  rubberband,
+  shaderc,
   taglib,
   vulkan-headers,
-  vulkan-tools,
-  deno,
-  expat,
-  libmpg123,
-  libogg,
-  libopenmpt,
-  libsysprof-capture,
-  libvorbis,
-  pipewire,
-  rubberband,
+  yt-dlp,
   # Configurable options
   qtVersion ? "6", # Can be 5 or 6
 }:
@@ -51,8 +50,21 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     pushd src
     cp -va ${sources.qmvk.src}/* qmvk/
-    chmod --recursive 744 qmvk
     popd
+
+    # Use nixpkgs vulkan-headers instead of the empty git submodule
+    substituteInPlace CMakeLists.txt \
+        --replace-fail 'set(Vulkan_INCLUDE_DIRS "''${CMAKE_SOURCE_DIR}/src/qmplay2/vulkan/headers/include")' \
+                       'set(Vulkan_INCLUDE_DIRS "${vulkan-headers}/include")'
+
+    # Use yt-dlp in nixpkgs
+    substituteInPlace src/qmplay2/YouTubeDL.cpp \
+      --replace-fail 'QMPlay2Core.getSettingsDir() + getYtDlpFileName()' \
+                      '"${lib.getExe yt-dlp}"' \
+      --replace-fail 'if (!getCustomFilePath().isEmpty())' \
+                     'if (true) // nix managed' \
+      --replace-fail 'if (QMPlay2Core.getSettings().getBool("YtDl/DontAutoUpdate"))' \
+                     'if (true) // nix managed'
   '';
 
   nativeBuildInputs = [
@@ -61,60 +73,74 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     shaderc
   ]
-  ++ lib.optionals (qtVersion == "6") [ qt6.wrapQtAppsHook ]
-  ++ lib.optionals (qtVersion == "5") [ qt5.wrapQtAppsHook ];
+  ++ lib.optionals (qtVersion == "6") [
+    qt6.wrapQtAppsHook
+    qt6.qttools
+  ]
+  ++ lib.optionals (qtVersion == "5") [
+    qt5.wrapQtAppsHook
+    qt5.qttools
+  ];
 
   buildInputs = [
     alsa-lib
     ffmpeg
     fribidi
     game-music-emu
-    libxdmcp
-    libxv
     libass
     libcddb
     libcdio
-    libpulseaudio
-    libsidplayfp
-    libva
-    libxcb
-    taglib
-    vulkan-headers
-    vulkan-tools
-    deno
-    expat
     libmpg123
     libogg
     libopenmpt
+    libpulseaudio
+    libsidplayfp
     libsysprof-capture
+    libva
     libvorbis
+    libx11
+    libxcb
+    libxdmcp
+    libxv
     pipewire
+    rubberband
+    taglib
   ]
   ++ lib.optionals (qtVersion == "6") [
-    rubberband
     qt6.qt5compat
     qt6.qtbase
+    qt6.qtdeclarative
     qt6.qtsvg
-    qt6.qttools
+    vulkan-headers
   ]
   ++ lib.optionals (qtVersion == "5") [
     qt5.qtbase
-    qt5.qttools
+    qt5.qtdeclarative
+    qt5.qtsvg
   ];
 
-  cmakeFlags = lib.optionals (qtVersion == "5") [
+  cmakeFlags = [
+    (lib.cmakeBool "USE_GIT_VERSION" false)
+    (lib.cmakeBool "USE_UPDATES" false)
+  ]
+  ++ lib.optionals (qtVersion == "5") [
     (lib.cmakeBool "BUILD_WITH_QT6" false)
   ];
 
+  qtWrapperArgs = [
+    # QMPlay2 loads libX11 dynamically.
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ libx11 ])
+  ];
+
   strictDeps = true;
 
   # Because we think it is better to use only lowercase letters!
   # But sometimes we come across case-insensitive filesystems...
   postInstall = ''
     [ -e $out/bin/qmplay2 ] || ln -s $out/bin/QMPlay2 $out/bin/qmplay2
-
-    wrapQtApp $out/bin/qmplay2 \
-      --prefix PATH : ${lib.makeBinPath [ deno ]}
   '';
 
   passthru = {
