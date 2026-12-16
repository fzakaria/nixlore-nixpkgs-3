From: "vipinus" <37501804+vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thorium-browser: init at 158.0.8127.41
Date: Wed, 16 Dec 2026 12:20:53 +0000
Message-ID: <603178.patch.ce9a6f39b866@nixpkgs.nixlore.dev>
In-Reply-To: <603178@nixpkgs.nixlore.dev>
References: <603178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603178/commits/ce9a6f39b86678714d66d6f12857e92b8c463555
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thorium-browser/package.nix | 33 +++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/th/thorium-browser/package.nix

diff --git a/pkgs/by-name/th/thorium-browser/package.nix b/pkgs/by-name/th/thorium-browser/package.nix
new file mode 100644
index 000000000000..8916282d058c
--- /dev/null
+++ b/pkgs/by-name/th/thorium-browser/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "thorium-browser";
+  version = "158.0.8127.41";
+
+  src = fetchurl {
+    url = "https://github.com/gz83/thorium/releases/download/M${finalAttrs.version}/Thorium_Browser_${finalAttrs.version}_AVX2.AppImage";
+    hash = "sha256-Nw0+VAVpwKPvZ6Popm8/GgYl93WCwu+yWqUYDGYThhU=";
+  };
+
+  extraInstallCommands = ''
+    desktop=$(find ${finalAttrs.contents} -maxdepth 1 -name '*.desktop' | head -1)
+    install -Dm444 "$desktop" $out/share/applications/thorium-browser.desktop
+    sed -i -E 's|^Exec=[^ ]+|Exec=thorium-browser|' $out/share/applications/thorium-browser.desktop
+    if [ -d ${finalAttrs.contents}/usr/share/icons ]; then
+      mkdir -p $out/share
+      cp -r ${finalAttrs.contents}/usr/share/icons $out/share/
+    fi
+  '';
+
+  meta = {
+    description = "Thorium web browser (Chromium fork, AVX2 AppImage build)";
+    homepage = "https://thorium.rocks/";
+    license = lib.licenses.bsd3;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "thorium-browser";
+  };
+})
