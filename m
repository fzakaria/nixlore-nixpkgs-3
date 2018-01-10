From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-polkit: add gobjectIntrospection dependence
Date: Wed, 10 Jan 2018 11:41:45 +0000
Message-ID: <33695.patch.ea595a0fbfee@nixpkgs.nixlore.dev>
In-Reply-To: <33695@nixpkgs.nixlore.dev>
References: <33695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33695/commits/ea595a0fbfeef0585f4f44ab5173e88018bf0d10
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-polkit/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/mate-polkit/default.nix b/pkgs/desktops/mate/mate-polkit/default.nix
index b0405043815e..94fb5ef43e8a 100644
--- a/pkgs/desktops/mate/mate-polkit/default.nix
+++ b/pkgs/desktops/mate/mate-polkit/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, intltool, gtk3, libappindicator-gtk3, libindicator-gtk3, polkit }:
+{ stdenv, fetchurl, pkgconfig, intltool, gtk3, gobjectIntrospection, libappindicator-gtk3, libindicator-gtk3, polkit }:
 
 stdenv.mkDerivation rec {
   name = "mate-polkit-${version}";
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gtk3
+    gobjectIntrospection
     libappindicator-gtk3
     libindicator-gtk3
     polkit
