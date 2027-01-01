From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] netsleuth: init at 1.2.0
Date: Fri, 01 Jan 2027 23:12:21 +0000
Message-ID: <610349.patch.d86d99f879f1@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/d86d99f879f1b454cff003a24e4d8d13147ce897
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netsleuth/package.nix | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ne/netsleuth/package.nix

diff --git a/pkgs/by-name/ne/netsleuth/package.nix b/pkgs/by-name/ne/netsleuth/package.nix
new file mode 100644
index 000000000000..08c631231ac6
--- /dev/null
+++ b/pkgs/by-name/ne/netsleuth/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  appstream,
+  blueprint-compiler,
+  desktop-file-utils,
+  python3,
+  rustPlatform,
+  rustc,
+  cargo,
+  wrapGAppsHook4,
+  libadwaita,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netsleuth";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "vmkspv";
+    repo = "netsleuth";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6qnNdmbmaCjan1pZspftsZDMdb+7u+BjRBW78CmRzzE=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-DtXya1fJwyPTeOgCHqTUE4sDIjNkOZSogd2GbVK2yjU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    appstream
+    blueprint-compiler
+    desktop-file-utils
+    (python3.withPackages (ps: [ ps.pygobject3 ]))
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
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
