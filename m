From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:57 +0000
Message-ID: <72244.patch.95a9d39eda75@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/95a9d39eda759e413523e08640f3cada3d8446e9
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library/asserts.org |  47 +++++++++++++
 doc/functions/library/asserts.xml | 112 ------------------------------
 2 files changed, 47 insertions(+), 112 deletions(-)
 create mode 100644 doc/functions/library/asserts.org
 delete mode 100644 doc/functions/library/asserts.xml

diff --git a/doc/functions/library/asserts.org b/doc/functions/library/asserts.org
new file mode 100644
index 000000000000..40cdefbb762e
--- /dev/null
+++ b/doc/functions/library/asserts.org
@@ -0,0 +1,47 @@
+* Assert functions
+  :PROPERTIES:
+  :CUSTOM_ID: sec-functions-library-asserts
+  :END:
+
+** =lib.asserts.assertMsg=
+   :PROPERTIES:
+   :CUSTOM_ID: function-library-lib.asserts.assertMsg
+   :END:
+
+Print a trace message if =pred= is false.
+
+Intended to be used to augment asserts with helpful error messages.
+
+- =pred= :: Condition under which the =msg= should /not/ be printed.
+
+- =msg= :: Message to print.
+
+#+BEGIN_EXAMPLE
+  assert lib.asserts.assertMsg ("foo" == "bar") "foo is not bar, silly"
+  stderr> trace: foo is not bar, silly
+  stderr> assert failed
+#+END_EXAMPLE
+
+** =lib.asserts.assertOneOf=
+   :PROPERTIES:
+   :CUSTOM_ID: function-library-lib.asserts.assertOneOf
+   :END:
+
+Specialized =asserts.assertMsg= for checking if =val= is one of the
+elements of =xs=. Useful for checking enums.
+
+- =name= :: The name of the variable the user entered =val= into, for
+  inclusion in the error message.
+
+- =val= :: The value of what the user provided, to be compared against
+  the values in =xs=.
+
+- =xs= :: The list of valid values.
+
+#+BEGIN_EXAMPLE
+  let sslLibrary = "bearssl";
+  in lib.asserts.assertOneOf "sslLibrary" sslLibrary [ "openssl" "bearssl" ];
+  => false
+  stderr> trace: sslLibrary must be one of "openssl", "libressl", but is: "bearssl"
+          
+#+END_EXAMPLE
diff --git a/doc/functions/library/asserts.xml b/doc/functions/library/asserts.xml
deleted file mode 100644
index 10891039e869..000000000000
--- a/doc/functions/library/asserts.xml
+++ /dev/null
@@ -1,112 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="sec-functions-library-asserts">
- <title>Assert functions</title>
-
- <section xml:id="function-library-lib.asserts.assertMsg">
-  <title><function>lib.asserts.assertMsg</function></title>
-
-  <subtitle><literal>assertMsg :: Bool -> String -> Bool</literal>
-  </subtitle>
-
-  <xi:include href="./locations.xml" xpointer="lib.asserts.assertMsg" />
-
-  <para>
-   Print a trace message if <literal>pred</literal> is false.
-  </para>
-
-  <para>
-   Intended to be used to augment asserts with helpful error messages.
-  </para>
-
-  <variablelist>
-   <varlistentry>
-    <term>
-     <varname>pred</varname>
-    </term>
-    <listitem>
-     <para>
-      Condition under which the <varname>msg</varname> should <emphasis>not</emphasis> be printed.
-     </para>
-    </listitem>
-   </varlistentry>
-   <varlistentry>
-    <term>
-     <varname>msg</varname>
-    </term>
-    <listitem>
-     <para>
-      Message to print.
-     </para>
-    </listitem>
-   </varlistentry>
-  </variablelist>
-
-  <example xml:id="function-library-lib.asserts.assertMsg-example-false">
-   <title>Printing when the predicate is false</title>
-<programlisting><![CDATA[
-assert lib.asserts.assertMsg ("foo" == "bar") "foo is not bar, silly"
-stderr> trace: foo is not bar, silly
-stderr> assert failed
-]]></programlisting>
-  </example>
- </section>
-
- <section xml:id="function-library-lib.asserts.assertOneOf">
-  <title><function>lib.asserts.assertOneOf</function></title>
-
-  <subtitle><literal>assertOneOf :: String -> String ->
-      StringList -> Bool</literal>
-  </subtitle>
-
-  <xi:include href="./locations.xml" xpointer="lib.asserts.assertOneOf" />
-
-  <para>
-   Specialized <function>asserts.assertMsg</function> for checking if <varname>val</varname> is one of the elements of <varname>xs</varname>. Useful for checking enums.
-  </para>
-
-  <variablelist>
-   <varlistentry>
-    <term>
-     <varname>name</varname>
-    </term>
-    <listitem>
-     <para>
-      The name of the variable the user entered <varname>val</varname> into, for inclusion in the error message.
-     </para>
-    </listitem>
-   </varlistentry>
-   <varlistentry>
-    <term>
-     <varname>val</varname>
-    </term>
-    <listitem>
-     <para>
-      The value of what the user provided, to be compared against the values in <varname>xs</varname>.
-     </para>
-    </listitem>
-   </varlistentry>
-   <varlistentry>
-    <term>
-     <varname>xs</varname>
-    </term>
-    <listitem>
-     <para>
-      The list of valid values.
-     </para>
-    </listitem>
-   </varlistentry>
-  </variablelist>
-
-  <example xml:id="function-library-lib.asserts.assertOneOf-example">
-   <title>Ensuring a user provided a possible value</title>
-<programlisting><![CDATA[
-let sslLibrary = "bearssl";
-in lib.asserts.assertOneOf "sslLibrary" sslLibrary [ "openssl" "bearssl" ];
-=> false
-stderr> trace: sslLibrary must be one of "openssl", "libressl", but is: "bearssl"
-        ]]></programlisting>
-  </example>
- </section>
-</section>
