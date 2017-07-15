From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] Document return types, use refentry for functions
Date: Sat, 15 Jul 2017 03:18:32 +0000
Message-ID: <27394.patch.a55981270531@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/a559812705313b0f60689b91b385b6c0634cea83
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 82 +++++++++++++++++++++++++++++++++++++++----------
 lib/lists.nix   | 19 ++++++++++--
 2 files changed, 81 insertions(+), 20 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index a15cc85560b7..6a1a42382c2d 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -27,42 +27,90 @@ let
         return ? null
       }:
     let
-      exampleDocbook = lib.strings.concatMapStrings ({title, body}:
+      exampleDocbook = if examples == [] then ""
+      else let
+        exampleInner = lib.strings.concatMapStrings ({title, body}:
         ''
-        <example>
-          <title>${title}</title>
-          <programlisting><![CDATA[${body}]]></programlisting>
-        </example>
+        <para>
+          <example>
+            <title>${title}</title>
+            <programlisting role="nix"><![CDATA[${body}]]></programlisting>
+          </example>
+        </para>
 
       '') examples;
+      in ''
+        <refsect1 role="examples">
+        <title>Examples</title>
+        ${exampleInner}
+        </refsect1>
+      '';
 
       typeDocbook = if type == false then ""
         else ''
-        <subtitle><literal>${type}</literal></subtitle>
+        <literal>${type}</literal>
         '';
 
       paramsDocbook = if params == [] then ""
         else let
           paramDocbook = lib.concatMapStrings
-            (param: ''
-              <listitem>
-                <para><parameter>${param.name}</parameter> <type>${param.type}</type> ${param.description}</para>
-              </listitem>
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
             '')
             params;
-        in "<orderedlist>${paramDocbook}</orderedlist>";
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
 
     in ''
-      <section xml:id="fn-${cleanId libgroupname}-${cleanId name}">
-        <title><methodname>${name}</methodname></title>
-        ${typeDocbook}
-        <para>${mkGithubLink pos.file pos.line}</para>
+      <refentry xml:id="fn-${cleanId libgroupname}-${cleanId name}">
+        <refnamediv>
+          <refname>${name}</refname>
+          <refpurpose>${typeDocbook}</refpurpose>
+        </refnamediv>
+
+        <refsect1 role="description">
+          <title>Description</title>
+          <para>${description}</para>
+        </refsect1>
 
-        <para>${description}</para>
         ${paramsDocbook}
+        <!--<para>${mkGithubLink pos.file pos.line}</para>-->
+        ${returnDocbook}
 
         ${exampleDocbook}
-      </section>
+      </refentry>
 
     '';
 
diff --git a/lib/lists.nix b/lib/lists.nix
index b11cb5739913..5d652c014550 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -43,7 +43,7 @@ rec {
       (mkP "nul" "b" "initial value")
       (mkP "list" "[a]" "")
     ];
-    return = mkP "b" "";
+    return = mkR "b" "";
     examples =[
       { title = "constructing a concat function with foldr";
         body = ''
@@ -214,8 +214,21 @@ rec {
   docs.findSingle = mkDoc {
     description = ''
      Find the sole element in the list matching the specified
-     predicate, returns `default' if no such element exists, or
-     `multiple' if there are multiple matching elements.
+     predicate.
+   '';
+
+   type = "(a -> Bool) -> a -> a -> [a] -> a";
+   params = [
+     (mkP "pred" "a -> Bool" "")
+     (mkP "default" "a" "The default if <parameter>pred</parameter> never returns <literal>true</literal>")
+     (mkP "multiple" "a" "The value if <parameter>pred</parameter> returns <literal>true</literal> multiple times")
+     (mkP "list" "[a]" "The list of values to search with <parameter>pred</parameter>")
+   ];
+   return = mkR "a" ''
+     If <parameter>pred</parameter> matches once, it returns the
+     matching value from the list. If no matching element exists, it
+     returns <parameter>default</parameter>. If there are multiple
+     matching elements, it returns <parameter>multiple</parameter>.
    '';
 
     examples = [
