From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixpkgs docs: document matchAttrs
Date: Tue, 16 Oct 2018 01:55:30 +0000
Message-ID: <48497.patch.9422fa7a5f2a@nixpkgs.nixlore.dev>
In-Reply-To: <48497@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497/commits/9422fa7a5f2ad14813c12d975d41734ddfe8b296
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library/attrsets.xml | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/doc/functions/library/attrsets.xml b/doc/functions/library/attrsets.xml
index 346578180e9f..cf4145dd4343 100644
--- a/doc/functions/library/attrsets.xml
+++ b/doc/functions/library/attrsets.xml
@@ -1748,4 +1748,68 @@ lib.attrsets.recursiveUpdate
    </para>
   </example>
  </section>
+
+ <section xml:id="function-library-lib.attrsets.matchAttrs">
+  <title><function>lib.attrsets.matchAttrs</function></title>
+
+  <subtitle><literal>matchAttrs :: AttrSet -> AttrSet -> Bool</literal>
+  </subtitle>
+
+  <xi:include href="./locations.xml" xpointer="lib.attrsets.matchAttrs" />
+
+  <para>
+   Returns true if the pattern is contained in the set. False otherwise.
+  </para>
+
+  <variablelist>
+   <varlistentry>
+    <term>
+     <varname>pattern</varname>
+    </term>
+    <listitem>
+     <para>
+      The attribute set pattern to look for in <varname>attrs</varname>.
+     </para>
+    </listitem>
+   </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>attrs</varname>
+    </term>
+    <listitem>
+     <para>
+      The attribute set to examine for the pattern.
+     </para>
+    </listitem>
+   </varlistentry>
+  </variablelist>
+
+  <example xml:id="function-library-lib.attrsets.matchAttrs-example-matching-pattern-shallow">
+   <title>Matching a simple attribute set</title>
+   <para>
+<programlisting role="input">
+lib.attrsets.matchAttrs
+  { cpu = {}; }
+  { cpu = { bits = 64; }; }
+</programlisting>
+    returns:
+<programlisting role="output">
+  true
+</programlisting>
+   </para>
+  </example>
+
+  <example xml:id="function-library-lib.attrsets.matchAttrs-example-matching-pattern-deep">
+   <title>Matching a deeper attribute set</title>
+   <para>
+<programlisting role="input"><![CDATA[
+lib.attrsets.matchAttrs
+  { host = { cpu = {}; }; }
+  { host = { cpu = { bits = 64; }; }; }
+]]></programlisting>
+    returns
+<programlisting role="output">true</programlisting>
+   </para>
+  </example>
+ </section>
 </section>
