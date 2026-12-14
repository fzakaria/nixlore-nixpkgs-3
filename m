From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] optee-test: init at 4.11.0
Date: Mon, 14 Dec 2026 00:27:36 +0000
Message-ID: <602133.patch.dbcb63ce61b3@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133/commits/dbcb63ce61b3784750065bcf6ada224984fe8cff
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214002736.xbVbAyubmAvwvrmzFpxMg65Ktn6lUF7rsbq73LgfJ2Q@z>

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/op/optee-test/package.nix | 85 ++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/op/optee-test/package.nix

diff --git a/pkgs/by-name/op/optee-test/package.nix b/pkgs/by-name/op/optee-test/package.nix
new file mode 100644
index 000000000000..f8de4e1c0b56
--- /dev/null
+++ b/pkgs/by-name/op/optee-test/package.nix
@@ -0,0 +1,85 @@
+{
+  fetchFromGitHub,
+  isNixOS ? true,
+  lib,
+  nix-update-script,
+  openssl,
+  optee-client,
+  opteeQemuAarch64,
+  pkgsBuildBuild,
+  stdenv,
+  symlinkJoin,
+  taDevKit ? opteeQemuAarch64.devkit,
+}:
+
+let
+  pythonWithPackages = pkgsBuildBuild.python3.withPackages (
+    p: with p; [
+      cryptography
+      pyelftools
+    ]
+  );
+
+  opteeClientExport = symlinkJoin {
+    name = "optee-client-export";
+    paths = [
+      optee-client
+      optee-client.lib
+      optee-client.dev
+    ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "optee-test";
+  version = "4.11.0";
+
+  src = fetchFromGitHub {
+    owner = "OP-TEE";
+    repo = "optee_test";
+    tag = finalAttrs.version;
+    hash = "sha256-iAKs1jlKHWp2GJuuYtZPeJJd1coSpPfbtItWwUD5cYk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ pythonWithPackages ];
+  buildInputs = [
+    openssl
+    optee-client
+  ];
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  makeFlags = [
+    "O=$(NIX_BUILD_TOP)/optee-test-out"
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+    "OPTEE_CLIENT_EXPORT=${opteeClientExport}"
+    "TA_DEV_KIT_DIR=${taDevKit}"
+    "DESTDIR=$(out)"
+    "TA_DIR=${if isNixOS then "/run/current-system/sw/lib/optee_armtz" else "/lib/optee_armtz"}"
+    "CFG_TEE_PLUGIN_LOAD_PATH=/lib/tee-supplicant/plugins"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OP-TEE sanity test suite";
+    homepage = "https://github.com/OP-TEE/optee_test";
+    changelog = "https://github.com/OP-TEE/optee_test/releases/tag/${finalAttrs.version}";
+    license = [
+      lib.licenses.gpl2Only
+      lib.licenses.bsd2
+    ];
+    maintainers = [
+      lib.maintainers.jmbaur
+      lib.maintainers.dmfrpro
+    ];
+    platforms = [ "aarch64-linux" ];
+    mainProgram = "xtest";
+  };
+})
