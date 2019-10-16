From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnome3.gnome-online-accounts: build with meson
Date: Wed, 16 Oct 2019 20:58:32 +0000
Message-ID: <71260.patch.5366676eba27@nixpkgs.nixlore.dev>
In-Reply-To: <71260@nixpkgs.nixlore.dev>
References: <71260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71260/commits/5366676eba2713a27c9854926d652cd731ffb1f2
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have to fetch from gitlab as it's not distributed yet.
See [0] and [1].

[0]: https://gitlab.gnome.org/GNOME/gnome-online-accounts/merge_requests/2#note_271132
[1]: https://gitlab.gnome.org/GNOME/gnome-online-accounts/issues/87
---
 .../gnome-online-accounts/default.nix         | 44 ++++++++++++++-----
 1 file changed, 32 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/gnome-online-accounts/default.nix b/pkgs/development/libraries/gnome-online-accounts/default.nix
index bef4fbfe73d9..adbb714c7b29 100644
--- a/pkgs/development/libraries/gnome-online-accounts/default.nix
+++ b/pkgs/development/libraries/gnome-online-accounts/default.nix
@@ -1,11 +1,13 @@
 { stdenv
-, fetchurl
+, fetchFromGitLab
 , pkgconfig
 , vala
 , glib
+, meson
+, ninja
+, python3
 , libxslt
 , gtk3
-, wrapGAppsHook
 , webkitgtk
 , json-glib
 , librest
@@ -21,36 +23,46 @@
 , gnome3
 , gcr
 , kerberos
+, gvfs
+, dbus
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
   pname = "gnome-online-accounts";
   version = "3.34.1";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
-    sha256 = "0fkqckqkkah5k1xrfqjkk4345aq9c0a6yyvfczy9g96k927clcj8";
+  # https://gitlab.gnome.org/GNOME/gnome-online-accounts/issues/87
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "gnome-online-accounts";
+    rev = version;
+    sha256 = "0ry06qw068rqn4y42953kwl6fkxpgfya58y87cd3zink6gj7q0fm";
   };
 
   outputs = [ "out" "man" "dev" "devdoc" ];
 
-  configureFlags = [
-    "--enable-media-server"
-    "--enable-kerberos"
-    "--enable-lastfm"
-    "--enable-todoist"
-    "--enable-gtk-doc"
-    "--enable-documentation"
+  mesonFlags = [
+    "-Dfedora=false" # not useful in NixOS or for NixOS users.
+    "-Dgtk_doc=true"
+    "-Dlastfm=true"
+    "-Dman=true"
+    "-Dmedia_server=true"
   ];
 
   nativeBuildInputs = [
+    dbus # used for checks and pkgconfig to install dbus service/s
     docbook_xml_dtd_412
     docbook_xsl
     gettext
     gobject-introspection
     gtk-doc
     libxslt
+    meson
+    ninja
     pkgconfig
+    python3
     vala
     wrapGAppsHook
   ];
@@ -60,6 +72,7 @@ stdenv.mkDerivation rec {
     glib
     glib-networking
     gtk3
+    gvfs # OwnCloud, Google Drive
     icu
     json-glib
     kerberos
@@ -69,6 +82,13 @@ stdenv.mkDerivation rec {
     webkitgtk
   ];
 
+  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  postPatch = ''
+    chmod +x meson_post_install.py
+    patchShebangs meson_post_install.py
+  '';
+
   passthru = {
     updateScript = gnome3.updateScript {
       packageName = pname;
