From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] gobject-introspection: Update to v1.33.4.
Date: Tue, 07 Aug 2012 10:32:33 +0000
Message-ID: <90.patch.9220bad237a6@nixpkgs.nixlore.dev>
In-Reply-To: <90@nixpkgs.nixlore.dev>
References: <90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90/commits/9220bad237a682910ecc2ba2f92d99f0b6e9cc39
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will need this in order to properly build the newer version of pygobject with
introspection.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../development/libraries/gobject-introspection/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index de9059dbd153..38669200063f 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -2,7 +2,7 @@
 
 let
   baseName = "gobject-introspection";
-  v = "0.10.8";
+  v = "1.33.4";
 in
 
 stdenv.mkDerivation rec {
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   configureFlags = "--disable-tests";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${baseName}/0.10/${name}.tar.bz2";
-    sha256 = "5b1387ff37f03db880a2b1cbd6c6b6dfb923a29468d4d8367c458abf7704c61e";
+    url = "mirror://gnome/sources/${baseName}/1.33/${name}.tar.xz";
+    sha256 = "f8daf7d1bc76bd19062408c6f31caca452596a184df9f3ddd74d595f52068959";
   };
 
   postInstall = "rm -rf $out/share/gtk-doc";
