From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netsleuth: init at 1.2.0
Date: Wed, 04 Jun 2025 16:49:21 +0000
Message-ID: <413976.patch.54d5e6d1da35@nixpkgs.nixlore.dev>
In-Reply-To: <413976@nixpkgs.nixlore.dev>
References: <413976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413976/commits/54d5e6d1da3504a00d3c9cdabe20048b285f0c56
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netsleuth/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ne/netsleuth/package.nix

diff --git a/pkgs/by-name/ne/netsleuth/package.nix b/pkgs/by-name/ne/netsleuth/package.nix
new file mode 100644
index 000000000000..93532f176889
--- /dev/null
+++ b/pkgs/by-name/ne/netsleuth/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  appstream,
+  blueprint-compiler,
+  desktop-file-utils,
+  python3,
+  wrapGAppsHook4,
+  libadwaita,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netsleuth";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = "vmkspv";
+    repo = "netsleuth";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s/fA1AeVri90EgKq3+7Jnn4IbLIP87Y8WIO7u3RUkGY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    appstream
+    blueprint-compiler
+    desktop-file-utils
+    (python3.withPackages (ps: [ ps.pygobject3 ]))
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Simple utility for the calculation and analysis of IP subnet values";
+    homepage = "https://github.com/vmkspv/netsleuth";
+    changelog = "https://github.com/vmkspv/netsleuth/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    mainProgram = "netsleuth";
+    platforms = lib.platforms.linux;
+  };
+})
