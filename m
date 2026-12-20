From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] docbook-xsl-nons: split package into by-name, hardcode finalAttrs.pname, only use @version@ in replaceVars
Date: Sun, 20 Dec 2026 18:43:24 +0000
Message-ID: <605159.patch.48fee168f5a5@nixpkgs.nixlore.dev>
In-Reply-To: <605159@nixpkgs.nixlore.dev>
References: <605159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605159/commits/48fee168f5a52350233136caac18c52f69e5c198
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../catalog-legacy-uris.patch                 | 10 +++
 .../fix-man-options-duplication.patch         | 11 +++
 pkgs/by-name/do/docbook-xsl-nons/package.nix  | 86 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 4 files changed, 107 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch
 create mode 100644 pkgs/by-name/do/docbook-xsl-nons/fix-man-options-duplication.patch
 create mode 100644 pkgs/by-name/do/docbook-xsl-nons/package.nix

diff --git a/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch b/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch
new file mode 100644
index 000000000000..7e7676aa12f0
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch
@@ -0,0 +1,10 @@
+--- a/catalog.xml
++++ b/catalog.xml
+@@ -5,4 +5,7 @@
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl-nons/current/" rewritePrefix="./"/>
+   <rewriteURI uriStartString="http://cdn.docbook.org/release/xsl-nons/@version@/" rewritePrefix="./"/>
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl-nons/@version@/" rewritePrefix="./"/>
++  <!-- legacy URIs -->
++  <rewriteURI uriStartString="http://docbook.sourceforge.net/release/xsl/current/" rewritePrefix="./"/>
++  <rewriteSystem systemIdStartString="http://docbook.sourceforge.net/release/xsl/current/" rewritePrefix="./"/>
+ </catalog>
diff --git a/pkgs/by-name/do/docbook-xsl-nons/fix-man-options-duplication.patch b/pkgs/by-name/do/docbook-xsl-nons/fix-man-options-duplication.patch
new file mode 100644
index 000000000000..304d9781e6aa
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsl-nons/fix-man-options-duplication.patch
@@ -0,0 +1,11 @@
+--- a/manpages/lists.xsl
++++ b/manpages/lists.xsl
+@@ -110,7 +110,7 @@
+   <xsl:text>.RE&#10;</xsl:text>
+ </xsl:template>
+ 
+-<xsl:template match="d:varlistentry/d:term"/>
++<xsl:template match="d:varlistentry/d:term" priority="1"/>
+ <xsl:template match="d:glossentry/d:glossterm"/>
+ 
+ <xsl:template match="d:variablelist[ancestor::d:listitem or ancestor::d:step or ancestor::d:glossdef]|
diff --git a/pkgs/by-name/do/docbook-xsl-nons/package.nix b/pkgs/by-name/do/docbook-xsl-nons/package.nix
new file mode 100644
index 000000000000..bbc6f6f18389
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsl-nons/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  replaceVars,
+  fetchurl,
+  fetchpatch,
+  findXMLCatalogs,
+  writeScriptBin,
+  ruby,
+  bash,
+  withManOptDedupPatch ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "docbook-xsl-nons";
+  version = "1.79.2";
+
+  src = fetchurl {
+    url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release%2F${finalAttrs.version}/docbook-xsl-nons-${finalAttrs.version}.tar.bz2";
+    sha256 = "00i1hdyxim8jymv2dz68ix3wbs5w6isxm8ijb03qk3vs1g59x2zf";
+  };
+
+  patches = [
+    # Prevent a potential stack overflow
+    # https://github.com/docbook/xslt10-stylesheets/pull/37
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/docbook-style-xsl/raw/e3ae7a97ed1d185594dd35954e1a02196afb205a/f/docbook-style-xsl-non-recursive-string-subst.patch";
+      sha256 = "0lrjjg5kpwwmbhkxzz6i5zmimb6lsvrrdhzc2qgjmb3r6jnsmii3";
+      stripLen = "1";
+    })
+
+    # Fix reproducibility by respecting generate.consistent.ids in indexes
+    # https://github.com/docbook/xslt10-stylesheets/pull/88
+    # https://sourceforge.net/p/docbook/bugs/1385/
+    (fetchpatch {
+      url = "https://github.com/docbook/xslt10-stylesheets/commit/07631601e6602bc49b8eac3aab9d2b35968d3e7a.patch";
+      sha256 = "0igfhcr6hzcydqsnjsd181h5yl3drjnrwdmxcybr236m8255vkq3";
+      stripLen = "1";
+    })
+
+    # Add legacy sourceforge.net URIs to the catalog
+    (replaceVars ./catalog-legacy-uris.patch {
+      inherit (finalAttrs) version;
+    })
+  ]
+  ++ lib.optionals withManOptDedupPatch [
+    # Fixes https://github.com/NixOS/nixpkgs/issues/166304
+    # https://github.com/docbook/xslt10-stylesheets/pull/241
+    ./fix-man-options-duplication.patch
+  ];
+
+  propagatedBuildInputs = [ findXMLCatalogs ];
+
+  strictDeps = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    dst=$out/share/xml/docbook-xsl-nons
+    mkdir -p $dst
+    rm -rf RELEASE* README* INSTALL TODO NEWS* BUGS install.sh tools Makefile tests extensions webhelp
+    mv * $dst/
+
+    # Backwards compatibility. Will remove eventually.
+    mkdir -p $out/xml/xsl
+    ln -s $dst $out/xml/xsl/docbook
+
+    # More backwards compatibility
+    ln -s $dst $out/share/xml/docbook-xsl
+  '';
+
+  passthru.dbtoepub = writeScriptBin "dbtoepub" ''
+    #!${bash}/bin/bash
+    exec -a dbtoepub ${ruby}/bin/ruby ${finalAttrs.finalPackage}/share/xml/docbook-xsl-nons/epub/bin/dbtoepub "$@"
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/docbook/wiki/wiki/DocBookXslStylesheets";
+    description = "XSL stylesheets for transforming DocBook documents into HTML and various other formats";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41539452de06..37035f2f9341 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7354,7 +7354,6 @@ with pkgs;
   docbook_xml_dtd_45 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix { };
 
   inherit (callPackages ../data/sgml+xml/stylesheets/xslt/docbook-xsl { })
-    docbook-xsl-nons
     docbook-xsl-ns
     ;
 
