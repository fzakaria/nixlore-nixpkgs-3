From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/orca-ide: init at 1.4.314
Date: Sat, 21 Nov 2026 20:05:05 +0000
Message-ID: <591444.patch.3d85892ba67d@nixpkgs.nixlore.dev>
In-Reply-To: <591444@nixpkgs.nixlore.dev>
References: <591444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591444/commits/3d85892ba67d41c9bd0bf86034f3a9ad4c348fd7
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-ide/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/or/orca-ide/package.nix

diff --git a/pkgs/by-name/or/orca-ide/package.nix b/pkgs/by-name/or/orca-ide/package.nix
new file mode 100644
index 000000000000..95eb86765fc5
--- /dev/null
+++ b/pkgs/by-name/or/orca-ide/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "orca-ide";
+  version = "1.4.314";
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux.AppImage";
+        hash = "sha256-nGJ890IZGFIBM7E7N7eFkHGBDogO/o1tK88+wYzmv68=";
+      }
+    else if stdenv.hostPlatform.system == "aarch64-linux" then
+      fetchurl {
+        url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux-arm64.AppImage";
+        hash = "sha256-7c08Tu/dphoWxSv13UnnPfWMo55Hg05gybluJi80fwk=";
+      }
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+
+    cp -r ${appimageContents}/usr/share/icons $out/share/ || true
+  '';
+
+  meta = {
+    description = "Desktop IDE for running parallel AI coding agents across git worktrees";
+    homepage = "https://orca.dev";
+    downloadPage = "https://orca.dev/download";
+    changelog = "https://github.com/stablyai/orca/releases";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      _2hexed
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = pname;
+  };
+}
