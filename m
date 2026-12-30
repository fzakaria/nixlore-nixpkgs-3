From: "thegrayarea" <tga@the.smallinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprcalc: init at 0-unstable-2026-12-23
Date: Wed, 30 Dec 2026 04:24:35 +0000
Message-ID: <609272.patch.3bfa700b420e@nixpkgs.nixlore.dev>
In-Reply-To: <609272@nixpkgs.nixlore.dev>
References: <609272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609272/commits/3bfa700b420e4ac94e31340097c87e4eb156c8f5
X-GitHub-Login: tgarea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprcalc/overlays.nix | 39 +++++++++++++++++++
 pkgs/by-name/hy/hyprcalc/package.nix  | 54 +++++++++++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprcalc/overlays.nix
 create mode 100644 pkgs/by-name/hy/hyprcalc/package.nix

diff --git a/pkgs/by-name/hy/hyprcalc/overlays.nix b/pkgs/by-name/hy/hyprcalc/overlays.nix
new file mode 100644
index 000000000000..038d37496bf1
--- /dev/null
+++ b/pkgs/by-name/hy/hyprcalc/overlays.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  inputs,
+  self,
+}:
+let
+  mkDate =
+    longDate:
+    (lib.concatStringsSep "-" [
+      (builtins.substring 0 4 longDate)
+      (builtins.substring 4 2 longDate)
+      (builtins.substring 6 2 longDate)
+    ]);
+
+  version = lib.removeSuffix "\n" (builtins.readFile ../VERSION);
+in
+{
+  default = inputs.self.overlays.hyprcalc;
+
+  hyprcalc-with-deps = lib.composeManyExtensions [
+    inputs.aquamarine.overlays.default
+    inputs.hyprgraphics.overlays.default
+    inputs.hyprtoolkit.overlays.default
+    inputs.hyprutils.overlays.default
+    self.overlays.hyprcalc
+  ];
+
+  hyprcalc = final: prev: {
+    hyprcalc = prev.callPackage ./default.nix {
+      stdenv = prev.gcc16Stdenv;
+      version =
+        version
+        + "+date="
+        + (mkDate (inputs.self.lastModifiedDate or "19700101"))
+        + "_"
+        + (inputs.self.shortRev or "dirty");
+    };
+  };
+}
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
