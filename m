From: "Thomas Murphy" <139811069+thomasmurph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] texassolver: init at 0.2.0-unstable-2026-11-06
Date: Sat, 21 Nov 2026 12:32:12 +0000
Message-ID: <591265.patch.7c00f5a2680f@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/7c00f5a2680fe4a5e9176a1a9bc169a7f9de7400
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/te/texassolver/package.nix | 47 +++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/te/texassolver/package.nix

diff --git a/pkgs/by-name/te/texassolver/package.nix b/pkgs/by-name/te/texassolver/package.nix
new file mode 100644
index 000000000000..d91dcd984d70
--- /dev/null
+++ b/pkgs/by-name/te/texassolver/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "texassolver";
+  version = "0.2.0-unstable-2026-11-06";
+
+  src = fetchFromGitHub {
+    owner = "bupticybee";
+    repo = "TexasSolver";
+    rev = "00f4f16d1c11af53d3b32d04f27432616d50cdde";
+    hash = "sha256-+YlVRnbp8METXEdH50+9CW3lGwjb31IJLRkq19hsMJE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [ qt5.qtbase ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 TexasSolverGui -t "$out/bin"
+    install -Dm644 resources/desktop/TexasSolverGui.desktop -t "$out/share/applications"
+    install -Dm644 imgs/texassolver_logo.png -t "$out/share/icons/hicolor/128x128/apps"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Graphical game theory optimal solver for Texas Hold'em and short deck poker";
+    homepage = "https://github.com/bupticybee/TexasSolver";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.thomasmurph ];
+    mainProgram = "TexasSolverGui";
+    platforms = lib.platforms.linux;
+  };
+}
