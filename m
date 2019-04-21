From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepin.deepin-mutter: use absolute path in desktop file
Date: Sun, 21 Apr 2019 00:12:39 +0000
Message-ID: <59939.patch.179bc50f6e7c@nixpkgs.nixlore.dev>
In-Reply-To: <59939@nixpkgs.nixlore.dev>
References: <59939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59939/commits/179bc50f6e7c9e6ac16d84987648c048d09ef8e6
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/deepin-mutter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/deepin/deepin-mutter/default.nix b/pkgs/desktops/deepin/deepin-mutter/default.nix
index 47419a8a7628..83afe1ee24f7 100644
--- a/pkgs/desktops/deepin/deepin-mutter/default.nix
+++ b/pkgs/desktops/deepin/deepin-mutter/default.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     searchHardCodedPaths  # debugging
+    sed -i -e "s,Exec=deepin-mutter,Exec=$out/bin/deepin-mutter," data/mutter.desktop.in
   '';
 
   configureFlags = [
