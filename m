From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] hyperion-ng: install desktop entry
Date: Sat, 19 Dec 2026 14:19:42 +0000
Message-ID: <604678.patch.78a1aa1584e5@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/78a1aa1584e526123ca64be3d96f7cedf3fa8a65
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/hy/hyperion-ng/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/hy/hyperion-ng/package.nix b/pkgs/by-name/hy/hyperion-ng/package.nix
index a0940a96497a..4c05cef134b9 100644
--- a/pkgs/by-name/hy/hyperion-ng/package.nix
+++ b/pkgs/by-name/hy/hyperion-ng/package.nix
@@ -89,6 +89,14 @@ stdenv.mkDerivation rec {
     cd ../ && ./test/testrunner.sh && cd -
   '';
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 ../cmake/linux/desktop/hyperion.desktop -t $out/share/applications
+    for size in 16 22 24 32 36 48 64 72 96 128 192 256 512; do
+      install -Dm644 ../resources/icons/hyperion-''${size}px.png \
+        $out/share/icons/hicolor/''${size}x$size/apps/hyperion.png
+    done
+  '';
+
   meta = {
     description = "Opensource Bias or Ambient Lighting implementation";
     homepage = "https://github.com/hyperion-project/hyperion.ng";
