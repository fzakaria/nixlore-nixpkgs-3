From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] elmerfem: install desktop entry
Date: Sat, 19 Dec 2026 14:19:37 +0000
Message-ID: <604678.patch.ce8f198400f8@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/ce8f198400f8c01cbf226ce8a0557f89e2c4f7d9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/el/elmerfem/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/el/elmerfem/package.nix b/pkgs/by-name/el/elmerfem/package.nix
index d5be0d806fe7..4a18fa70506d 100644
--- a/pkgs/by-name/el/elmerfem/package.nix
+++ b/pkgs/by-name/el/elmerfem/package.nix
@@ -73,6 +73,14 @@ stdenv.mkDerivation {
     (lib.cmakeFeature "QWT_INCLUDE_DIR" "${qt6Packages.qwt}/lib/qwt.framework/Headers")
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 ../ElmerGUI/Application/fi.csc.Elmer.desktop -t $out/share/applications
+    for size in 64 128; do
+      install -Dm644 ../pics/ElmerLogoPlain''${size}x$size.png \
+        $out/share/icons/hicolor/''${size}x$size/apps/fi.csc.Elmer.png
+    done
+  '';
+
   meta = {
     homepage = "https://elmerfem.org";
     description = "Finite element software for multiphysical problems";
