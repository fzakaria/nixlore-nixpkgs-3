From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openrgb-plugin-visualmap: init at 1.0
Date: Sat, 19 Dec 2026 13:09:33 +0000
Message-ID: <604648.patch.b9c9834cd393@nixpkgs.nixlore.dev>
In-Reply-To: <604648@nixpkgs.nixlore.dev>
References: <604648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604648/commits/b9c9834cd393df1ad98379b211e6ca7125864de9
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openrgb-plugin-visualmap/package.nix   | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/op/openrgb-plugin-visualmap/package.nix

diff --git a/pkgs/by-name/op/openrgb-plugin-visualmap/package.nix b/pkgs/by-name/op/openrgb-plugin-visualmap/package.nix
new file mode 100644
index 000000000000..01423c5d3157
--- /dev/null
+++ b/pkgs/by-name/op/openrgb-plugin-visualmap/package.nix
@@ -0,0 +1,38 @@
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
+  meta = {
+    homepage = "https://gitlab.com/OpenRGBDevelopers/OpenRGBVisualMapPlugin";
+    description = "OpenRGB plugin for arranging RGB devices on a visual grid map";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AhmedAmr ];
+    platforms = lib.platforms.linux;
+  };
+})
