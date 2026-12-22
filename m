From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] ufcx: init at 0.12.0
Date: Tue, 22 Dec 2026 14:24:17 +0000
Message-ID: <605994.patch.34cfafdd0c6f@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/34cfafdd0c6f4577aa71f1a8afb9bc2c545760aa
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142417.dWEQKIJEczmHvMtkFr_6Q2cGDjFIu_0dcU5w2fjKVvA@z>

Package the standalone UFCx interface header from FFCx.

Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 pkgs/by-name/uf/ufcx/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/uf/ufcx/package.nix

diff --git a/pkgs/by-name/uf/ufcx/package.nix b/pkgs/by-name/uf/ufcx/package.nix
new file mode 100644
index 000000000000..325389300fb4
--- /dev/null
+++ b/pkgs/by-name/uf/ufcx/package.nix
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
+  pname = "ufcx";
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
