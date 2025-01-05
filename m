From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] frigg: init at 0-unstable-2026-09-20
Date: Sun, 05 Jan 2025 09:47:44 +0000
Message-ID: <371092.patch.34afd231f99a@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092/commits/34afd231f99ac88dd4819b0db52c626af1089e9a
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigg/package.nix | 80 +++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/fr/frigg/package.nix

diff --git a/pkgs/by-name/fr/frigg/package.nix b/pkgs/by-name/fr/frigg/package.nix
new file mode 100644
index 000000000000..93b7d33d8958
--- /dev/null
+++ b/pkgs/by-name/fr/frigg/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  stdenvNoCC,
+  buildPackages,
+  gbenchmark,
+  gtest,
+  meson,
+  mimalloc,
+  ninja,
+  pkg-config,
+}:
+let
+  attrs = {
+    pname = "frigg";
+    version = "0-unstable-2026-09-20";
+
+    src = fetchFromGitHub {
+      owner = "managarm";
+      repo = "frigg";
+      rev = "9bd9c7ba5d2d654fcabf4857373ff7538e304c86";
+      sha256 = "sha256-zZQhNHZ1X9Ty7cJwmLV2PSUImRoLyDOPjxMY93lc2Lo=";
+    };
+
+    nativeBuildInputs = [
+      meson
+      ninja
+      pkg-config
+    ];
+
+    checkInputs = [
+      gbenchmark
+      gtest
+      mimalloc
+    ];
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    # The test suite builds variadic test code with clang 21, where
+    # -fstack-clash-protection omits varargs XMM register saves
+    # (https://github.com/llvm/llvm-project/issues/178268), making
+    # va_arg(..., double) return garbage in the printf tests.
+    hardeningDisable = [ "stackclashprotection" ];
+
+    meta = {
+      description = "Lightweight C++ utilities and algorithms for system programming";
+      homepage = "https://github.com/managarm/frigg";
+      platforms = lib.platforms.all;
+      license = with lib.licenses; [ mit ];
+      maintainers = with lib.maintainers; [ lzcunt ];
+    };
+  };
+
+  withTests = stdenv.mkDerivation (
+    attrs
+    // {
+      depsBuildBuild = [
+        stdenv.cc
+      ];
+
+      doCheck = true;
+
+      mesonFlags = [
+        "-Dbuild_tests=enabled"
+      ];
+    }
+  );
+in
+stdenvNoCC.mkDerivation (
+  attrs
+  // {
+    passthru.tests.self = withTests;
+
+    mesonFlags = [
+      "-Dbuild_tests=disabled"
+    ];
+  }
+)
