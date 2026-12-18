From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-downstream-keyer: init at 0.4.5
Date: Fri, 18 Dec 2026 11:01:57 +0000
Message-ID: <604154.patch.b6e463b8361d@nixpkgs.nixlore.dev>
In-Reply-To: <604154@nixpkgs.nixlore.dev>
References: <604154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604154/commits/b6e463b8361d4da25cedd0a395a6ccc156b1f00b
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-downstream-keyer/package.nix  | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-downstream-keyer/package.nix

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-downstream-keyer/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-downstream-keyer/package.nix
new file mode 100644
index 000000000000..fcf1579c448a
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-downstream-keyer/package.nix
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
+  pname = "obs-downstream-keyer";
+  version = "0.4.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-downstream-keyer";
+    tag = finalAttrs.version;
+    hash = "sha256-I/9j4tjo/Sy4qnWLAfsmwcSfFWygQ73ozMkCW05azZo=";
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
+    description = "Plugin for OBS Studio to add a Downstream Keyer dock";
+    homepage = "https://github.com/exeldro/obs-downstream-keyer";
+    maintainers = with lib.maintainers; [ mistyttm ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
