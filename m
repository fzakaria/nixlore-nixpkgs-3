From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] fix deps
Date: Wed, 25 Mar 2020 02:07:22 +0000
Message-ID: <83336.patch.a9f12d5f5ab2@nixpkgs.nixlore.dev>
In-Reply-To: <83336@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336/commits/a9f12d5f5ab2dd733f3cf43270d87f7e121f8a68
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized after looking at http://gtk-rs.org/docs/requirements.html
that you only need gtk3 to build the gtk rust binding.
gtk3 propagates all the other required development libs.
This is why I only put gtk3 and glib.
---
 .../applications/misc/fitnesstrax/default.nix | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
index fb326f2a5760..9f74d4ace276 100644
--- a/pkgs/applications/misc/fitnesstrax/default.nix
+++ b/pkgs/applications/misc/fitnesstrax/default.nix
@@ -1,17 +1,11 @@
-{ pkgs
-, atk
-, cairo
-, fetchFromGitHub
-, gdk-pixbuf
+{ fetchFromGitHub
 , glib
-, gnome2
 , gtk3
-, gtkd
 , lib
 , rustPlatform
-, stdenv
 , wrapGAppsHook
 }:
+
 rustPlatform.buildRustPackage rec {
   name = "fitnesstrax";
   version = "0.1.0";
@@ -23,17 +17,15 @@ rustPlatform.buildRustPackage rec {
     sha256 = "1k6zhnbs0ggx7q0ig2abcnzprsgrychlpvsh6d36dw6mr8zpfkp7";
   };
 
+  nativeBuildInputs = [
+    wrapGAppsHook
+  ];
+
   buildInputs = [
-    atk
-    gnome2.pango
-    cairo
     glib
-    gdk-pixbuf
     gtk3
   ];
 
-  nativeBuildInputs = [ wrapGAppsHook ];
-
   cargoSha256 = "1inzpsj2329svd955axr7ja3gqs7h2kikksdffppkf600mqh4xl4";
 
   postInstall = ''
@@ -42,10 +34,10 @@ rustPlatform.buildRustPackage rec {
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Privacy-first fitness tracking";
     homepage = "https://github.com/luminescent-dreams/fitnesstrax";
     license = licenses.bsd3;
-    maintainers = with lib.maintainers; [ savannidgerinel ];
+    maintainers = with maintainers; [ savannidgerinel ];
   };
 }
