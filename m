From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdformat: init at 16.1.0
Date: Sun, 10 Aug 2025 13:34:58 +0000
Message-ID: <432526.patch.c7e26a3f833e@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526/commits/c7e26a3f833e7976c0fdfa9dbb6d351f48c9d88a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdformat/package.nix | 126 +++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdformat/package.nix

diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
new file mode 100644
index 000000000000..e2b7a043b43b
--- /dev/null
+++ b/pkgs/by-name/sd/sdformat/package.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  fetchFromGitHub,
+
+  #buildInputs
+  boost,
+  cli11,
+  cmake,
+  doxygen,
+  gz-cmake,
+  gz-math,
+  gz-utils,
+  libuuid,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+  tinyxml-2,
+  urdfdom,
+
+  # test input
+  ctestCheckHook,
+  gtest,
+  gz-tools,
+  python3Minimal,
+  testers,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdformat";
+  version = "16.1.0";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "sdformat";
+    tag = "sdformat${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    hash = "sha256-iZ1it91NCJ8xUohp4WyoDfSEYGfp4MWT2DrtYCwjgjs=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  separateDebugInfo = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" true)
+    (lib.cmakeBool "USE_INTERNAL_URDF" true)
+  ];
+
+  buildInputs = [
+    boost
+    cli11
+    doxygen
+    gz-cmake
+    gz-utils
+    gz-math
+    libuuid
+    tinyxml-2
+    urdfdom
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gz-cmake
+    pkg-config
+    python3Minimal
+  ];
+
+  postInstall = ''
+    # CMake embeds "../../../''${CMAKE_INSTALL_LIBEXECDIR}/..." into the installed
+    # ruby cmd script; with Nix's absolute CMAKE_INSTALL_LIBEXECDIR this
+    # resolves to a doubled store path at runtime.
+    for cmd in "$out"/lib/ruby/gz/cmd*.rb; do
+      substituteInPlace "$cmd" --replace-fail "../../../$out/" "$out/"
+    done
+  '';
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  versionCheckProgram = "${placeholder "out"}/libexec/gz/sdformat/gz-sdformat-sdf";
+
+  checkInputs = [ gtest ];
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    python3Minimal
+    versionCheckHook
+  ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = "sdformat";
+    };
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "${finalAttrs.finalPackage}/libexec/gz/sdformat/gz-sdformat-sdf --version";
+      };
+
+      gz-plugin = testers.runCommand {
+        name = "sdformat-gz-plugin";
+        nativeBuildInputs = [
+          gz-tools
+          finalAttrs.finalPackage
+        ];
+        script = ''
+          gz sdf --version
+          gz help | grep -F "sdf"
+          touch $out
+        '';
+      };
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/gazebosim/sdformat/blob/${finalAttrs.src.tag}/Changelog.md";
+    description = "Simulation Description Format (SDF) parser and description files";
+    homepage = "http://sdformat.org/";
+    downloadPage = "https://github.com/gazebosim/sdformat";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+    platforms = lib.platforms.all;
+  };
+})
