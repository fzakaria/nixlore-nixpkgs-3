From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuvio-desktop: init at 0.1.45-beta
Date: Thu, 24 Dec 2026 22:58:36 +0000
Message-ID: <607077.patch.b324cb3e95bd@nixpkgs.nixlore.dev>
In-Reply-To: <607077@nixpkgs.nixlore.dev>
References: <607077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607077/commits/b324cb3e95bdabf1c9114a6d46302ee5cef5e87c
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuvio-desktop/darwin.nix  | 44 ++++++++++++++++
 pkgs/by-name/nu/nuvio-desktop/linux.nix   | 38 ++++++++++++++
 pkgs/by-name/nu/nuvio-desktop/package.nix | 64 +++++++++++++++++++++++
 3 files changed, 146 insertions(+)
 create mode 100644 pkgs/by-name/nu/nuvio-desktop/darwin.nix
 create mode 100644 pkgs/by-name/nu/nuvio-desktop/linux.nix
 create mode 100644 pkgs/by-name/nu/nuvio-desktop/package.nix

diff --git a/pkgs/by-name/nu/nuvio-desktop/darwin.nix b/pkgs/by-name/nu/nuvio-desktop/darwin.nix
new file mode 100644
index 000000000000..13a739e8bc6f
--- /dev/null
+++ b/pkgs/by-name/nu/nuvio-desktop/darwin.nix
@@ -0,0 +1,44 @@
+{
+  pname,
+  version,
+  src,
+  passthru,
+  meta,
+
+  _7zz,
+  makeWrapper,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    passthru
+    meta
+    ;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    _7zz
+    makeWrapper
+  ];
+
+  sourceRoot = "Nuvio";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"/Applications
+    cp -R Nuvio.app "$out"/Applications/
+
+    makeWrapper "$out"/Applications/Nuvio.app/Contents/MacOS/Nuvio "$out"/bin/nuvio
+
+    runHook postInstall
+  '';
+
+  dontFixup = true;
+}
diff --git a/pkgs/by-name/nu/nuvio-desktop/linux.nix b/pkgs/by-name/nu/nuvio-desktop/linux.nix
new file mode 100644
index 000000000000..b594590affe2
--- /dev/null
+++ b/pkgs/by-name/nu/nuvio-desktop/linux.nix
@@ -0,0 +1,38 @@
+{
+  pname,
+  version,
+  src,
+  passthru,
+  meta,
+
+  appimageTools,
+}:
+
+let
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit
+    pname
+    version
+    src
+    passthru
+    meta
+    ;
+  executableName = "nuvio";
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      glib-networking
+      mpv-unwrapped
+      webkitgtk_4_1
+    ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/Nuvio.desktop -t "$out"/share/applications
+    install -Dm444 ${appimageContents}/Nuvio.png -t "$out"/share/icons/hicolor/256x256/apps
+
+    substituteInPlace "$out"/share/applications/Nuvio.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=nuvio'
+  '';
+}
diff --git a/pkgs/by-name/nu/nuvio-desktop/package.nix b/pkgs/by-name/nu/nuvio-desktop/package.nix
new file mode 100644
index 000000000000..486d4ad76b70
--- /dev/null
+++ b/pkgs/by-name/nu/nuvio-desktop/package.nix
@@ -0,0 +1,64 @@
+{
+  callPackage,
+  fetchurl,
+  lib,
+  nix-update-script,
+  stdenvNoCC,
+}:
+
+let
+  inherit (stdenvNoCC.hostPlatform) isDarwin system;
+
+  pname = "nuvio-desktop";
+  version = "0.1.45-beta";
+
+  passthru = {
+    sources = {
+      x86_64-linux = fetchurl {
+        url = "https://github.com/NuvioMedia/NuvioDesktop/releases/download/${version}/Nuvio-Linux-x86_64-${version}.AppImage";
+        hash = "sha256-/O3Whkr2+6ZDdxrLjMFYf5A5+L94C1TNnGJpFI1LEmA=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "https://github.com/NuvioMedia/NuvioDesktop/releases/download/${version}/Nuvio-macOS-arm64-${version}.dmg";
+        hash = "sha256-Y0gnbiw+gsPIk0afiqdTQsvQhF4mgp8iaUmWAD3DAiY=";
+      };
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases" # remove after `-beta` version suffix is gone
+        "--override-filename"
+        "pkgs/by-name/nu/nuvio-desktop/package.nix"
+      ]
+      ++ lib.concatMap (platform: [
+        "--subpackage"
+        "sources.${platform}"
+      ]) meta.platforms;
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/NuvioMedia/NuvioDesktop/releases/tag/${version}";
+    description = "Modern media organizer for movies and TV shows";
+    homepage = "https://github.com/NuvioMedia/NuvioDesktop";
+    license = lib.licenses.gpl3Plus;
+    mainDarwinApp = "Nuvio.app";
+    mainProgram = "nuvio";
+    maintainers = with lib.maintainers; [ getpsyched ];
+    platforms = lib.attrNames passthru.sources;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode
+      binaryBytecode
+    ];
+  };
+in
+callPackage (if isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit
+    pname
+    version
+    passthru
+    meta
+    ;
+
+  src = passthru.sources.${system} or (throw "Unsupported system: ${system}");
+}
