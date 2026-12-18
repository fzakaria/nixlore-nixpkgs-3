From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-source-dock: init at 0.5.1
Date: Fri, 18 Dec 2026 10:59:52 +0000
Message-ID: <604153.patch.789f46b4be4e@nixpkgs.nixlore.dev>
In-Reply-To: <604153@nixpkgs.nixlore.dev>
References: <604153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604153/commits/789f46b4be4e6c68c4a98eb1b477b2bd8895ee65
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-source-dock/package.nix       | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-dock/package.nix

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-dock/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-dock/package.nix
new file mode 100644
index 000000000000..4b0e2f57cf83
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-source-dock/package.nix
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
+  pname = "obs-source-dock";
+  version = "0.5.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-source-dock";
+    tag = finalAttrs.version;
+    hash = "sha256-nLoisn6m4/n/pSP32iMMXm2FA1JIIP0xJnqK/vPv08k=";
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
+    description = "Plugin for OBS Studio to show sources in docks";
+    homepage = "https://github.com/exeldro/obs-source-dock";
+    maintainers = with lib.maintainers; [ mistyttm ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
