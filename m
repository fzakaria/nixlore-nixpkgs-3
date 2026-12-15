From: "Guilherme Monteiro" <169391283+guicybercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openterface-qt: 0.5.31 -> 0.5.34
Date: Tue, 15 Dec 2026 19:51:01 +0000
Message-ID: <602926.patch.a0ce650151db@nixpkgs.nixlore.dev>
In-Reply-To: <602926@nixpkgs.nixlore.dev>
References: <602926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602926/commits/a0ce650151dbed0f14453a0aab4d7c1b14b99ef8
X-GitHub-Login: guicybercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TechxArtisanStudio/Openterface_QT/releases/tag/v0.5.34

Fixes the build failure with Qt 6.12. Upstream now tags releases with
a "v" prefix. 0.5.34 forgets to list video/deviceaccessguard.cpp in the
qmake project, so add it in postPatch to fix linking.
---
 pkgs/by-name/op/openterface-qt/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
index c8d1ac14df6e..40a907643086 100644
--- a/pkgs/by-name/op/openterface-qt/package.nix
+++ b/pkgs/by-name/op/openterface-qt/package.nix
@@ -15,15 +15,21 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "openterface-qt";
-  version = "0.5.31";
+  version = "0.5.34";
 
   src = fetchFromGitHub {
     owner = "TechxArtisanStudio";
     repo = "Openterface_QT";
-    tag = "${finalAttrs.version}";
-    hash = "sha256-K8MHBKtjVV+Mi6L2emG958T3bWDW28ba1Lx5kQOT8I8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7nAcnGKbr2Ov9Y++EtIVHXWGHPZqhhZRki1pWR1IUWA=";
   };
 
+  # Upstream forgot to list this source file in the qmake project, which breaks linking
+  postPatch = ''
+    substituteInPlace openterfaceQT.pro \
+      --replace-fail "video/videohid.cpp" "video/videohid.cpp video/deviceaccessguard.cpp"
+  '';
+
   nativeBuildInputs = [
     pkg-config
     copyDesktopItems
