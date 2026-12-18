From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-audio-monitor: init at 0.10.1
Date: Fri, 18 Dec 2026 10:56:13 +0000
Message-ID: <604152.patch.d8f6ba591c34@nixpkgs.nixlore.dev>
In-Reply-To: <604152@nixpkgs.nixlore.dev>
References: <604152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604152/commits/d8f6ba591c34389fea2b593f6f0f13733866e100
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-qt-version-check.patch                | 15 ++++++
 .../plugins/obs-audio-monitor/package.nix     | 50 +++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-audio-monitor/fix-qt-version-check.patch
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-audio-monitor/package.nix

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-audio-monitor/fix-qt-version-check.patch b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-audio-monitor/fix-qt-version-check.patch
new file mode 100644
index 000000000000..cf668e5529dc
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-audio-monitor/fix-qt-version-check.patch
@@ -0,0 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -33,8 +33,9 @@ if(BUILD_OUT_OF_TREE)
+ endif()
+ target_link_libraries(${PROJECT_NAME} PRIVATE Qt::Core Qt::Widgets)
+ 
+-if((OS_LINUX OR OS_FREEBSD OR OS_OPENBSD) AND Qt_VERSION VERSION_LESS "6.9.0")
+-	target_link_libraries(${PROJECT_NAME} PRIVATE Qt::GuiPrivate)
++if((OS_LINUX OR OS_FREEBSD OR OS_OPENBSD) AND Qt6_VERSION VERSION_LESS "6.9.0")
++  find_package(Qt6 REQUIRED COMPONENTS GuiPrivate)
++  target_link_libraries(${PROJECT_NAME} PRIVATE Qt::GuiPrivate)
+ endif()
+ 
+ target_compile_options(
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-audio-monitor/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-audio-monitor/package.nix
new file mode 100644
index 000000000000..0a2156b742d1
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-audio-monitor/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+  libpulseaudio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-audio-monitor";
+  version = "0.10.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-audio-monitor";
+    tag = finalAttrs.version;
+    hash = "sha256-FbKhppwYomGDmp6ZNqiy+iNwSioG+ZO8g2VRxjS8AhY=";
+  };
+
+  patches = [
+    # Fix Qt version check so Qt::GuiPrivate is only linked on Qt < 6.9
+    ./fix-qt-version-check.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libpulseaudio ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to add an audio monitor filter and dock";
+    homepage = "https://github.com/exeldro/obs-audio-monitor";
+    maintainers = with lib.maintainers; [ mistyttm ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
