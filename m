From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:55 +0000
Message-ID: <72244.patch.9aadbc3ad020@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/9aadbc3ad02031e83e00f012ca0b9f797cdab009
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/generators.org | 76 ++++++++++++++++++++++++++++++++++++
 doc/functions/generators.xml | 74 -----------------------------------
 2 files changed, 76 insertions(+), 74 deletions(-)
 create mode 100644 doc/functions/generators.org
 delete mode 100644 doc/functions/generators.xml

diff --git a/doc/functions/generators.org b/doc/functions/generators.org
new file mode 100644
index 000000000000..fcf2308a7c45
--- /dev/null
+++ b/doc/functions/generators.org
@@ -0,0 +1,76 @@
+* Generators
+  :PROPERTIES:
+  :CUSTOM_ID: sec-generators
+  :END:
+
+Generators are functions that create file formats from nix data
+structures, e. g. for configuration files. There are generators
+available for: =INI=, =JSON= and =YAML=
+
+All generators follow a similar call interface:
+=generatorName configFunctions data=, where =configFunctions= is an
+attrset of user-defined functions that format nested parts of the
+content. They each have common defaults, so often they do not need to be
+set manually. An example is
+=mkSectionName ? (name: libStr.escape [ "[" "]" ] name)= from the =INI=
+generator. It receives the name of a section and sanitizes it. The
+default =mkSectionName= escapes =[= and =]= with a backslash.
+
+Generators can be fine-tuned to produce exactly the file format required
+by your application/service. One example is an INI-file format which
+uses =: = as separator, the strings ="yes"=/="no"= as boolean values and
+requires all string values to be quoted:
+
+#+BEGIN_EXAMPLE
+  with lib;
+  let
+    customToINI = generators.toINI {
+      # specifies how to format a key/value pair
+      mkKeyValue = generators.mkKeyValueDefault {
+        # specifies the generated string for a subset of nix values
+        mkValueString = v:
+               if v == true then ''"yes"''
+          else if v == false then ''"no"''
+          else if isString v then ''"${v}"''
+          # and delegats all other values to the default generator
+          else generators.mkValueStringDefault {} v;
+      } ":";
+    };
+
+  # the INI file can now be given as plain old nix values
+  in customToINI {
+    main = {
+      pushinfo = true;
+      autopush = false;
+      host = "localhost";
+      port = 42;
+    };
+    mergetool = {
+      merge = "diff3";
+    };
+  }
+#+END_EXAMPLE
+
+This will produce the following INI file as nix string:
+
+#+BEGIN_EXAMPLE
+  [main]
+  autopush:"no"
+  host:"localhost"
+  port:42
+  pushinfo:"yes"
+  str\:ange:"very::strange"
+
+  [mergetool]
+  merge:"diff3"
+#+END_EXAMPLE
+
+#+BEGIN_QUOTE
+  *Note*
+
+  Nix store paths can be converted to strings by enclosing a derivation
+  attribute like so: ="${drv}"=.
+#+END_QUOTE
+
+Detailed documentation for each generator can be found in
+=lib/generators.nix=.
diff --git a/doc/functions/generators.xml b/doc/functions/generators.xml
deleted file mode 100644
index 9ce1f85eb173..000000000000
--- a/doc/functions/generators.xml
+++ /dev/null
@@ -1,74 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="sec-generators">
- <title>Generators</title>
-
- <para>
-  Generators are functions that create file formats from nix data structures, e. g. for configuration files. There are generators available for: <literal>INI</literal>, <literal>JSON</literal> and <literal>YAML</literal>
- </para>
-
- <para>
-  All generators follow a similar call interface: <code>generatorName configFunctions data</code>, where <literal>configFunctions</literal> is an attrset of user-defined functions that format nested parts of the content. They each have common defaults, so often they do not need to be set manually. An example is <code>mkSectionName ? (name: libStr.escape [ "[" "]" ] name)</code> from the <literal>INI</literal> generator. It receives the name of a section and sanitizes it. The default <literal>mkSectionName</literal> escapes <literal>[</literal> and <literal>]</literal> with a backslash.
- </para>
-
- <para>
-  Generators can be fine-tuned to produce exactly the file format required by your application/service. One example is an INI-file format which uses <literal>: </literal> as separator, the strings <literal>"yes"</literal>/<literal>"no"</literal> as boolean values and requires all string values to be quoted:
- </para>
-
-<programlisting>
-with lib;
-let
-  customToINI = generators.toINI {
-    # specifies how to format a key/value pair
-    mkKeyValue = generators.mkKeyValueDefault {
-      # specifies the generated string for a subset of nix values
-      mkValueString = v:
-             if v == true then ''"yes"''
-        else if v == false then ''"no"''
-        else if isString v then ''"${v}"''
-        # and delegats all other values to the default generator
-        else generators.mkValueStringDefault {} v;
-    } ":";
-  };
-
-# the INI file can now be given as plain old nix values
-in customToINI {
-  main = {
-    pushinfo = true;
-    autopush = false;
-    host = "localhost";
-    port = 42;
-  };
-  mergetool = {
-    merge = "diff3";
-  };
-}
-</programlisting>
-
- <para>
-  This will produce the following INI file as nix string:
- </para>
-
-<programlisting>
-[main]
-autopush:"no"
-host:"localhost"
-port:42
-pushinfo:"yes"
-str\:ange:"very::strange"
-
-[mergetool]
-merge:"diff3"
-</programlisting>
-
- <note>
-  <para>
-   Nix store paths can be converted to strings by enclosing a derivation attribute like so: <code>"${drv}"</code>.
-  </para>
- </note>
-
- <para>
-  Detailed documentation for each generator can be found in <literal>lib/generators.nix</literal>.
- </para>
-</section>
