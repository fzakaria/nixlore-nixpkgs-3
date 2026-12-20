From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openrgb-plugin-visualmap: init at 1.0
Date: Sun, 20 Dec 2026 21:14:03 +0000
Message-ID: <605216.patch.d699560dcda8@nixpkgs.nixlore.dev>
In-Reply-To: <605216@nixpkgs.nixlore.dev>
References: <605216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605216/commits/d699560dcda8e3dee2fb15c909878a5ca105b9a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed40fe2a2c7aa1d9e7ffc68ef74cd6d8e931b3ec)
---
 .../op/openrgb-plugin-visualmap/package.nix   | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/op/openrgb-plugin-visualmap/package.nix

diff --git a/pkgs/by-name/op/openrgb-plugin-visualmap/package.nix b/pkgs/by-name/op/openrgb-plugin-visualmap/package.nix
new file mode 100644
index 000000000000..0f642bb86669
--- /dev/null
+++ b/pkgs/by-name/op/openrgb-plugin-visualmap/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openrgb-plugin-visualmap";
+  version = "1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    owner = "OpenRGBDevelopers";
+    repo = "OpenRGBVisualMapPlugin";
+    tag = "release_${finalAttrs.version}";
+    hash = "sha256-3gkshCvoOfneLO8IlXRGAxie+r6BYH+Tmrz6A5vkZgo=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qt6Packages.qmake
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6Packages.qtbase
+  ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://gitlab.com/OpenRGBDevelopers/OpenRGBVisualMapPlugin";
+    description = "OpenRGB plugin for arranging RGB devices on a visual grid map";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AhmedAmr ];
+    platforms = lib.platforms.linux;
+  };
+})
