From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] tomahawk: Fix resolver signature verification.
Date: Sat, 10 Jan 2015 15:13:32 +0000
Message-ID: <5690.patch.6757f0c7fcdb@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/6757f0c7fcdb20a9037b44bd71d47aea7207ab44
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires the OpenSSL QCA plugin, otherwise QCA is unable to load the
Tomahawk public key.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/applications/audio/tomahawk/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/tomahawk/default.nix b/pkgs/applications/audio/tomahawk/default.nix
index 7428bc8b8e36..eb26e2b66c4d 100644
--- a/pkgs/applications/audio/tomahawk/default.nix
+++ b/pkgs/applications/audio/tomahawk/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, cmake, pkgconfig, attica, boost, gnutls, libechonest
-, liblastfm, lucenepp, phonon, phonon_backend_vlc, qca2, qjson, qt4, qtkeychain
-, quazip, sparsehash, taglib, websocketpp, makeWrapper
+, liblastfm, lucenepp, phonon, phonon_backend_vlc, qca2, qca2_ossl, qjson, qt4
+, qtkeychain, quazip, sparsehash, taglib, websocketpp, makeWrapper
 
 , enableXMPP      ? true,  libjreen     ? null
 , enableKDE       ? false, kdelibs      ? null
@@ -36,7 +36,10 @@ in stdenv.mkDerivation rec {
     ++ stdenv.lib.optional enableTelepathy telepathy_qt;
 
   postInstall = let
-    pluginPath = "${phonon_backend_vlc}/lib/kde4/plugins";
+    pluginPath = stdenv.lib.concatStringsSep ":" [
+      "${phonon_backend_vlc}/lib/kde4/plugins"
+      "${qca2_ossl}/lib/qt4/plugins"
+    ];
   in ''
     for i in "$out"/bin/*; do
       wrapProgram "$i" --prefix QT_PLUGIN_PATH : "${pluginPath}"
