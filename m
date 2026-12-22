From: "fdeitylink" <11952260+fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.svg-source: init at 1.1.0
Date: Tue, 22 Dec 2026 18:52:44 +0000
Message-ID: <606061.patch.207570db796f@nixpkgs.nixlore.dev>
In-Reply-To: <606061@nixpkgs.nixlore.dev>
References: <606061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606061/commits/207570db796fb24e6bc0205b88ac24d186b0b9de
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/svg-source/package.nix            | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/svg-source/package.nix

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/svg-source/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/svg-source/package.nix
new file mode 100644
index 000000000000..61c7164e6780
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/svg-source/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "svg-source";
+  version = "1.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FiniteSingularity";
+    repo = "svg-source";
+    tag = finalAttrs.version;
+    hash = "sha256-2cUcMdQ3fkgyOQEbpImoteGOH30anCzJfrwRivZZjVw=";
+  };
+
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+    qt6.qtsvg
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_FRONTEND_API" true)
+    (lib.cmakeBool "ENABLE_QT" true)
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=nonnull";
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An SVG source plugin for OBS";
+    homepage = "https://github.com/FiniteSingularity/svg-source";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fdeitylink ];
+    inherit (obs-studio.meta) platforms;
+  };
+})
