From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] libproxy: wrap GSetings helper
Date: Mon, 02 Sep 2019 17:20:25 +0000
Message-ID: <67957.patch.0aa934aa2daa@nixpkgs.nixlore.dev>
In-Reply-To: <67957@nixpkgs.nixlore.dev>
References: <67957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67957/commits/0aa934aa2daaae81f2f1e6073c92ee0582687a46
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add GSettings schemas required for GNOME helper.
---
 pkgs/development/libraries/libproxy/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
index 16c90d0a1501..844d626f49e3 100644
--- a/pkgs/development/libraries/libproxy/default.nix
+++ b/pkgs/development/libraries/libproxy/default.nix
@@ -8,6 +8,9 @@
 , networkmanager
 , spidermonkey_38
 , pcre
+, gsettings-desktop-schemas
+, glib
+, makeWrapper
 , python2
 , python3
 , SystemConfiguration
@@ -31,6 +34,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkgconfig
     cmake
+    makeWrapper
   ];
 
   buildInputs = [
@@ -43,6 +47,7 @@ stdenv.mkDerivation rec {
     CoreFoundation
     JavaScriptCore
   ] else [
+    glib
     spidermonkey_38
     dbus
     networkmanager
@@ -61,6 +66,11 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postFixup = ''
+    # config_gnome3 uses the helper to find GNOME proxy settings
+    wrapProgram $out/libexec/pxgsettings --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
+  '';
+
   doCheck = false; # fails 1 out of 10 tests
 
   meta = with stdenv.lib; {
