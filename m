From: "Dat" <38579777+stevedat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nidooffice: init at 0.13.4
Date: Tue, 15 Dec 2026 11:34:14 +0000
Message-ID: <602736.patch.57c20e839149@nixpkgs.nixlore.dev>
In-Reply-To: <602736@nixpkgs.nixlore.dev>
References: <602736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602736/commits/57c20e83914983bdcd432d981d47f2bd2ecc0512
X-GitHub-Login: stevedat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nidooffice/package.nix | 69 ++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ni/nidooffice/package.nix

diff --git a/pkgs/by-name/ni/nidooffice/package.nix b/pkgs/by-name/ni/nidooffice/package.nix
new file mode 100644
index 000000000000..4317f41801b4
--- /dev/null
+++ b/pkgs/by-name/ni/nidooffice/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+}:
+
+let
+  pname = "nidooffice";
+  version = "0.13.4";
+
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/stevedat/nidooffice-releases/releases/download/v${version}/NidoOffice-${version}.AppImage";
+      hash = "sha256-4fhmfTxadBiWvY8n8lvHlNSlm0KqX7DLwNYrGp+uw9E=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/stevedat/nidooffice-releases/releases/download/v${version}/NidoOffice-${version}-arm64.AppImage";
+      hash = "sha256-sHnCeZbl+tXqvVXxGvTGv3xi1toT2W2QaJRwNXtAM8M=";
+    };
+  };
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+appimageTools.wrapType2 (finalAttrs: {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [
+    pkgs.libayatana-appindicator
+    pkgs.libnotify
+  ];
+
+  extraInstallCommands = ''
+    install -Dm644 ${finalAttrs.contents}/nidooffice.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/nidooffice.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=nidooffice %U'
+
+    mkdir -p $out/share/icons
+    cp -r ${finalAttrs.contents}/usr/share/icons/hicolor $out/share/icons/
+
+    install -Dm644 ${finalAttrs.contents}/usr/share/mime/packages/nidooffice.xml \
+      -t $out/share/mime/packages
+    sed -i '/<icon name="x-office-document"/d' \
+      $out/share/mime/packages/nidooffice.xml
+
+    . ${makeWrapper}/nix-support/setup-hook
+    wrapProgram $out/bin/nidooffice \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  '';
+
+  passthru = {
+    inherit sources;
+  };
+
+  meta = {
+    description = "Local-first AI office suite for Word, Excel, PowerPoint, PDF, and Markdown";
+    homepage = "https://office.nido-holdings.com";
+    downloadPage = "https://github.com/stevedat/nidooffice-releases/releases";
+    changelog = "https://github.com/stevedat/nidooffice-releases/releases/tag/v${version}";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ stevedat ];
+    platforms = lib.attrNames sources;
+    mainProgram = "nidooffice";
+  };
+})
