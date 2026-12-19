From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] appimageupdate-qt: install desktop entry
Date: Sat, 19 Dec 2026 14:19:30 +0000
Message-ID: <604678.patch.4c00274fa041@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/4c00274fa041c4f61250f4ded735507498427f96
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/ap/appimageupdate/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ap/appimageupdate/package.nix b/pkgs/by-name/ap/appimageupdate/package.nix
index 1ffd5111dd79..95e380db176a 100644
--- a/pkgs/by-name/ap/appimageupdate/package.nix
+++ b/pkgs/by-name/ap/appimageupdate/package.nix
@@ -64,6 +64,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
+  postInstall = lib.optionalString withQtUI ''
+    install -Dm644 ../resources/AppImageUpdate.desktop -t $out/share/applications
+    install -Dm644 ../resources/appimage.png -t $out/share/icons/hicolor/128x128/apps
+  '';
+
   preFixup = lib.optionalString withQtUI ''
     wrapQtApp "$out/bin/AppImageUpdate"
   '';
