From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] valentina: 0.7.53 -> 1.1.1
Date: Sat, 26 Dec 2026 20:31:50 +0000
Message-ID: <607759.patch.12c51d04104e@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/12c51d04104ef8c02f118dc596bb9da05a2999c6
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valentina/package.nix | 104 +++++++++++++++++++-------
 1 file changed, 75 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/va/valentina/package.nix b/pkgs/by-name/va/valentina/package.nix
index ffb78b73ea28..4d9c63aeaab6 100644
--- a/pkgs/by-name/va/valentina/package.nix
+++ b/pkgs/by-name/va/valentina/package.nix
@@ -1,61 +1,107 @@
 {
   lib,
   stdenv,
+  libGL,
+  xercesc,
+  immer,
   fetchFromGitLab,
-  installShellFiles,
-  libsForQt5,
-  autoPatchelfHook,
+  qbs,
+  qt6,
 }:
 
-stdenv.mkDerivation rec {
+let
+  qtEnv = qt6.env "valentina-qt-env" (
+    with qt6;
+    [
+      qtsvg
+      qttools
+    ]
+  );
+in
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "valentina";
-  version = "0.7.53";
+  version = "1.1.1";
 
   src = fetchFromGitLab {
     owner = "smart-pattern";
     repo = "valentina";
-    rev = "v${version}";
-    hash = "sha256-vIlqrK7wyFaXKfvcJ3FtkAwUt6Xb/47qxcDGy1Ty2uk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nJCZGNW0jcw1SBwKhIZB5/OgngpbvdqgepOEmGT0cwk=";
   };
 
   postPatch = ''
-    substituteInPlace src/app/translations.pri \
-      --replace '$$[QT_INSTALL_BINS]/$$LRELEASE' '${lib.getDev libsForQt5.qttools}/bin/lrelease'
+    mkdir -p qbs/modules/xerces-c
+    cat > qbs/modules/xerces-c/xerces-c.qbs << EOF
+    Module {
+        Depends { name: "cpp" }
+        cpp.includePaths: ["${xercesc}/include"]
+        cpp.libraryPaths: ["${xercesc}/lib"]
+        cpp.dynamicLibraries: ["xerces-c"]
+    }
+    EOF
+
+    substituteInPlace qbs/modules/immersystem/immersystem.qbs \
+      --replace-fail \
+        'var candidates = ["/usr/include", "/usr/local/include", "/opt/homebrew/include"];' \
+        'var candidates = ["${immer}/include", "/usr/include", "/usr/local/include", "/opt/homebrew/include"];'
   '';
 
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [
-    libsForQt5.qmake
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
-    installShellFiles
-    autoPatchelfHook
+    qbs
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    libsForQt5.qtsvg
-    libsForQt5.qtxmlpatterns
+    qtEnv
+    qt6.qtbase
+    libGL
+    xercesc
+    immer
   ];
 
-  qmakeFlags = [
-    "-r"
-    "PREFIX=${placeholder "out"}"
-    "CONFIG+=noTests"
-    "CONFIG+=noRunPath"
-    "CONFIG+=no_ccache"
-    "CONFIG+=noDebugSymbols"
-  ];
+  strictDeps = true;
+
+  configurePhase = ''
+    runHook preConfigure
+
+    qbs setup-qt --settings-dir . ${qtEnv}/bin/qmake qtenv
+    qbs config --settings-dir . defaultProfile qtenv
+    qbs resolve --file valentina.qbs --settings-dir . config:release qbs.installPrefix:/ \
+      modules.buildconfig.enableUnitTests:false modules.buildconfig.enableCcache:false \
+      modules.buildconfig.enableRPath:false modules.buildconfig.treatWarningsAsErrors:false
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    qbs build --file valentina.qbs --settings-dir . config:release -j $NIX_BUILD_CORES
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    qbs install --file valentina.qbs --settings-dir . --install-root $out config:release
+
+    runHook postInstall
+  '';
 
-  postInstall = ''
-    installManPage dist/debian/*.1
-    install -Dm644 dist/debian/valentina.sharedmimeinfo $out/share/mime/packages/valentina.xml
+  preFixup = ''
+    patchelf --add-rpath $out/lib/valentina $out/bin/valentina
   '';
 
   meta = {
     description = "Open source sewing pattern drafting software";
     homepage = "https://smart-pattern.com.ua/";
-    changelog = "https://gitlab.com/smart-pattern/valentina/-/blob/v${version}/ChangeLog.txt";
+    changelog = "https://gitlab.com/smart-pattern/valentina/-/blob/v${finalAttrs.version}/ChangeLog.txt";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
   };
-}
+})
