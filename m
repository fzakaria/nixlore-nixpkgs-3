From: "LittleWhole" <dsling@umd.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pairview: init at 0.4.0
Date: Mon, 14 Dec 2026 23:33:41 +0000
Message-ID: <602563.patch.291afaff642f@nixpkgs.nixlore.dev>
In-Reply-To: <602563@nixpkgs.nixlore.dev>
References: <602563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602563/commits/291afaff642fed73cd50e34c82ce0209b105acf1
X-GitHub-Login: LittleWhole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pairview/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/pa/pairview/package.nix

diff --git a/pkgs/by-name/pa/pairview/package.nix b/pkgs/by-name/pa/pairview/package.nix
new file mode 100644
index 000000000000..af94f009afed
--- /dev/null
+++ b/pkgs/by-name/pa/pairview/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  electron,
+  makeWrapper,
+  perl,
+  wl-clipboard,
+}:
+
+buildNpmPackage rec {
+  pname = "pairview";
+  version = "0.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "LittleWhole";
+    repo = "pairview";
+    rev = "v${version}";
+    hash = "sha256-biOyXOntavZuuSO50tGPZrcEJnxKzUwwpauTxL2PWvA=";
+  };
+
+  npmDepsHash = "sha256-bodocMRg3nArn8wxAlPRG+/WpI4qi6+/MMGXA74df3g=";
+  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildPhase = ''
+    runHook preBuild
+    npm run build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/pairview $out/bin $out/share/applications $out/share/icons/hicolor/512x512/apps $out/share/metainfo $out/share/licenses/pairview
+    cp -r out package.json resources $out/share/pairview/
+    npm prune --omit=dev
+    cp -r node_modules $out/share/pairview/
+    makeWrapper ${electron}/bin/electron $out/bin/pairview \
+      --add-flags "$out/share/pairview" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          perl
+          wl-clipboard
+        ]
+      }
+    cp resources/pairview.desktop $out/share/applications/pairview.desktop
+    substituteInPlace $out/share/applications/pairview.desktop \
+      --replace-fail "Exec=pairview" "Exec=$out/bin/pairview"
+    cp resources/icon.png $out/share/icons/hicolor/512x512/apps/pairview.png
+    cp resources/app.pairview.desktop.metainfo.xml $out/share/metainfo/
+    cp LICENSE $out/share/licenses/pairview/LICENSE
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fast paired RAW and JPEG photo viewer";
+    homepage = "https://github.com/LittleWhole/pairview";
+    changelog = "https://github.com/LittleWhole/pairview/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.littlewhole ];
+    mainProgram = "pairview";
+    platforms = lib.platforms.linux;
+  };
+}
