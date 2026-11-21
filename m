From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/orca-ide: init at 1.4.264
Date: Sat, 21 Nov 2026 20:05:05 +0000
Message-ID: <591444.patch.f5267418c2b8@nixpkgs.nixlore.dev>
In-Reply-To: <591444@nixpkgs.nixlore.dev>
References: <591444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591444/commits/f5267418c2b8444cf501e1de8932c51139617c50
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121200505.s2vdKrnr-1wZCcwwbECXyrO_yS2J0UEUQR5jm5-ilRI@z>

---
 pkgs/by-name/or/orca-ide/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/or/orca-ide/package.nix

diff --git a/pkgs/by-name/or/orca-ide/package.nix b/pkgs/by-name/or/orca-ide/package.nix
new file mode 100644
index 000000000000..ad9c23a42608
--- /dev/null
+++ b/pkgs/by-name/or/orca-ide/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "orca-ide";
+  version = "1.4.264";
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux.AppImage";
+        hash = "sha256-MRcPrNvTGreybWh2DkggxmIbmC87LUjjC5I63L8TxQo=";
+      }
+    else if stdenv.hostPlatform.system == "aarch64-linux" then
+      fetchurl {
+        url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux-arm64.AppImage";
+        hash = "";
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
+    description = "Next-gen IDE for working with a fleet of parallel coding agents";
+    homepage = "https://github.com/stablyai/orca";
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
