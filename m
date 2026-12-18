From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-source-copy: init at 0.4.0
Date: Fri, 18 Dec 2026 10:54:40 +0000
Message-ID: <604150.patch.256f175cb60b@nixpkgs.nixlore.dev>
In-Reply-To: <604150@nixpkgs.nixlore.dev>
References: <604150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604150/commits/256f175cb60b0ac465c2ecba0d741b58e2779840
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-source-copy/package.nix       | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-copy/package.nix

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-copy/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-copy/package.nix
new file mode 100644
index 000000000000..8b6605e4288a
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-copy/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-source-copy";
+  version = "0.4.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-source-copy";
+    tag = finalAttrs.version;
+    hash = "sha256-3yCOQOMG41qH8W86xcnztEir4lx0MC2XYXOQ2EXcBHU=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to copy and paste scenes, sources and filters";
+    homepage = "https://github.com/exeldro/obs-source-copy";
+    maintainers = with lib.maintainers; [ mistyttm ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
