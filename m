From: "sogik" <itssogik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blodo: init at 0.3.0
Date: Thu, 31 Dec 2026 16:14:55 +0000
Message-ID: <609886.patch.d13471127de7@nixpkgs.nixlore.dev>
In-Reply-To: <609886@nixpkgs.nixlore.dev>
References: <609886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609886/commits/d13471127de72c727a95291f84fb5c500c298190
X-GitHub-Login: sogik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blodo/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/bl/blodo/package.nix

diff --git a/pkgs/by-name/bl/blodo/package.nix b/pkgs/by-name/bl/blodo/package.nix
new file mode 100644
index 000000000000..0ffffda0e8fc
--- /dev/null
+++ b/pkgs/by-name/bl/blodo/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchurl,
+  lndir,
+  appimageTools,
+}:
+
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "blodo";
+  version = "0.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/sogik/blodo/releases/download/v${finalAttrs.version}/Blodo-x86_64.AppImage";
+    name = "Blodo-${finalAttrs.version}-x86_64.AppImage";
+    sha256 = "562f034cba1792410887b7cbe9b3895b40094836a716873cde7580ff1619b349";
+  };
+
+  passthru = {
+    inherit (finalAttrs) src;
+  };
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    install -Dm644 ${finalAttrs.contents}/blodo.desktop $out/share/applications/blodo.desktop
+    sed -i '/X-AppImage/d' $out/share/applications/blodo.desktop
+    "${lndir}/bin/lndir" -silent "${finalAttrs.contents}/usr/share/icons" "$out/share/icons"
+  '';
+
+  meta = {
+    description = "Look at your files, find them and move them around";
+    homepage = "https://github.com/sogik/blodo";
+    changelog = "https://github.com/sogik/blodo/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "blodo";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
