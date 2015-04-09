From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remmina: 1.0.0 -> 1.1.2
Date: Thu, 09 Apr 2015 14:50:53 +0000
Message-ID: <7289.patch.e5c7bc1f7a84@nixpkgs.nixlore.dev>
In-Reply-To: <7289@nixpkgs.nixlore.dev>
References: <7289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7289/commits/e5c7bc1f7a842e5c0279247ec3b5e72d1f79bbc4
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.1.2 is the latest stable release published on github and
sourceforge. There is also a new website for remmina and they are using
GitHub releases.
---
 lib/maintainers.nix                                  |  1 +
 .../networking/remote/remmina/default.nix            | 12 ++++++------
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 57afda9f93e1..4acc7ff69413 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -174,6 +174,7 @@
   romildo = "José Romildo Malaquias <malaquias@gmail.com>";
   rszibele = "Richard Szibele <richard_szibele@hotmail.com>";
   rushmorem = "Rushmore Mushambi <rushmore@webenchanter.com>";
+  ryantm = "Ryan Mulligan <ryan@ryantm.com>";
   rycee = "Robert Helgesson <robert@rycee.net>";
   sander = "Sander van der Burg <s.vanderburg@tudelft.nl>";
   schmitthenner = "Fabian Schmitthenner <development@schmitthenner.eu>";
diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index 8304f6dc091b..613ccc57184f 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -3,8 +3,8 @@
 , freerdp, libssh, libgcrypt, gnutls, makeDesktopItem }:
 
 let
-  version = "1.0.0";
-  
+  version = "1.1.2";
+
   desktopItem = makeDesktopItem {
     name = "remmina";
     desktopName = "Remmina";
@@ -21,8 +21,8 @@ stdenv.mkDerivation {
   name = "remmina-${version}";
 
   src = fetchurl {
-    url = "https://github.com/downloads/FreeRDP/Remmina/Remmina-${version}.tar.gz";
-    sha256 = "7cd0d2d6adbd96c7139da8c4bfc4cf4821e1fa97242bb9cc9db32a53df289731";
+    url = "https://github.com/FreeRDP/Remmina/archive/v${version}.tar.gz";
+    sha256 = "214eb82e616f3158304f689692d467b45c537e295e6aed1c6d291b2d7d2e601e";
   };
 
   buildInputs = [ cmake pkgconfig makeWrapper
@@ -43,9 +43,9 @@ stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     license = stdenv.lib.licenses.gpl2;
-    homepage = "http://remmina.sourceforge.net/";
+    homepage = "http://freerdp.github.io/Remmina/index.html";
     description = "Remote desktop client written in GTK+";
-    maintainers = [];
+    maintainers = [ stdenv.lib.maintainers.ryantm ];
     platforms = platforms.linux;
   };
 }
