From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] foliate: trim deps, not sure where I saw these being checked for...
Date: Tue, 09 Jul 2019 17:32:36 +0000
Message-ID: <64536.patch.3be211e73e38@nixpkgs.nixlore.dev>
In-Reply-To: <64536@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536/commits/3be211e73e3891b6858bb7924fcc7c2984f11f9c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/foliate/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
index 0d1b830b9348..08bd824f4afd 100644
--- a/pkgs/applications/office/foliate/default.nix
+++ b/pkgs/applications/office/foliate/default.nix
@@ -11,14 +11,9 @@
 , gtk3
 , gsettings-desktop-schemas
 , webkitgtk
-, gdk_pixbuf
 , glib
 , desktop-file-utils
 , hicolor-icon-theme /* setup hook */
-, cairo
-, libgee
-, pantheon /* granite */
-, libxml2
 , libarchive
 /*, hyphen */
 , dict
@@ -47,17 +42,12 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme
   ];
   buildInputs = [
-    gdk_pixbuf
     glib
     gtk3
     gjs
     webkitgtk
     gsettings-desktop-schemas
     gobject-introspection
-    cairo
-    libgee
-    pantheon.granite
-    libxml2
     libarchive
     # TODO: Add once packaged, unclear how language packages best handled
     # hyphen
