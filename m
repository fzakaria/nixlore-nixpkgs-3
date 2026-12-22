From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] fenics-ffcx: init at 0.12.0
Date: Tue, 22 Dec 2026 14:24:17 +0000
Message-ID: <605994.patch.ad4722fb996b@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/ad4722fb996b80aa07eba594a53b3bd3daf57d4d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the standalone UFCx interface header from FFCx.
---
 pkgs/by-name/fe/fenics-ffcx/package.nix | 56 +++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/fe/fenics-ffcx/package.nix

diff --git a/pkgs/by-name/fe/fenics-ffcx/package.nix b/pkgs/by-name/fe/fenics-ffcx/package.nix
new file mode 100644
index 000000000000..edc71be23c0a
--- /dev/null
+++ b/pkgs/by-name/fe/fenics-ffcx/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fenics-ffcx";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "fenics";
+    repo = "ffcx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XbDuhOvYySShHUcORQH9RorJ77ZuMZDaMdr4hPrJciI=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeDir = "../cmake";
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+  ];
+
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    homepage = "https://fenicsproject.org";
+    downloadPage = "https://github.com/fenics/ffcx";
+    description = "UFCx interface header for finite element kernels";
+    changelog = "https://github.com/fenics/ffcx/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      unlicense
+      lgpl3Plus
+    ];
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "ufcx" ];
+    cmakeConfigModules = [ "ufcx" ];
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
