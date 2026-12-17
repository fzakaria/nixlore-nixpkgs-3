From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes: 26.12.5 -> 26.12.10
Date: Thu, 17 Dec 2026 20:16:46 +0000
Message-ID: <603909.patch.99639d91ad8b@nixpkgs.nixlore.dev>
In-Reply-To: <603909@nixpkgs.nixlore.dev>
References: <603909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603909/commits/99639d91ad8b64e59cbb5ced552a43048a2fa80c
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Qt Image Formats so QOwnNotes can encode WebP for the new Save inserted images as WebP setting.

Upstream issue: https://github.com/pbek/QOwnNotes/issues/3899
---
 pkgs/by-name/qo/qownnotes/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
index 06d68e931c6d..bde01d8ad11e 100644
--- a/pkgs/by-name/qo/qownnotes/package.nix
+++ b/pkgs/by-name/qo/qownnotes/package.nix
@@ -19,11 +19,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "qownnotes";
   appname = "QOwnNotes";
-  version = "26.12.5";
+  version = "26.12.10";
 
   src = fetchurl {
     url = "https://github.com/pbek/QOwnNotes/releases/download/v${finalAttrs.version}/qownnotes-${finalAttrs.version}.tar.xz";
-    hash = "sha256-jTsfqOt8Gsm2vL5xuDPxccRan/jNOJukRdEZCdkQubw=";
+    hash = "sha256-eDBStaQYHkxVoLyxvWrsjASMbTRqDrRo9mHy7Dlpuds=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     qt6Packages.qtbase
     qt6Packages.qtdeclarative
+    qt6Packages.qtimageformats # WebP support
     qt6Packages.qtsvg
     qt6Packages.qtwebsockets
     botan3
