From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] gmic-qt: install desktop entry
Date: Sat, 19 Dec 2026 14:19:39 +0000
Message-ID: <604678.patch.0b62b28c8142@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/0b62b28c81429168ee58b3f075d4cbb27c7d56c0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/gm/gmic-qt/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
index c1ac51edf074..f4b39d19e796 100644
--- a/pkgs/by-name/gm/gmic-qt/package.nix
+++ b/pkgs/by-name/gm/gmic-qt/package.nix
@@ -109,6 +109,15 @@ stdenv.mkDerivation (finalAttrs: {
     ))
   ];
 
+  postInstall = lib.optionalString (variant == "standalone") ''
+    install -Dm644 ../gmic_qt.desktop -t $out/share/applications
+    for size in 16 32 48 64; do
+      install -Dm644 ../icons/application/$size-gmic_qt.png \
+        $out/share/icons/hicolor/''${size}x$size/apps/gmic_qt.png
+    done
+    install -Dm644 ../icons/application/gmic_qt.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
   postFixup = lib.optionalString (variant == "gimp") ''
     echo "wrapping $out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
     wrapQtApp "$out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
