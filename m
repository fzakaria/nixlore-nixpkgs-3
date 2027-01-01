From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] noto-fonts-color-emoji-3d: init at 2.051-unstable-2026-09-24
Date: Fri, 01 Jan 2027 13:15:20 +0000
Message-ID: <610144.patch.7d9ab5fabf4d@nixpkgs.nixlore.dev>
In-Reply-To: <610144@nixpkgs.nixlore.dev>
References: <610144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610144/commits/7d9ab5fabf4d6ec469e4f8d8f9b004f20fa19a43
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/noto-fonts-color-emoji-3d/package.nix  | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-fonts-color-emoji-3d/package.nix

diff --git a/pkgs/by-name/no/noto-fonts-color-emoji-3d/package.nix b/pkgs/by-name/no/noto-fonts-color-emoji-3d/package.nix
new file mode 100644
index 000000000000..004bdc0443aa
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-color-emoji-3d/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "noto-fonts-color-emoji-3d";
+  version = "2.051-unstable-2026-09-24";
+
+  src = fetchurl {
+    url = "https://media.githubusercontent.com/media/googlefonts/noto-emoji/refs/tags/v2026-09-24-unicode18_0/3D/fonts/Noto-3D-192.ttf";
+    hash = "sha256-J44U38LH9Sj0Kn59NOseMCJQ1rQA4PzrB6StLacrYXo=";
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
+    install -Dm444 "$src" "$out/share/fonts/truetype/Noto-3D.ttf"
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
