From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] docbook-xsl-nons: split package into by-name
Date: Thu, 24 Dec 2026 15:35:54 +0000
Message-ID: <606956.patch.a9dea7767f59@nixpkgs.nixlore.dev>
In-Reply-To: <606956@nixpkgs.nixlore.dev>
References: <606956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606956/commits/a9dea7767f591672cd182cdb4433f17dc977f0f6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docbook-xsl-ns: split package into by-name

Assisted-by: Gemini 4
---
 .../catalog-legacy-uris.patch                 |  10 ++
 .../fix-man-options-duplication.patch         |  11 ++
 pkgs/by-name/do/docbook-xsl-nons/package.nix  |  91 ++++++++++++
 .../docbook-xsl-ns/catalog-legacy-uris.patch  |  10 ++
 .../fix-man-options-duplication.patch         |  11 ++
 pkgs/by-name/do/docbook-xsl-ns/package.nix    |  91 ++++++++++++
 .../docbook-xsl/catalog-legacy-uris.patch     |  10 --
 .../stylesheets/xslt/docbook-xsl/default.nix  | 130 ------------------
 .../fix-man-options-duplication.patch         |  11 --
 pkgs/top-level/all-packages.nix               |   5 -
 10 files changed, 224 insertions(+), 156 deletions(-)
 create mode 100644 pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch
 create mode 100644 pkgs/by-name/do/docbook-xsl-nons/fix-man-options-duplication.patch
 create mode 100644 pkgs/by-name/do/docbook-xsl-nons/package.nix
 create mode 100644 pkgs/by-name/do/docbook-xsl-ns/catalog-legacy-uris.patch
 create mode 100644 pkgs/by-name/do/docbook-xsl-ns/fix-man-options-duplication.patch
 create mode 100644 pkgs/by-name/do/docbook-xsl-ns/package.nix
 delete mode 100644 pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/catalog-legacy-uris.patch
 delete mode 100644 pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
 delete mode 100644 pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/fix-man-options-duplication.patch

diff --git a/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch b/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch
new file mode 100644
index 000000000000..72922eee96c4
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch
@@ -0,0 +1,10 @@
+--- a/catalog.xml
++++ b/catalog.xml
+@@ -5,4 +5,7 @@
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/current/" rewritePrefix="./"/>
+   <rewriteURI uriStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
++  <!-- legacy URIs -->
++  <rewriteURI uriStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
++  <rewriteSystem systemIdStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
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
index 000000000000..6945a996328f
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsl-nons/package.nix
@@ -0,0 +1,91 @@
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
+let
+  suffix = "-nons";
+  legacySuffix = "";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "docbook-xsl-nons";
+  version = "1.79.2";
+
+  src = fetchurl {
+    url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release/${finalAttrs.version}/docbook-xsl${suffix}-${finalAttrs.version}.tar.bz2";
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
+      inherit legacySuffix suffix;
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
+    dst=$out/share/xml/${finalAttrs.pname}
+    mkdir -p $dst
+    rm -rf RELEASE* README* INSTALL TODO NEWS* BUGS install.sh tools Makefile tests extensions webhelp
+    mv * $dst/
+
+    # Backwards compatibility. Will remove eventually.
+    mkdir -p $out/xml/xsl
+    ln -s $dst $out/xml/xsl/docbook
+
+    # More backwards compatibility
+    ln -s $dst $out/share/xml/docbook-xsl${legacySuffix}
+  '';
+
+  passthru.dbtoepub = writeScriptBin "dbtoepub" ''
+    #!${bash}/bin/bash
+    exec -a dbtoepub ${ruby}/bin/ruby ${finalAttrs.finalPackage}/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub "$@"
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
diff --git a/pkgs/by-name/do/docbook-xsl-ns/catalog-legacy-uris.patch b/pkgs/by-name/do/docbook-xsl-ns/catalog-legacy-uris.patch
new file mode 100644
index 000000000000..72922eee96c4
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsl-ns/catalog-legacy-uris.patch
@@ -0,0 +1,10 @@
+--- a/catalog.xml
++++ b/catalog.xml
+@@ -5,4 +5,7 @@
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/current/" rewritePrefix="./"/>
+   <rewriteURI uriStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
++  <!-- legacy URIs -->
++  <rewriteURI uriStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
++  <rewriteSystem systemIdStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
+ </catalog>
diff --git a/pkgs/by-name/do/docbook-xsl-ns/fix-man-options-duplication.patch b/pkgs/by-name/do/docbook-xsl-ns/fix-man-options-duplication.patch
new file mode 100644
index 000000000000..304d9781e6aa
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsl-ns/fix-man-options-duplication.patch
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
diff --git a/pkgs/by-name/do/docbook-xsl-ns/package.nix b/pkgs/by-name/do/docbook-xsl-ns/package.nix
new file mode 100644
index 000000000000..cbb8d23e18a8
--- /dev/null
+++ b/pkgs/by-name/do/docbook-xsl-ns/package.nix
@@ -0,0 +1,91 @@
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
+let
+  suffix = "";
+  legacySuffix = "-ns";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "docbook-xsl-ns";
+  version = "1.79.2";
+
+  src = fetchurl {
+    url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release/${finalAttrs.version}/docbook-xsl${suffix}-${finalAttrs.version}.tar.bz2";
+    sha256 = "0wd33z41kdsybyx3ay21w6bdlmgpd9kyn3mr5y520lsf8km28r9i";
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
+      inherit legacySuffix suffix;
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
+    dst=$out/share/xml/${finalAttrs.pname}
+    mkdir -p $dst
+    rm -rf RELEASE* README* INSTALL TODO NEWS* BUGS install.sh tools Makefile tests extensions webhelp
+    mv * $dst/
+
+    # Backwards compatibility. Will remove eventually.
+    mkdir -p $out/xml/xsl
+    ln -s $dst $out/xml/xsl/docbook
+
+    # More backwards compatibility
+    ln -s $dst $out/share/xml/docbook-xsl${legacySuffix}
+  '';
+
+  passthru.dbtoepub = writeScriptBin "dbtoepub" ''
+    #!${bash}/bin/bash
+    exec -a dbtoepub ${ruby}/bin/ruby ${finalAttrs.finalPackage}/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub "$@"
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
diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/catalog-legacy-uris.patch b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/catalog-legacy-uris.patch
deleted file mode 100644
index 72922eee96c4..000000000000
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/catalog-legacy-uris.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/catalog.xml
-+++ b/catalog.xml
-@@ -5,4 +5,7 @@
-   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/current/" rewritePrefix="./"/>
-   <rewriteURI uriStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
-   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
-+  <!-- legacy URIs -->
-+  <rewriteURI uriStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
-+  <rewriteSystem systemIdStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
- </catalog>
diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
deleted file mode 100644
index 8bef7e18b0f5..000000000000
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{
-  lib,
-  stdenv,
-  replaceVars,
-  fetchurl,
-  fetchpatch,
-  findXMLCatalogs,
-  writeShellScriptBin,
-  ruby,
-  perl,
-  withManOptDedupPatch ? false,
-}:
-
-let
-
-  common =
-    {
-      pname,
-      sha256,
-      suffix ? "",
-    }:
-    let
-      legacySuffix = lib.optionalString (suffix != "-nons") "-ns";
-      self = stdenv.mkDerivation (finalAttrs: {
-        inherit pname;
-        version = "1.79.2";
-
-        src = fetchurl {
-          url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release%2F${finalAttrs.version}/docbook-xsl${suffix}-${finalAttrs.version}.tar.bz2";
-          inherit sha256;
-        };
-
-        patches = [
-          # Prevent a potential stack overflow
-          # https://github.com/docbook/xslt10-stylesheets/pull/37
-          (fetchpatch {
-            url = "https://src.fedoraproject.org/rpms/docbook-style-xsl/raw/e3ae7a97ed1d185594dd35954e1a02196afb205a/f/docbook-style-xsl-non-recursive-string-subst.patch";
-            sha256 = "0lrjjg5kpwwmbhkxzz6i5zmimb6lsvrrdhzc2qgjmb3r6jnsmii3";
-            stripLen = "1";
-          })
-
-          # Fix reproducibility by respecting generate.consistent.ids in indexes
-          # https://github.com/docbook/xslt10-stylesheets/pull/88
-          # https://sourceforge.net/p/docbook/bugs/1385/
-          (fetchpatch {
-            url = "https://github.com/docbook/xslt10-stylesheets/commit/07631601e6602bc49b8eac3aab9d2b35968d3e7a.patch";
-            sha256 = "0igfhcr6hzcydqsnjsd181h5yl3drjnrwdmxcybr236m8255vkq3";
-            stripLen = "1";
-          })
-
-          # Add legacy sourceforge.net URIs to the catalog
-          (replaceVars ./catalog-legacy-uris.patch {
-            inherit legacySuffix suffix;
-            inherit (finalAttrs) version;
-          })
-        ]
-        ++ lib.optionals withManOptDedupPatch [
-          # Fixes https://github.com/NixOS/nixpkgs/issues/166304
-          # https://github.com/docbook/xslt10-stylesheets/pull/241
-          ./fix-man-options-duplication.patch
-        ];
-
-        propagatedBuildInputs = [ findXMLCatalogs ];
-
-        strictDeps = true;
-
-        dontBuild = true;
-
-        installPhase = ''
-          runHook preInstall
-
-          dst=$out/share/xml/${finalAttrs.pname}
-          mkdir -p $dst
-          rm -rf RELEASE* README* INSTALL TODO NEWS* BUGS install.sh tools Makefile tests extensions webhelp
-          mv * $dst/
-
-          # Backwards compatibility. Will remove eventually.
-          mkdir -p $out/xml/xsl
-          ln -s $dst $out/xml/xsl/docbook
-
-          # More backwards compatibility
-          ln -s $dst $out/share/xml/docbook-xsl${legacySuffix}
-
-          runHook postInstall
-        '';
-
-        preFixup = ''
-          # Don't pull in large dependencies for scripts, but also don't leave them impurely executable
-          # Requires ruby, included in passthru instead
-          chmod a-x $out/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub
-          # Requires perl, included in passthru instead
-          chmod a-x $out/share/xml/${finalAttrs.pname}/fo/pdf2index
-        '';
-
-        passthru = {
-          dbtoepub = writeShellScriptBin "dbtoepub" ''
-            exec -a dbtoepub ${lib.getExe ruby} ${self}/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub "$@"
-          '';
-          pdf2index = writeShellScriptBin "pdf2index" ''
-            exec -a pdf2index ${lib.getExe perl} ${self}/share/xml/${finalAttrs.pname}/fo/pdf2index "$@"
-          '';
-        };
-
-        __structuredAttrs = true;
-
-        meta = {
-          homepage = "https://github.com/docbook/wiki/wiki/DocBookXslStylesheets";
-          description = "XSL stylesheets for transforming DocBook documents into HTML and various other formats";
-          license = lib.licenses.mit;
-          maintainers = [ ];
-          platforms = lib.platforms.all;
-        };
-      });
-    in
-    self;
-
-in
-{
-
-  docbook-xsl-nons = common {
-    pname = "docbook-xsl-nons";
-    suffix = "-nons";
-    sha256 = "00i1hdyxim8jymv2dz68ix3wbs5w6isxm8ijb03qk3vs1g59x2zf";
-  };
-
-  docbook-xsl-ns = common {
-    pname = "docbook-xsl-ns";
-    sha256 = "0wd33z41kdsybyx3ay21w6bdlmgpd9kyn3mr5y520lsf8km28r9i";
-  };
-}
diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/fix-man-options-duplication.patch b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/fix-man-options-duplication.patch
deleted file mode 100644
index 304d9781e6aa..000000000000
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/fix-man-options-duplication.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/manpages/lists.xsl
-+++ b/manpages/lists.xsl
-@@ -110,7 +110,7 @@
-   <xsl:text>.RE&#10;</xsl:text>
- </xsl:template>
- 
--<xsl:template match="d:varlistentry/d:term"/>
-+<xsl:template match="d:varlistentry/d:term" priority="1"/>
- <xsl:template match="d:glossentry/d:glossterm"/>
- 
- <xsl:template match="d:variablelist[ancestor::d:listitem or ancestor::d:step or ancestor::d:glossdef]|
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb15c69780ec..05a247bf0c1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7347,11 +7347,6 @@ with pkgs;
 
   docbook_xml_dtd_45 = callPackage ../data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix { };
 
-  inherit (callPackages ../data/sgml+xml/stylesheets/xslt/docbook-xsl { })
-    docbook-xsl-nons
-    docbook-xsl-ns
-    ;
-
   documentation-highlighter = callPackage ../misc/documentation-highlighter { };
 
   moeli = eduli;
