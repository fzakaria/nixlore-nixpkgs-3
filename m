From: "vipinus" <37501804+vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hiddify-app: init at 5.9.15
Date: Wed, 16 Dec 2026 12:22:43 +0000
Message-ID: <603179.patch.52389a603373@nixpkgs.nixlore.dev>
In-Reply-To: <603179@nixpkgs.nixlore.dev>
References: <603179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603179/commits/52389a603373737091b5fcd54d685525ea0fde6e
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216122243.1n-veHyMkplsu3Ewt6gQYOGBA9muBSLL8MhCHFAknxE@z>

---
 pkgs/by-name/hi/hiddify-app/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/hi/hiddify-app/package.nix

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
new file mode 100644
index 000000000000..e9583b280286
--- /dev/null
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "hiddify-app";
+  version = "5.9.15";
+
+  src = fetchurl {
+    url = "https://github.com/hiddify/hiddify-app/releases/download/v${finalAttrs.version}/Hiddify-Linux-x64.AppImage";
+    hash = "sha256-B+ZWXoR5pnicpkVpJKkc6IbnFn+Dhk8LogvDKOm25Ms=";
+  };
+
+  extraPkgs = p: with p; [
+    libepoxy
+    libayatana-appindicator
+    curl
+    zstd
+  ];
+
+  extraInstallCommands = ''
+    install -Dm644 ${finalAttrs.contents}/hiddify.desktop $out/share/applications/hiddify-app.desktop
+    sed -i -e 's|LD_LIBRARY_PATH=usr/lib hiddify|hiddify-app|g' $out/share/applications/hiddify-app.desktop
+    if [ -d ${finalAttrs.contents}/usr/share/icons ]; then
+      mkdir -p $out/share
+      cp -r ${finalAttrs.contents}/usr/share/icons $out/share/
+    fi
+    if [ -d ${finalAttrs.contents}/usr/share/metainfo ]; then
+      mkdir -p $out/share
+      cp -r ${finalAttrs.contents}/usr/share/metainfo $out/share/
+    fi
+  '';
+
+  meta = {
+    description = "Proxy client for Hiddify";
+    homepage = "https://hiddify.com/";
+    license = lib.licenses.unfree; # GPL-3.0 with additional restrictions
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "hiddify-app";
+  };
+})
