From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] - add setupHooks to populate XML_CATALOG_FILES so that downstream expressions can use the XML DTDs
Date: Mon, 16 Jul 2012 07:30:54 +0000
Message-ID: <51.patch.26bce33a6f36@nixpkgs.nixlore.dev>
In-Reply-To: <51@nixpkgs.nixlore.dev>
References: <51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51/commits/26bce33a6f36b6a9bc6a0a87316394891d34513e
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../schemas/xml-dtd/docbook-ebnf/default.nix    |  1 +
 .../schemas/xml-dtd/docbook-ebnf/setup-hook.sh  | 17 +++++++++++++++++
 .../schemas/xml-dtd/docbook/generic.nix         |  1 +
 .../schemas/xml-dtd/docbook/setup-hook.sh       | 17 +++++++++++++++++
 .../sgml+xml/schemas/xml-dtd/xhtml1/default.nix |  2 ++
 .../schemas/xml-dtd/xhtml1/setup-hook.sh        | 17 +++++++++++++++++
 .../stylesheets/xslt/docbook-xsl/default.nix    |  1 +
 .../stylesheets/xslt/docbook-xsl/setup-hook.sh  | 17 +++++++++++++++++
 8 files changed, 73 insertions(+)
 create mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/setup-hook.sh
 create mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/setup-hook.sh
 create mode 100644 pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/setup-hook.sh
 create mode 100644 pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/setup-hook.sh

diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix
index 5d5a622ba422..0a15e9dbe416 100644
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/default.nix
@@ -5,6 +5,7 @@ assert unzip != null;
 stdenv.mkDerivation {
   name = "docbook-xml-ebnf-1.2b1";
   builder = ./builder.sh;
+  setupHook = ./setup-hook.sh;
   dtd = fetchurl {
     url = http://www.docbook.org/xml/ebnf/1.2b1/dbebnf.dtd;
     md5 = "e50f7d38caf4285965c7a247e026fa7c";
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/setup-hook.sh b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/setup-hook.sh
new file mode 100644
index 000000000000..0dfef06366bb
--- /dev/null
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook-ebnf/setup-hook.sh
@@ -0,0 +1,17 @@
+addDocbookEBNFXMLDTDCatalogs () {
+  for kind in dtd xsl; do
+    if test -d $1/xml/$kind; then
+      for i in $(find $1/xml/$kind -name catalog.xml); do
+        export XML_CATALOG_FILES="$XML_CATALOG_FILES $i"
+      done
+    fi
+  done
+}
+
+# Set up XML_CATALOG_FILES.  An empty initial value prevents
+# xmllint and xsltproc from looking in /etc/xml/catalog.
+
+export XML_CATALOG_FILES
+if test -z "$XML_CATALOG_FILES"; then XML_CATALOG_FILES=" "; fi
+
+envHooks=(${envHooks[@]} addDocbookEBNFXMLDTDCatalogs)
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
index f4ee845b5f19..a323deb19725 100644
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
@@ -4,6 +4,7 @@ assert unzip != null;
 
 stdenv.mkDerivation {
   inherit src name postInstall;
+  setupHook = ./setup-hook.sh;
   builder = ./builder.sh;
   buildInputs = [unzip];
 }
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/setup-hook.sh b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/setup-hook.sh
new file mode 100644
index 000000000000..bdd4dab52a83
--- /dev/null
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/setup-hook.sh
@@ -0,0 +1,17 @@
+addDocbookXMLDTDCatalogs () {
+  for kind in dtd xsl; do
+    if test -d $1/xml/$kind; then
+      for i in $(find $1/xml/$kind -name catalog.xml); do
+        export XML_CATALOG_FILES="$XML_CATALOG_FILES $i"
+      done
+    fi
+  done
+}
+
+# Set up XML_CATALOG_FILES.  An empty initial value prevents
+# xmllint and xsltproc from looking in /etc/xml/catalog.
+
+export XML_CATALOG_FILES
+if test -z "$XML_CATALOG_FILES"; then XML_CATALOG_FILES=" "; fi
+
+envHooks=(${envHooks[@]} addDocbookXMLDTDCatalogs)
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix
index 8e626e3bc524..1fd6699f9939 100644
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation {
       done
     ''; # */
 
+  setupHook = ./setup-hook.sh;
+
   meta = {
     homepage = http://www.w3.org/TR/xhtml1/;
     description = "DTDs for XHTML 1.0, the Extensible HyperText Markup Language";
diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/setup-hook.sh b/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/setup-hook.sh
new file mode 100644
index 000000000000..0deed9afde32
--- /dev/null
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/setup-hook.sh
@@ -0,0 +1,17 @@
+addXHTML1XMLCatalogs () {
+  for kind in dtd xsl; do
+    if test -d $1/xml/$kind; then
+      for i in $(find $1/xml/$kind -name catalog.xml); do
+        export XML_CATALOG_FILES="$XML_CATALOG_FILES $i"
+      done
+    fi
+  done
+}
+
+# Set up XML_CATALOG_FILES.  An empty initial value prevents
+# xmllint and xsltproc from looking in /etc/xml/catalog.
+
+export XML_CATALOG_FILES
+if test -z "$XML_CATALOG_FILES"; then XML_CATALOG_FILES=" "; fi
+
+envHooks=(${envHooks[@]} addXHTML1XMLCatalogs)
diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
index c54d8f304b62..e15ea6ab0eb3 100644
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
@@ -3,6 +3,7 @@
 stdenv.mkDerivation {
   name = "docbook-xsl-1.72.0";
   builder = ./builder.sh;
+  setupHook = ./setup-hook.sh;
   src = fetchurl {
     url = mirror://sourceforge/docbook/docbook-xsl-1.72.0.tar.bz2;
     sha256 = "1cnrfgqz8pc9wnlgqjch2338ad7jki6d4h6b2fhaxn1a2201df5k";
diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/setup-hook.sh b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/setup-hook.sh
new file mode 100644
index 000000000000..8716a61abe5d
--- /dev/null
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/setup-hook.sh
@@ -0,0 +1,17 @@
+addDocbookXSLXMLCatalogs () {
+  for kind in dtd xsl; do
+    if test -d $1/xml/$kind; then
+      for i in $(find $1/xml/$kind -name catalog.xml); do
+        export XML_CATALOG_FILES="$XML_CATALOG_FILES $i"
+      done
+    fi
+  done
+}
+
+# Set up XML_CATALOG_FILES.  An empty initial value prevents
+# xmllint and xsltproc from looking in /etc/xml/catalog.
+
+export XML_CATALOG_FILES
+if test -z "$XML_CATALOG_FILES"; then XML_CATALOG_FILES=" "; fi
+
+envHooks=(${envHooks[@]} addDocbookXSLXMLCatalogs)
