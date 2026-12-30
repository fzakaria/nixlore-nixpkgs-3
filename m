From: "thegrayarea" <tga@the.smallinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprcalc: init at 0-unstable-2026-12-23
Date: Wed, 30 Dec 2026 04:24:35 +0000
Message-ID: <609272.patch.453513e7e1f6@nixpkgs.nixlore.dev>
In-Reply-To: <609272@nixpkgs.nixlore.dev>
References: <609272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609272/commits/453513e7e1f6f7698e3e6007c5317703d9206a8b
X-GitHub-Login: tgarea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprcalc/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprcalc/package.nix

diff --git a/pkgs/by-name/hy/hyprcalc/package.nix b/pkgs/by-name/hy/hyprcalc/package.nix
new file mode 100644
index 000000000000..ce29fa4c2f0c
--- /dev/null
+++ b/pkgs/by-name/hy/hyprcalc/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  pkg-config,
+  gtest,
+  hyprtoolkit,
+  hyprutils,
+  libqalculate,
+  libdrm,
+  libxkbcommon,
+  pixman,
+  version ? "git",
+}:
+stdenv.mkDerivation {
+  pname = "hyprcalc";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprcalc";
+    rev = "63f961e197c12582c0e806772cde1f0626d9f053";
+    hash = "sha256-bWi5uosdLKNr6PNNFQj6M/2muvvxigfDRhah3ZWbkWM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtest
+    hyprtoolkit
+    hyprutils
+    libqalculate
+    libdrm
+    libxkbcommon
+    pixman
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://github.com/hyprwm/hyprcalc";
+    description = "A calculator for Wayland compositors";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    mainProgram = "hyprcalc";
+    maintainers = with lib.maintainers; [
+      thegrayarea
+    ];
+  };
+}
