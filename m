From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.lxqt-clip: init at 2.5.0
Date: Wed, 09 Dec 2026 18:05:20 +0000
Message-ID: <599953.patch.fa72b3f20552@nixpkgs.nixlore.dev>
In-Reply-To: <599953@nixpkgs.nixlore.dev>
References: <599953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599953/commits/fa72b3f20552cae21d7cc95bd985aa9de9a489b9
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/default.nix           |  2 +
 pkgs/desktops/lxqt/lxqt-clip/default.nix | 55 ++++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/desktops/lxqt/lxqt-clip/default.nix

diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index f55995fe7307..a89098d7bb4a 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -54,6 +54,7 @@ let
       qps = callPackage ./qps { };
       screengrab = callPackage ./screengrab { };
       qlipper = callPackage ./qlipper { };
+      lxqt-clip = callPackage ./lxqt-clip { };
       lxqt-archiver = callPackage ./lxqt-archiver { };
       xdg-desktop-portal-lxqt = callPackage ./xdg-desktop-portal-lxqt { };
 
@@ -107,6 +108,7 @@ let
         qterminal
         obconf-qt
         lximage-qt
+        lxqt-clip
         lxqt-archiver
 
         ### QtDesktop project
diff --git a/pkgs/desktops/lxqt/lxqt-clip/default.nix b/pkgs/desktops/lxqt/lxqt-clip/default.nix
new file mode 100644
index 000000000000..c92fa9824a24
--- /dev/null
+++ b/pkgs/desktops/lxqt/lxqt-clip/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kwindowsystem,
+  kguiaddons,
+  liblxqt,
+  libqtxdg,
+  lxqt-build-tools,
+  qtsvg,
+  qttools,
+  qtwayland,
+  wrapQtAppsHook,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lxqt-clip";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "lxqt";
+    repo = "lxqt-clip";
+    tag = finalAttrs.version;
+    hash = "sha256-g+gv4OJhqyUvPcpD7tXR6DovwROCUPB7k7M6HAaRI80=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    lxqt-build-tools
+    qttools
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kwindowsystem
+    kguiaddons
+    liblxqt
+    libqtxdg
+    qtsvg
+    qtwayland
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/lxqt/lxqt-clip";
+    description = "LXQt clipboard history applet";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "lxqt-clip";
+    teams = [ lib.teams.lxqt ];
+  };
+})
