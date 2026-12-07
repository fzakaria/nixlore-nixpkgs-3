From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultrastar-manager: 2019-04-23 -> 2.4.0; add ulysseszhan to maintainers
Date: Mon, 07 Dec 2026 12:42:12 +0000
Message-ID: <598748.patch.2f896def95e4@nixpkgs.nixlore.dev>
In-Reply-To: <598748@nixpkgs.nixlore.dev>
References: <598748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598748/commits/2f896def95e42e6584f920815e00c8c46455d5e7
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex / gpt-6.1-sol
Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../ul/ultrastar-manager/fix-build.patch      |  64 ++++++
 pkgs/by-name/ul/ultrastar-manager/package.nix | 189 +++++++-----------
 .../ul/ultrastar-manager/writable-logs.patch  |  22 ++
 3 files changed, 155 insertions(+), 120 deletions(-)
 create mode 100644 pkgs/by-name/ul/ultrastar-manager/fix-build.patch
 create mode 100644 pkgs/by-name/ul/ultrastar-manager/writable-logs.patch

diff --git a/pkgs/by-name/ul/ultrastar-manager/fix-build.patch b/pkgs/by-name/ul/ultrastar-manager/fix-build.patch
new file mode 100644
index 000000000000..062b1ba0236c
--- /dev/null
+++ b/pkgs/by-name/ul/ultrastar-manager/fix-build.patch
@@ -0,0 +1,64 @@
+Use packaged dependencies and explicit version metadata, and disable Darwin
+deployment steps handled by Nix.
+
+--- a/src/UltraStar-Manager.pro
++++ b/src/UltraStar-Manager.pro
+@@ -243,8 +243,8 @@
+ 	remoteimages \
+ 	webinfo
+ 
+-DEFINES += REVISION=$$system(git describe --always --tags --match "[0-9].[0-9].[0-9]") \
+-	VERSION=$$system(git describe --tags --abbrev=0 --match "[0-9].[0-9].[0-9]")
++DEFINES += REVISION=@version@ \
++	VERSION=@version@
+ 
+ win32 {
+ 	INCLUDEPATH += ../include/cld2/public \
+@@ -267,12 +267,10 @@
+ }
+ 
+ macx {
+-	INCLUDEPATH += ../include/cld2/public
++	INCLUDEPATH += @cld2@/include/cld2/public
+ 	
+-	LIBS += -L"../lib/MacOS" \
+-		-lcld2
+-
+-	PKG_CONFIG = $$system(brew --prefix)/bin/pkg-config
++	LIBS += -lcld2
++
+ 	CONFIG += link_pkgconfig
+ 	PKGCONFIG += taglib
+ 	PKGCONFIG += libmediainfo
+@@ -288,10 +286,9 @@
+ }
+ 
+ unix:!macx {
+-	INCLUDEPATH += /usr/include/cld2/public
+-
+-	LIBS += -L"/usr/lib/x86_64-linux-gnu" \
+-		-lcld2
++	INCLUDEPATH += @cld2@/include/cld2/public
++
++	LIBS += -lcld2
+ 
+ 	CONFIG += link_pkgconfig
+ 	PKGCONFIG += taglib
+@@ -342,3 +339,6 @@
+ 	# Create a fancy Mac disk image
+ 	QMAKE_POST_LINK += create-dmg --volname UltraStar-Manager --volicon resources/UltraStar-Manager.icns --app-drop-link 350 170 --background ../setup/macx/img/UltraStar-Manager_bg.png --hide-extension UltraStar-Manager.app --window-size 500 300 --text-size 14 --icon-size 64 --icon UltraStar-Manager.app 150 170 --no-internet-enable --skip-jenkins "../bin/release/UltraStar-Manager.dmg" ../bin/release/UltraStar-Manager.app/
+ }
++
++macx: QMAKE_POST_LINK =
++macx: QMAKE_BUNDLE_DATA -= plugins
+--- a/src/plugins/audiotag/audiotag.pro
++++ b/src/plugins/audiotag/audiotag.pro
+@@ -47,7 +47,7 @@
+ 	../.. \
+ 	../../song \
+ 	../shared \
+-	../../../include/taglib
++	@taglib@/include/taglib
+ TEMPLATE = lib
+ CONFIG += plugin
+ UI_DIR = ../ui
diff --git a/pkgs/by-name/ul/ultrastar-manager/package.nix b/pkgs/by-name/ul/ultrastar-manager/package.nix
index 43406536ec63..4bf2b72adfbb 100644
--- a/pkgs/by-name/ul/ultrastar-manager/package.nix
+++ b/pkgs/by-name/ul/ultrastar-manager/package.nix
@@ -2,152 +2,101 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  replaceVars,
+  nix-update-script,
   pkg-config,
-  qt5,
-  symlinkJoin,
-  diffPlugins,
+  qt6,
+  cld2,
   taglib,
   libmediainfo,
   libzen,
-  libbass,
+  libebur128,
 }:
 
-let
-  version = "2019-04-23";
-  rev = "ef4524e2239ddbb60f26e05bfba1f4f28cb7b54f";
-  sha256 = "0dl2qp686vbs160b3i9qypb7sv37phy2wn21kgzljbk3wnci3yv4";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ultrastar-manager";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "UltraStar-Deluxe";
+    repo = "UltraStar-Manager";
+    tag = finalAttrs.version;
+    hash = "sha256-cxQhTXNrMtrrIQ5rX4vzxxgS52X+QRsYAZlcT1ijz7Y=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+
   buildInputs = [
-    qt5.qtbase
-    qt5.qtmultimedia
+    cld2
     taglib
     libmediainfo
     libzen
-    libbass
+    libebur128
+    qt6.qtbase
+    qt6.qtmultimedia
   ];
 
-  plugins = [
-    "albumartex"
-    "amazon"
-    "audiotag"
-    "cleanup"
-    "freecovers"
-    "lyric"
-    "preparatory"
-    "rename"
+  patches = [
+    (replaceVars ./fix-build.patch {
+      cld2 = lib.getDev cld2;
+      taglib = lib.getDev taglib;
+      inherit (finalAttrs) version;
+    })
+    ./writable-logs.patch
   ];
 
-  patchedSrc =
-    let
-      src = fetchFromGitHub {
-        owner = "UltraStar-Deluxe";
-        repo = "UltraStar-Manager";
-        inherit rev sha256;
-      };
-    in
-    stdenv.mkDerivation {
-      name = "${src.name}-patched";
-      inherit src;
-
-      nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-
-      dontInstall = true;
-
-      patchPhase = ''
-        # we don’t want prebuild binaries checked into version control!
-        rm -rf lib include
-
-        # fix up main project file
-        sed -e 's|-L.*unix.*lbass.*$|-lbass|' \
-            -e "/QMAKE_POST_LINK/d" \
-            -e "s|../include/bass|${lib.getLib libbass}/include|g" \
-            -e "s|../include/taglib|${lib.getLib taglib}/include|g" \
-            -e "s|../include/mediainfo|${lib.getLib libmediainfo}/include|g" \
-            -i src/UltraStar-Manager.pro
-
-        # if more plugins start depending on ../../../include,
-        # it should be abstracted out for all .pro files
-        sed -e "s|../../../include/taglib|${lib.getLib taglib}/include/taglib|g" \
-            -i src/plugins/audiotag/audiotag.pro
-
-        mkdir $out
-        mv * $out
-      '';
-    };
-
-  patchApplicationPath = file: path: ''
-    sed -e "s|QCore.*applicationDirPath()|QString(\"${path}\")|" -i "${file}"
-  '';
-
-  buildPlugin =
-    name:
-    stdenv.mkDerivation {
-      name = "ultrastar-manager-${name}-plugin-${version}";
-      src = patchedSrc;
-
-      nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-
-      buildInputs = [ qt5.qmake ] ++ buildInputs;
-
-      postPatch = ''
-        sed -e "s|DESTDIR = .*$|DESTDIR = $out|" \
-            -i src/plugins/${name}/${name}.pro
-
-        # plugins use the application’s binary folder (wtf)
-        for f in $(grep -lr "QCoreApplication::applicationDirPath" src/plugins); do
-          ${patchApplicationPath "$f" "\$out"}
-        done
-
-      '';
-      preConfigure = ''
-        cd src/plugins/${name}
-      '';
-    };
-
-  builtPlugins = symlinkJoin {
-    name = "ultrastar-manager-plugins-${version}";
-    paths = map buildPlugin plugins;
-  };
-
-in
-stdenv.mkDerivation {
-  pname = "ultrastar-manager";
-  inherit version;
-  src = patchedSrc;
-
   postPatch = ''
-    sed -e "s|DESTDIR =.*$|DESTDIR = $out/bin|" \
-        -i src/UltraStar-Manager.pro
-    # patch plugin manager to point to the collected plugin folder
-    ${patchApplicationPath "src/plugins/QUPluginManager.cpp" builtPlugins}
+    # Use packaged dependencies instead of the bundled headers and binaries.
+    rm -rf lib include
+
+    # Plugins and report styles live outside the executable's directory.
+    sed -i "s|QCoreApplication::applicationDirPath()|QString(\"$out/lib/ultrastar-manager\")|g" \
+      src/plugins/*.cpp src/plugins/*/*.cpp src/report/QUReportDialog.cpp
   '';
 
-  buildPhase = ''
-    find -path './src/plugins/*' -prune -type d -print0 \
-      | xargs -0 -i'{}' basename '{}' \
-      | sed -e '/shared/d' \
-      > found_plugins
-    ${diffPlugins plugins "found_plugins"}
+  qmakeFlags = [ "CONFIG+=release" ];
 
-    cd src && qmake && make
+  preConfigure = ''
+    # With strictDeps, qmake does not discover target Qt modules automatically.
+    export QMAKEPATH="$QMAKEPATH:${lib.getDev qt6.qtmultimedia}"
   '';
 
-  # is not installPhase so that qt post hooks can run
-  preInstall = ''
-    make install
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin" "$out/lib/ultrastar-manager"
+    cp -r bin/release/plugins src/styles "$out/lib/ultrastar-manager/"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications"
+    cp -r bin/release/UltraStar-Manager.app "$out/Applications/"
+    ln -s "$out/Applications/UltraStar-Manager.app/Contents/MacOS/UltraStar-Manager" "$out/bin/UltraStar-Manager"
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    install -m755 bin/release/UltraStar-Manager "$out/bin/"
+    install -Dm644 setup/unix/UltraStar-Manager.desktop "$out/share/applications/UltraStar-Manager.desktop"
+    install -Dm644 setup/unix/UltraStar-Manager.png "$out/share/icons/hicolor/128x128/apps/UltraStar-Manager.png"
+  ''
+  + ''
+    runHook postInstall
   '';
 
-  nativeBuildInputs = [
-    pkg-config
-    qt5.wrapQtAppsHook
-  ];
-
-  inherit buildInputs;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Ultrastar karaoke song manager";
     mainProgram = "UltraStar-Manager";
     homepage = "https://github.com/UltraStar-Deluxe/UltraStar-Manager";
+    changelog = "https://github.com/UltraStar-Deluxe/UltraStar-Manager/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/ul/ultrastar-manager/writable-logs.patch b/pkgs/by-name/ul/ultrastar-manager/writable-logs.patch
new file mode 100644
index 000000000000..48d5fcd13ed1
--- /dev/null
+++ b/pkgs/by-name/ul/ultrastar-manager/writable-logs.patch
@@ -0,0 +1,22 @@
+Write logs to writable application state instead of the executable directory.
+
+--- a/src/QUMainWindow.cpp
++++ b/src/QUMainWindow.cpp
+@@ -16,6 +16,7 @@
+ #include <QHeaderView>
+ #include <QDateTime>
+ #include <QSettings>
++#include <QStandardPaths>
+ #include <QMessageBox>
+ #include <QKeySequence>
+ 
+@@ -953,7 +954,8 @@
+ 	if(log->count() == 0)
+ 		return;
+ 
+-	QDir logDir = QDir(QCoreApplication::applicationDirPath()); logDir.mkdir("logs"); logDir.cd("logs");
++	QDir logDir(QStandardPaths::writableLocation(QStandardPaths::StateLocation) + "/logs");
++	QDir().mkpath(logDir.absolutePath());
+ 	QString filePath = QFileInfo(logDir, QString("%1.txt").arg(QDateTime::currentDateTime().toString("yyyy-MM-dd_hhmmss"))).filePath();
+ 	QFile file(filePath);
+ 
