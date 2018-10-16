From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixpkgs doc: document getOutput
Date: Tue, 16 Oct 2018 01:55:32 +0000
Message-ID: <48497.patch.37ceae1bdd6d@nixpkgs.nixlore.dev>
In-Reply-To: <48497@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497/commits/37ceae1bdd6db2b8802fc4848d04c5f187dfeec9
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library/attrsets.xml | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/doc/functions/library/attrsets.xml b/doc/functions/library/attrsets.xml
index 4a0601082593..1db92e5d4241 100644
--- a/doc/functions/library/attrsets.xml
+++ b/doc/functions/library/attrsets.xml
@@ -1892,6 +1892,64 @@ lib.attrsets.overrideExisting
     returns:
 <programlisting role="output"><![CDATA[
 { a = 1; b = 3; }
+]]></programlisting>
+   </para>
+  </example>
+ </section>
+
+ <section xml:id="function-library-lib.attrsets.getOutput">
+  <title><function>lib.attrsets.getOutput</function></title>
+
+  <subtitle><literal>getOutput :: String -> Derivation -> Path</literal>
+  </subtitle>
+
+  <xi:include href="./locations.xml" xpointer="lib.attrsets.getOutput" />
+
+  <para>
+   Get a package output. If no output is found, fallback to
+   <literal>out</literal> then to the default.
+  </para>
+
+  <variablelist>
+   <varlistentry>
+    <term>
+     <varname>output</varname>
+    </term>
+    <listitem>
+     <para>
+      The name of the package output.
+     </para>
+    </listitem>
+   </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>pkg</varname>
+    </term>
+    <listitem>
+     <para>
+      The derivation to get the path for <varname>output</varname> from.
+     </para>
+    </listitem>
+   </varlistentry>
+  </variablelist>
+
+  <example xml:id="function-library-lib.attrsets.getOutput-example">
+   <title>Getting the dev output</title>
+   <para>
+<programlisting role="context">
+{
+  pkgs.hello = {
+    outputUnspecified = true;
+    dev = "/nix/store/00000000000000000000000000000000-hello-2.10-dev";
+  };
+}
+</programlisting>
+<programlisting role="input"><![CDATA[
+lib.attrsets.getOutput "dev" pkgs.hello
+]]></programlisting>
+    returns:
+<programlisting role="output"><![CDATA[
+"/nix/store/00000000000000000000000000000000-hello-2.10-dev"
 ]]></programlisting>
    </para>
   </example>
