From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] noto-fonts-color-emoji-colrv1: init at 2.051-unstable-2026-09-24
Date: Fri, 01 Jan 2027 13:15:19 +0000
Message-ID: <610144.patch.e3ab96fc8e4e@nixpkgs.nixlore.dev>
In-Reply-To: <610144@nixpkgs.nixlore.dev>
References: <610144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610144/commits/e3ab96fc8e4e71aabff88d3deb180c01bc50e706
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../noto-fonts-color-emoji-colrv1/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-fonts-color-emoji-colrv1/package.nix

diff --git a/pkgs/by-name/no/noto-fonts-color-emoji-colrv1/package.nix b/pkgs/by-name/no/noto-fonts-color-emoji-colrv1/package.nix
new file mode 100644
index 000000000000..6105f2e512a4
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-color-emoji-colrv1/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "noto-fonts-color-emoji-colrv1";
+  version = "2.051-unstable-2026-09-24";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/googlefonts/noto-emoji/refs/tags/v2026-09-24-unicode18_0/2D/fonts/Noto-COLRv1.ttf";
+    hash = "sha256-uOJepo24L55NCu6SH0QgvivjmIe9XIk6KtmHEFMfnQw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 "$src" "$out/share/fonts/truetype/Noto-COLRv1.ttf"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Color emoji font";
+    homepage = "https://github.com/googlefonts/noto-emoji";
+    license = with lib.licenses; [
+      ofl
+      asl20
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      shadowrz
+    ];
+  };
+}
