From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-image-reaction: init at 1.4.1
Date: Sat, 26 Dec 2026 04:12:57 +0000
Message-ID: <607504.patch.6b19ece72dec@nixpkgs.nixlore.dev>
In-Reply-To: <607504@nixpkgs.nixlore.dev>
References: <607504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607504/commits/6b19ece72dec3d9c090ecd40bda353460fe2db80
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-image-reaction/package.nix    | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-image-reaction/package.nix

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-image-reaction/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-image-reaction/package.nix
new file mode 100644
index 000000000000..5be373487446
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-image-reaction/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-image-reaction";
+  version = "1.4.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "scaledteam";
+    repo = "obs-image-reaction";
+    tag = finalAttrs.version;
+    hash = "sha256-LSocQZXNN9xujwlD4/WQ474mjaXbIcxwURYEB7vPIUI=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Studio plugin providing an image source that reacts to a sound source";
+    homepage = "https://github.com/scaledteam/obs-image-reaction";
+    changelog = "https://github.com/scaledteam/obs-image-reaction/releases/tag/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ mistyttm ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
