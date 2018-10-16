From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] a few more attrset functions
Date: Tue, 16 Oct 2018 01:55:35 +0000
Message-ID: <48497.patch.3dd592e323a3@nixpkgs.nixlore.dev>
In-Reply-To: <48497@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497/commits/3dd592e323a3adc313278386f44e88f4dd82e942
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library/attrsets.xml | 77 ++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/doc/functions/library/attrsets.xml b/doc/functions/library/attrsets.xml
index 20d507644af4..955bba4ffd05 100644
--- a/doc/functions/library/attrsets.xml
+++ b/doc/functions/library/attrsets.xml
@@ -2098,4 +2098,81 @@ lib.attrsets.getDev pkgs.hello
    </para>
   </example>
  </section>
+
+ <section xml:id="function-library-lib.attrsets.chooseDevOutputs">
+  <title><function>lib.attrsets.chooseDevOutputs</function></title>
+
+  <subtitle><literal>chooseDevOutputs :: [ Derivation ] -> [ Path ]</literal>
+  </subtitle>
+
+  <xi:include href="./locations.xml" xpointer="lib.attrsets.chooseDevOutputs" />
+
+  <para>
+   Get the <literal>dev</literal> output for a list of derivations.
+  </para>
+
+  <variablelist>
+   <varlistentry>
+    <term>
+     <varname>pkgs</varname>
+    </term>
+    <listitem>
+     <para>
+       A list of derivation to get the <literal>dev</literal> output
+       path from.
+     </para>
+    </listitem>
+   </varlistentry>
+  </variablelist>
+
+  <example xml:id="function-library-lib.attrsets.chooseDevOutputs-example">
+   <title>Getting the dev output</title>
+   <para>
+<programlisting role="context">
+{
+  pkgs.hello = {
+    outputUnspecified = true;
+    dev = "/nix/store/00000000000000000000000000000000-hello-2.10-dev";
+  };
+  pkgs.bash = {
+    outputUnspecified = true;
+    dev = "/nix/store/00000000000000000000000000000000-bash-4.4.0-dev";
+  };
+}
+</programlisting>
+<programlisting role="input"><![CDATA[
+lib.attrsets.chooseDevOutputs [ pkgs.hello pkgs.bash ]
+]]></programlisting>
+    returns:
+<programlisting role="output"><![CDATA[
+[
+  "/nix/store/00000000000000000000000000000000-hello-2.10-dev"
+  "/nix/store/00000000000000000000000000000000-bash-4.4.0-dev"
+]
+]]></programlisting>
+   </para>
+  </example>
+ </section>
+
+ <section xml:id="function-library-lib.attrsets.zipWithNames">
+  <title><function>lib.attrsets.zipWithNames</function></title>
+
+  <xi:include href="./locations.xml" xpointer="lib.attrsets.zipWithNames" />
+
+  <para>
+   Deprecated, see
+   <xref linkend="function-library-lib.attrsets.zipAttrsWithNames" />.
+  </para>
+ </section>
+
+ <section xml:id="function-library-lib.attrsets.zip">
+  <title><function>lib.attrsets.zip</function></title>
+
+  <xi:include href="./locations.xml" xpointer="lib.attrsets.zip" />
+
+  <para>
+   Deprecated, see
+   <xref linkend="function-library-lib.attrsets.zipAttrsWith" />.
+  </para>
+ </section>
 </section>
