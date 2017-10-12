From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@andre-bubel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] profanity: enable pgp support
Date: Thu, 12 Oct 2017 20:15:12 +0000
Message-ID: <30366.patch.07e81b66f228@nixpkgs.nixlore.dev>
In-Reply-To: <30366@nixpkgs.nixlore.dev>
References: <30366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30366/commits/07e81b66f228d6d2d4ff059c6ba85a0202d31058
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/profanity/default.nix      | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index b8cd292b6cae..e994a9849c81 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -4,11 +4,13 @@
 , autoAwaySupport ? false, libXScrnSaver ? null, libX11 ? null
 , notifySupport ? false,   libnotify ? null, gdk_pixbuf ? null
 , traySupport ? false,     gnome2 ? null
+, pgpSupport ? true,       gpgme ? null
 }:
 
 assert autoAwaySupport -> libXScrnSaver != null && libX11 != null;
 assert notifySupport   -> libnotify != null && gdk_pixbuf != null;
 assert traySupport     -> gnome2 != null;
+assert pgpSupport      -> gpgme != null;
 
 with stdenv.lib;
 
@@ -30,7 +32,8 @@ stdenv.mkDerivation rec {
     glib openssl expat ncurses libotr curl
   ] ++ optionals autoAwaySupport [ libXScrnSaver libX11 ]
     ++ optionals notifySupport   [ libnotify gdk_pixbuf ]
-    ++ optionals traySupport     [ gnome2.gtk ];
+    ++ optionals traySupport     [ gnome2.gtk ]
+    ++ optionals pgpSupport      [ gpgme ];
 
   meta = {
     description = "A console based XMPP client";
