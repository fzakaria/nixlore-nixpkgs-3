From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] ephemeral: add glib-networking
Date: Tue, 07 May 2019 19:16:26 +0000
Message-ID: <61103.patch.a303d9da3d68@nixpkgs.nixlore.dev>
In-Reply-To: <61103@nixpkgs.nixlore.dev>
References: <61103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61103/commits/a303d9da3d68b1ce4b2954464dd7e28e48e1ff5d
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for the wrapper.
---
 pkgs/applications/networking/browsers/ephemeral/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
index 05bfab883fea..26b3c3ace8bf 100644
--- a/pkgs/applications/networking/browsers/ephemeral/default.nix
+++ b/pkgs/applications/networking/browsers/ephemeral/default.nix
@@ -13,7 +13,9 @@
 , pkgconfig
 , python3
 , webkitgtk
-, wrapGAppsHook }:
+, wrapGAppsHook
+, glib-networking
+}:
 
 stdenv.mkDerivation rec {
   pname = "ephemeral";
@@ -39,6 +41,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
+    glib-networking
     gtk3
     hicolor-icon-theme
     libdazzle
