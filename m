From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glib-networking: switch from gnutls to openssl
Date: Tue, 29 Dec 2026 16:47:36 +0000
Message-ID: <609005.patch.8865cbb326c1@nixpkgs.nixlore.dev>
In-Reply-To: <609005@nixpkgs.nixlore.dev>
References: <609005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609005/commits/8865cbb326c1209e057f7ec860d9e031e49e6a04
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glib-networking/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glib-networking/package.nix b/pkgs/by-name/gl/glib-networking/package.nix
index 49d651da1bf7..a697bb35f121 100644
--- a/pkgs/by-name/gl/glib-networking/package.nix
+++ b/pkgs/by-name/gl/glib-networking/package.nix
@@ -10,7 +10,7 @@
   glib,
   gettext,
   makeWrapper,
-  gnutls,
+  openssl,
   libproxy,
   gnome,
   gsettings-desktop-schemas,
@@ -58,17 +58,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    gnutls
+    openssl
     libproxy
     gsettings-desktop-schemas
     bash # installed-tests shebangs
   ];
 
-  doCheck = false; # tests need to access the certificates (among other things)
+  doCheck = true; # tests need to access the certificates (among other things)
 
   mesonFlags = [
     "-Dinstalled_tests=true"
     "-Dinstalled_test_prefix=${placeholder "installedTests"}"
+    "-Dgnutls=disabled"
+    "-Dopenssl=enabled"
   ];
 
   postFixup = ''
