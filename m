From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gobject-introspection: add docs
Date: Fri, 15 May 2020 19:35:49 +0000
Message-ID: <87904.patch.fd5ea9d5f20b@nixpkgs.nixlore.dev>
In-Reply-To: <87904@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904/commits/fd5ea9d5f20bbb79ace51abeb411efb17556a60d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gobject-introspection/default.nix       | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index 42c2b42f948c..5c7ad4bbac7e 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -5,6 +5,10 @@
 , bison
 , meson
 , ninja
+, gtk-doc
+, docbook-xsl-nons
+, docbook_xml_dtd_43
+, docbook_xml_dtd_45
 , pkg-config
 , libffi
 , python3
@@ -26,7 +30,7 @@ stdenv.mkDerivation rec {
 
   # outputs TODO: share/gobject-introspection-1.0/tests is needed during build
   # by pygobject3 (and maybe others), but it's only searched in $out
-  outputs = [ "out" "dev" "man" ];
+  outputs = [ "out" "dev" "devdoc" "man" ];
   outputBin = "dev";
 
   src = fetchurl {
@@ -55,6 +59,10 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    gtk-doc
+    docbook-xsl-nons
+    docbook_xml_dtd_43
+    docbook_xml_dtd_45
   ];
 
   buildInputs = [
@@ -75,6 +83,7 @@ stdenv.mkDerivation rec {
     "--datadir=${placeholder "dev"}/share"
     "-Ddoctool=disabled"
     "-Dcairo=disabled"
+    "-Dgtk_doc=true"
   ];
 
   doCheck = !stdenv.isAarch64;
