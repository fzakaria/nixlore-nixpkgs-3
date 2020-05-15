From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gobject-introspection: move build tools to nativeBuildInputs
Date: Fri, 15 May 2020 19:35:50 +0000
Message-ID: <87904.patch.c9857dee7db3@nixpkgs.nixlore.dev>
In-Reply-To: <87904@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904/commits/c9857dee7db3e77fbcee0eab8626d6b9ba100e25
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gobject-introspection/default.nix   | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index 5c7ad4bbac7e..03b0d1767d9f 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -59,19 +59,22 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    flex
+    bison
     gtk-doc
     docbook-xsl-nons
-    docbook_xml_dtd_43
+    docbook_xml_dtd_43 # FIXME: remove in next release
     docbook_xml_dtd_45
+    python3
+    setupHook # move .gir files
   ];
 
   buildInputs = [
-    flex
-    bison
     python3
-    setupHook /*move .gir*/
-  ] ++ stdenv.lib.optionals stdenv.isDarwin [
-    cctools
+  ];
+
+  checkInputs = stdenv.lib.optionals stdenv.isDarwin [
+    cctools # for otool
   ];
 
   propagatedBuildInputs = [
