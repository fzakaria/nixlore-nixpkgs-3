From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] balsa: sort dependence list
Date: Thu, 14 May 2020 00:48:59 +0000
Message-ID: <87777.patch.7172181c3d0f@nixpkgs.nixlore.dev>
In-Reply-To: <87777@nixpkgs.nixlore.dev>
References: <87777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87777/commits/7172181c3d0f4b305f38577107e1afb025ff5490
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/balsa/default.nix  | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/balsa/default.nix b/pkgs/applications/networking/mailreaders/balsa/default.nix
index 5202606b9932..bb4e16d17b6a 100644
--- a/pkgs/applications/networking/mailreaders/balsa/default.nix
+++ b/pkgs/applications/networking/mailreaders/balsa/default.nix
@@ -1,21 +1,21 @@
 { stdenv
 , fetchurl
-, pkgconfig
-, intltool
 , glib
-, gtk3
 , gmime
 , gnutls
-, webkitgtk
-, libesmtp
-, openssl
-, libnotify
-, gtkspell3
+, gobject-introspection
 , gpgme
+, gtk3
+, gtksourceview
+, gtkspell3
+, intltool
 , libcanberra-gtk3
+, libesmtp
+, libnotify
 , libsecret
-, gtksourceview
-, gobject-introspection
+, openssl
+, pkgconfig
+, webkitgtk
 , wrapGAppsHook
 }:
 
@@ -37,18 +37,18 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    gtk3
     gmime
     gnutls
-    webkitgtk
-    openssl
-    libnotify
-    gtkspell3
     gpgme
-    libcanberra-gtk3
+    gtk3
     gtksourceview
-    libsecret
+    gtkspell3
+    libcanberra-gtk3
     libesmtp
+    libnotify
+    libsecret
+    openssl
+    webkitgtk
   ];
 
   configureFlags = [
