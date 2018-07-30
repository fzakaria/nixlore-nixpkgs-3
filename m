From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] gnome-builder: ensure gtkdoc can find docbook DTDs
Date: Mon, 30 Jul 2018 05:26:43 +0000
Message-ID: <44217.patch.3a64f5790e9a@nixpkgs.nixlore.dev>
In-Reply-To: <44217@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217/commits/3a64f5790e9ac26cc665ea096c3a1d9bc16e8958
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/gnome-builder/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
index 0a7bc42bd4be..3ed47c14e749 100644
--- a/pkgs/applications/editors/gnome-builder/default.nix
+++ b/pkgs/applications/editors/gnome-builder/default.nix
@@ -1,8 +1,10 @@
 { stdenv
 , desktop-file-utils
 , docbook_xsl
+, docbook_xml_dtd_43
 , fetchurl
 , flatpak
+, glibcLocales
 , gnome3
 , gobjectIntrospection
 , gspell
@@ -41,6 +43,8 @@ in stdenv.mkDerivation {
     #appstream-glib # tests fail if these tools are available
     desktop-file-utils
     docbook_xsl
+    docbook_xml_dtd_43
+    glibcLocales # for Meson's gtkdochelper
     gobjectIntrospection
     gtk-doc
     hicolor-icon-theme
@@ -91,6 +95,10 @@ in stdenv.mkDerivation {
     "-Dwith_docs=true"
   ];
 
+  preInstall = ''
+    export LC_ALL="en_US.utf-8"
+  '';
+
   pythonPath = with python3.pkgs; requiredPythonModules [ pygobject3 ];
 
   preFixup = ''
