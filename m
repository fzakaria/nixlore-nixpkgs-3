From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] relocate nix lib doc making in to a separate lib file
Date: Sat, 15 Jul 2017 03:18:36 +0000
Message-ID: <27394.patch.cc636c5e1db3@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/cc636c5e1db32dbd3c49d5c76323aa16933f45e3
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 164 +-----------------------------------------------
 doc/lib.nix     | 162 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 164 insertions(+), 162 deletions(-)
 create mode 100644 doc/lib.nix

diff --git a/doc/default.nix b/doc/default.nix
index 95bddda63f3a..4d2ae01d73fe 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,170 +1,10 @@
 let
-  rootDir = toString ./..;
-  commitHash = lib.sources.commitIdFromGitRepo ./../.git;
-
-  mkGithubLink = file: line:
-    let
-      filePath = lib.strings.removePrefix "${rootDir}/" file;
-      rootUrl = "https://github.com/NixOS/nixpkgs/blob/";
-      ghUrl = "${rootUrl}${commitHash}/${filePath}#L${toString line}";
-    in "<link xlink:href=\"${ghUrl}\">${filePath}:${toString line}</link>";
-
-  cleanId = lib.strings.replaceChars [ "'" ] [ "-prime" ];
-
   pkgs = import ./.. { };
   lib = pkgs.lib;
   sources = lib.sourceFilesBySuffices ./. [".xml"];
   sources-langs = ./languages-frameworks;
 
-  attrsOnly = attrset: lib.filterAttrs (k: v: builtins.isAttrs v) attrset;
-
-  docbookFromDoc = { name, pos, libgroupname }: {
-        # MUST match lib/doc.nix's mkDoc function signaturex
-        description,
-        examples ? [],
-        params ? [],
-        return ? null
-      }:
-    let
-      exampleDocbook = if examples == [] then ""
-      else let
-        exampleInner = lib.strings.concatMapStrings ({title, body}:
-        ''
-        <para>
-          <example>
-            <title>${title}</title>
-            <programlisting role="nix"><![CDATA[${body}]]></programlisting>
-          </example>
-        </para>
-
-      '') examples;
-      in ''
-        <refsect1 role="examples">
-        <title>Examples</title>
-        ${exampleInner}
-        </refsect1>
-      '';
-
-      type = if return == null then ""
-        else lib.strings.concatMapStringsSep " -> "
-          (param: if builtins.match ".*->.*" param.type == []
-                  then "(${param.type})"
-                  else param.type)
-          (params ++ [return]);
-
-      typeDocbook = if type == "" then ""
-        else ''
-        <literal>${type}</literal>
-        '';
-
-      paramsDocbook = if params == [] then ""
-        else let
-          paramDocbook = lib.concatMapStrings
-            (param:
-              let
-                type = if param.type == ""
-                  then ""
-                  else " <type>${param.type}</type>";
-
-              in ''
-              <varlistentry>
-                <term><parameter>${param.name}</parameter>${type}</term>
-                <listitem>
-                  <para>${param.description}</para>
-                </listitem>
-              </varlistentry>
-            '')
-            params;
-        in ''
-          <refsect1 role="parameters">
-            <title>Parameters</title>
-            <para>
-              <variablelist>
-                ${paramDocbook}
-              </variablelist>
-            </para>
-          </refsect1>
-        '';
-
-      returnDocbook = if return == null then ""
-        else let
-
-        in ''
-          <refsect1 role="returnvalues">
-           <title>Return Values</title>
-           <para>
-             <type>${return.type}</type>
-             ${return.description}
-           </para>
-          </refsect1>
-        '';
-
-    in ''
-      <refentry xml:id="fn-${cleanId libgroupname}-${cleanId name}">
-        <refnamediv>
-          <refname>${name}</refname>
-          <refpurpose>${typeDocbook}</refpurpose>
-        </refnamediv>
-
-        <refsect1>
-          <title></title>
-          <para>${mkGithubLink pos.file pos.line}</para>
-        </refsect1>
-
-        <refsect1 role="description">
-          <title>Description</title>
-          <para>${description}</para>
-        </refsect1>
-
-        ${paramsDocbook}
-
-        ${returnDocbook}
-
-        ${exampleDocbook}
-
-
-      </refentry>
-
-    '';
-
-
-
-  libSetDocFragments = libgroupname: libset: lib.mapAttrsToList
-    (name: value:
-      let
-        pos = builtins.unsafeGetAttrPos name libset;
-      in docbookFromDoc { inherit pos name libgroupname; } value
-    )
-    (if builtins.hasAttr "docs" libset then libset.docs else {});
-
-  libDocFragments = lib.mapAttrsToList
-    (name: value:
-      let
-        docs = (lib.strings.concatStrings (libSetDocFragments name value));
-      in if builtins.stringLength docs == 0
-      then ""
-      else ''
-        <section xml:id="fn-${cleanId name}">
-          <title>${name}</title>
-
-          ${docs}
-        </section>
-      ''
-    )
-    (attrsOnly lib);
-
-  libListDocs = pkgs.writeTextDir "lib-funcs.xml"
-    ''
-      <chapter xmlns="http://docbook.org/ns/docbook"
-        xmlns:xlink="http://www.w3.org/1999/xlink"
-        xml:id="chap-lib-functions">
-
-        <title>Functions reference</title>
-
-        ${lib.concatStringsSep "\n" libDocFragments}
-      </chapter>
-    '';
-
+  lib_docs = pkgs.callPackage ./lib.nix {};
 in
 pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
@@ -204,7 +44,7 @@ pkgs.stdenv.mkDerivation {
   ''
     ln -s '${sources}/'*.xml .
     mkdir ./languages-frameworks
-    cp -s '${libListDocs}'/* ./
+    cp -s '${lib_docs}'/* ./
     cp -s '${sources-langs}'/* ./languages-frameworks
   ''
   + toDocbook {
diff --git a/doc/lib.nix b/doc/lib.nix
new file mode 100644
index 000000000000..80ec4b43dbfa
--- /dev/null
+++ b/doc/lib.nix
@@ -0,0 +1,162 @@
+{ writeTextDir, lib }:
+let
+  rootDir = toString ./..;
+  commitHash = lib.sources.commitIdFromGitRepo ./../.git;
+
+  mkGithubLink = file: line:
+    let
+      filePath = lib.strings.removePrefix "${rootDir}/" file;
+      rootUrl = "https://github.com/NixOS/nixpkgs/blob/";
+      ghUrl = "${rootUrl}${commitHash}/${filePath}#L${toString line}";
+    in "<link xlink:href=\"${ghUrl}\">${filePath}:${toString line}</link>";
+
+  cleanId = lib.strings.replaceChars [ "'" ] [ "-prime" ];
+
+
+  attrsOnly = attrset: lib.filterAttrs (k: v: builtins.isAttrs v) attrset;
+
+  docbookFromDoc = { name, pos, libgroupname }: {
+        # MUST match lib/doc.nix's mkDoc function signaturex
+        description,
+        examples ? [],
+        params ? [],
+        return ? null
+      }:
+    let
+      exampleDocbook = if examples == [] then ""
+      else let
+        exampleInner = lib.strings.concatMapStrings ({title, body}:
+        ''
+        <para>
+          <example>
+            <title>${title}</title>
+            <programlisting role="nix"><![CDATA[${body}]]></programlisting>
+          </example>
+        </para>
+
+      '') examples;
+      in ''
+        <refsect1 role="examples">
+        <title>Examples</title>
+        ${exampleInner}
+        </refsect1>
+      '';
+
+      type = if return == null then ""
+        else lib.strings.concatMapStringsSep " -> "
+          (param: if builtins.match ".*->.*" param.type == []
+                  then "(${param.type})"
+                  else param.type)
+          (params ++ [return]);
+
+      typeDocbook = if type == "" then ""
+        else ''
+        <literal>${type}</literal>
+        '';
+
+      paramsDocbook = if params == [] then ""
+        else let
+          paramDocbook = lib.concatMapStrings
+            (param:
+              let
+                type = if param.type == ""
+                  then ""
+                  else " <type>${param.type}</type>";
+
+              in ''
+              <varlistentry>
+                <term><parameter>${param.name}</parameter>${type}</term>
+                <listitem>
+                  <para>${param.description}</para>
+                </listitem>
+              </varlistentry>
+            '')
+            params;
+        in ''
+          <refsect1 role="parameters">
+            <title>Parameters</title>
+            <para>
+              <variablelist>
+                ${paramDocbook}
+              </variablelist>
+            </para>
+          </refsect1>
+        '';
+
+      returnDocbook = if return == null then ""
+        else let
+
+        in ''
+          <refsect1 role="returnvalues">
+           <title>Return Values</title>
+           <para>
+             <type>${return.type}</type>
+             ${return.description}
+           </para>
+          </refsect1>
+        '';
+
+    in ''
+      <refentry xml:id="fn-${cleanId libgroupname}-${cleanId name}">
+        <refnamediv>
+          <refname>${name}</refname>
+          <refpurpose>${typeDocbook}</refpurpose>
+        </refnamediv>
+
+        <refsect1>
+          <title></title>
+          <para>${mkGithubLink pos.file pos.line}</para>
+        </refsect1>
+
+        <refsect1 role="description">
+          <title>Description</title>
+          <para>${description}</para>
+        </refsect1>
+
+        ${paramsDocbook}
+
+        ${returnDocbook}
+
+        ${exampleDocbook}
+
+
+      </refentry>
+
+    '';
+
+
+
+  libSetDocFragments = libgroupname: libset: lib.mapAttrsToList
+    (name: value:
+      let
+        pos = builtins.unsafeGetAttrPos name libset;
+      in docbookFromDoc { inherit pos name libgroupname; } value
+    )
+    (if builtins.hasAttr "docs" libset then libset.docs else {});
+
+  libDocFragments = lib.mapAttrsToList
+    (name: value:
+      let
+        docs = (lib.strings.concatStrings (libSetDocFragments name value));
+      in if builtins.stringLength docs == 0
+      then ""
+      else ''
+        <section xml:id="fn-${cleanId name}">
+          <title>${name}</title>
+
+          ${docs}
+        </section>
+      ''
+    )
+    (attrsOnly lib);
+in writeTextDir "lib-funcs.xml"
+  ''
+    <chapter xmlns="http://docbook.org/ns/docbook"
+      xmlns:xlink="http://www.w3.org/1999/xlink"
+      xml:id="chap-lib-functions">
+
+      <title>Library Function Reference</title>
+
+      ${lib.concatStringsSep "\n" libDocFragments}
+    </chapter>
+  ''
