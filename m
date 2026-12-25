From: "Gabriel Santos" <git@gs-101.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] any2nix-gui: init at 0.1.4
Date: Fri, 25 Dec 2026 20:02:33 +0000
Message-ID: <607358.patch.b22a89953217@nixpkgs.nixlore.dev>
In-Reply-To: <607358@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358/commits/b22a899532172cf99594f295716c155872102d48
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/any2nix-gui/package.nix | 51 +++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/an/any2nix-gui/package.nix

diff --git a/pkgs/by-name/an/any2nix-gui/package.nix b/pkgs/by-name/an/any2nix-gui/package.nix
new file mode 100644
index 000000000000..a946261ed3d2
--- /dev/null
+++ b/pkgs/by-name/an/any2nix-gui/package.nix
@@ -0,0 +1,51 @@
+{
+  fetchFromTangled,
+  gtk4,
+  gtksourceview5,
+  lib,
+  libadwaita,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  wrapGAppsHook4,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "any2nix-gui";
+  version = "0.1.4";
+  __structuredAttrs = true;
+  src = fetchFromTangled {
+    did = "did:plc:6apx5fp53feyw3wp45cs3qm3";
+    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
+    hash = "sha256-nL07U3D3TS6gz1/yRVrk7Zb7hHdDEB4vVBuRHLlA2xo=";
+  };
+  cargoHash = "sha256-hkk5gnRl+H/RxrbTAouqDqZhv8yttbWXwFD/F01JdIg=";
+  buildAndTestSubdir = "any2nix-gui";
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+  buildInputs = [
+    gtk4
+    gtksourceview5
+    libadwaita
+  ];
+  postInstall = ''
+    install -Dm644 any2nix-gui/data/dev.gs-101.any2nix.desktop $out/share/applications/dev.gs-101.any2nix.desktop
+    install -Dm644 any2nix-gui/assets/img/any2nix.svg $out/share/icons/hicolor/scalable/apps/dev.gs-101.any2nix.svg
+  '';
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=${finalAttrs.pname}-v(.*)" ];
+  };
+  meta = {
+    description = "Graphical interface for translating from various formats to Nix";
+    homepage = "https://tangled.org/gs-101.dev/any2nix";
+    changelog = "https://tangled.org/gs-101.dev/any2nix/tags/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      gpl3Plus
+    ];
+    mainProgram = "any2nix-gui";
+    maintainers = with lib.maintainers; [
+      gs-101
+    ];
+  };
+})
