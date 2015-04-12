From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] libsoup: Don't use Gnome support for cross builds.
Date: Sun, 12 Apr 2015 06:45:22 +0000
Message-ID: <7334.patch.c85f5725f8de@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/c85f5725f8dec7ac6003c2af16154f4828fe491d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome support means linking against the Gnome Keyring library, which for
example on Windows isn't available, so let's avoid that by enabling it
only when we're doing native builds.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/libsoup/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
index 82629ca3c6fa..b8368c76b289 100644
--- a/pkgs/development/libraries/libsoup/default.nix
+++ b/pkgs/development/libraries/libsoup/default.nix
@@ -5,6 +5,8 @@
 let
   majorVersion = "2.48";
   version = "${majorVersion}.0";
+
+  maybeGnomeSupport = !(stdenv ? cross) && gnomeSupport;
 in
 stdenv.mkDerivation {
   name = "libsoup-${version}";
@@ -19,14 +21,15 @@ stdenv.mkDerivation {
     patch -p1 < ${./bad-symbol.patch}
   '';
 
-  buildInputs = libintlOrEmpty ++ [ intltool python sqlite ];
-  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = libintlOrEmpty ++ [ sqlite ];
+  nativeBuildInputs = [ pkgconfig intltool python ];
   propagatedBuildInputs = [ glib libxml2 gobjectIntrospection ]
-    ++ stdenv.lib.optionals gnomeSupport [ libgnome_keyring ];
+    ++ stdenv.lib.optional maybeGnomeSupport libgnome_keyring;
   passthru.propagatedUserEnvPackages = [ glib_networking ];
 
   # glib_networking is a runtime dependency, not a compile-time dependency
-  configureFlags = "--disable-tls-check" + stdenv.lib.optionalString (!gnomeSupport) " --without-gnome";
+  configureFlags = [ "--disable-tls-check" ]
+                ++ stdenv.lib.optional (!maybeGnomeSupport) "--without-gnome";
 
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-lintl";
 
