From: "JohnMolotov" <john.molotov@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qqsp: init at 1.9
Date: Sun, 08 Dec 2024 09:06:06 +0000
Message-ID: <363124.patch.6047fbf78304@nixpkgs.nixlore.dev>
In-Reply-To: <363124@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124/commits/6047fbf78304dead2ba4d1ba267cfc9d8c4e18fe
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nobody_alias_N  <165517462+Nobody-alias-N@users.noreply.github.com>
---
 pkgs/by-name/qq/qqsp/package.nix       | 60 ++++++++++++++++++++++++++
 pkgs/by-name/qs/qsp-legacy/package.nix | 37 ++++++++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/qq/qqsp/package.nix
 create mode 100644 pkgs/by-name/qs/qsp-legacy/package.nix

diff --git a/pkgs/by-name/qq/qqsp/package.nix b/pkgs/by-name/qq/qqsp/package.nix
new file mode 100644
index 000000000000..d7e58c16a47a
--- /dev/null
+++ b/pkgs/by-name/qq/qqsp/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt6,
+  qsp-legacy,
+  oniguruma,
+}:
+
+stdenv.mkDerivation {
+  pname = "qqsp";
+  version = "1.9-unstable-2026-09-27";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # The original 1.9 release requires Qt 5 WebEngine. Use the Qt 6 port to
+  # retain WebBox support using a WebEngine still available in Nixpkgs.
+  src = fetchFromGitHub {
+    owner = "yetanotherqubick";
+    repo = "Qqsp";
+    rev = "67aa5bc27479457fde1022ffee0de4b09bbb3e6b";
+    hash = "sha256-pEt0WAll3srHyTZw/irY2FOd3GKzNeIOeTsMNZq4zJk=";
+  };
+
+  postPatch = ''
+    substituteInPlace Qqsp.desktop \
+      --replace-fail 'Exec=/usr/bin/Qqsp' 'Exec=Qqsp'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    oniguruma
+    qsp-legacy
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtwebchannel
+    qt6.qtwebengine
+  ];
+
+  doCheck = true;
+  preCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+  '';
+
+  meta = {
+    description = "Qt Quest Soft Player";
+    homepage = "https://github.com/yetanotherqubick/Qqsp";
+    license = lib.licenses.mit;
+    mainProgram = "Qqsp";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.JohnMolotov ];
+  };
+}
diff --git a/pkgs/by-name/qs/qsp-legacy/package.nix b/pkgs/by-name/qs/qsp-legacy/package.nix
new file mode 100644
index 000000000000..3752f9105661
--- /dev/null
+++ b/pkgs/by-name/qs/qsp-legacy/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  oniguruma,
+}:
+
+stdenv.mkDerivation {
+  pname = "qsp-legacy";
+  version = "5.7.0-unstable-2026-11-01";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "QSPFoundation";
+    repo = "qsp-legacy";
+    rev = "02136ee3512a2cf695a7ba044f4ba7cde8513ebe";
+    hash = "sha256-h3MQITjqMAd6qJ2snjMf8PQehU7HBRaibYnkuMBehQo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [ oniguruma ];
+  cmakeFlags = [ (lib.cmakeBool "USE_INSTALLED_ONIGURUMA" true) ];
+
+  meta = {
+    description = "Legacy Quest Soft Player game engine";
+    homepage = "https://github.com/QSPFoundation/qsp-legacy";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.JohnMolotov ];
+  };
+}
