From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igname: init at 0.1.1
Date: Thu, 24 Dec 2026 15:04:41 +0000
Message-ID: <606948.patch.89c19f9ea6cb@nixpkgs.nixlore.dev>
In-Reply-To: <606948@nixpkgs.nixlore.dev>
References: <606948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606948/commits/89c19f9ea6cbb79fab91c9c5d7de42f6a32abed5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54816c98f08e9cf8c29ed1888daf85981bcab606)
---
 pkgs/by-name/ig/igname/package.nix | 74 ++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ig/igname/package.nix

diff --git a/pkgs/by-name/ig/igname/package.nix b/pkgs/by-name/ig/igname/package.nix
new file mode 100644
index 000000000000..e7c0f8a0f0ac
--- /dev/null
+++ b/pkgs/by-name/ig/igname/package.nix
@@ -0,0 +1,74 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+  testers,
+  fast-float,
+  python3,
+  simdutf,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "igname";
+  version = "0.1.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nodejs";
+    repo = "igname";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZIggZZY5cZ3Z4oSMyyTRBMkrLOjkI3d6l6v0qDZGHQk=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    fast-float
+    simdutf
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ]
+  ++ lib.optional finalAttrs.finalPackage.doCheck (
+    lib.cmakeFeature "IGNAME_YAML_TEST_SUITE_DIR" "${fetchFromGitHub {
+      owner = "yaml";
+      repo = "yaml-test-suite";
+      tag = "data-2022-01-17";
+      hash = "sha256-zXJy/dvbxkR47gWcfD4iN8mdr2gGR/L37KbcdYy3rAM=";
+    }}"
+  );
+
+  doCheck = true;
+  nativeCheckInputs = [ python3 ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/nodejs/igname";
+    changelog = "https://github.com/nodejs/igname/releases/tag/v${finalAttrs.version}";
+    description = "A fast native, event-stream yaml parser";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aduh95 ];
+    pkgConfigModules = [ "igname" ];
+    platforms = lib.platforms.unix;
+  };
+})
