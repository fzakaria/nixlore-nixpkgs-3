From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:07 +0000
Message-ID: <72244.patch.95b3717ad838@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/95b3717ad8387e5251fe02cbefe691694a340a8d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/java.org | 76 +++++++++++++++++++++++++++++++
 doc/languages-frameworks/java.xml | 63 -------------------------
 2 files changed, 76 insertions(+), 63 deletions(-)
 create mode 100644 doc/languages-frameworks/java.org
 delete mode 100644 doc/languages-frameworks/java.xml

diff --git a/doc/languages-frameworks/java.org b/doc/languages-frameworks/java.org
new file mode 100644
index 000000000000..25c3823bfa99
--- /dev/null
+++ b/doc/languages-frameworks/java.org
@@ -0,0 +1,76 @@
+* Java
+  :PROPERTIES:
+  :CUSTOM_ID: sec-language-java
+  :END:
+
+Ant-based Java packages are typically built from source as follows:
+
+#+BEGIN_EXAMPLE
+  stdenv.mkDerivation {
+    name = "...";
+    src = fetchurl { ... };
+
+    nativeBuildInputs = [ jdk ant ];
+
+    buildPhase = "ant";
+  }
+#+END_EXAMPLE
+
+Note that =jdk= is an alias for the OpenJDK (self-built where available,
+or pre-built via Zulu). Platforms with OpenJDK not (yet) in Nixpkgs
+(=Aarch32=, =Aarch64=) point to the (unfree) =oraclejdk=.
+
+JAR files that are intended to be used by other packages should be
+installed in =$out/share/java=. JDKs have a stdenv setup hook that add
+any JARs in the =share/java= directories of the build inputs to the
+CLASSPATH environment variable. For instance, if the package =libfoo=
+installs a JAR named =foo.jar= in its =share/java= directory, and
+another package declares the attribute
+
+#+BEGIN_EXAMPLE
+  buildInputs = [ libfoo ];
+  nativeBuildInputs = [ jdk ];
+#+END_EXAMPLE
+
+then CLASSPATH will be set to
+=/nix/store/...-libfoo/share/java/foo.jar=.
+
+Private JARs should be installed in a location like
+=$out/share/package-name=.
+
+If your Java package provides a program, you need to generate a wrapper
+script to run it using the OpenJRE. You can use =makeWrapper= for this:
+
+#+BEGIN_EXAMPLE
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase =
+    ''
+      mkdir -p $out/bin
+      makeWrapper ${jre}/bin/java $out/bin/foo \
+        --add-flags "-cp $out/share/java/foo.jar org.foo.Main"
+    '';
+#+END_EXAMPLE
+
+Note the use of =jre=, which is the part of the OpenJDK package that
+contains the Java Runtime Environment. By using =${jre}/bin/java=
+instead of =${jdk}/bin/java=, you prevent your package from depending on
+the JDK at runtime.
+
+Note all JDKs passthru =home=, so if your application requires
+environment variables like JAVA_HOME being set, that can be done in a
+generic fashion with the =--set= argument of =makeWrapper=:
+
+#+BEGIN_EXAMPLE
+  --set JAVA_HOME ${jdk.home}
+#+END_EXAMPLE
+
+It is possible to use a different Java compiler than =javac= from the
+OpenJDK. For instance, to use the GNU Java Compiler:
+
+#+BEGIN_EXAMPLE
+  nativeBuildInputs = [ gcj ant ];
+#+END_EXAMPLE
+
+Here, Ant will automatically use =gij= (the GNU Java Runtime) instead of
+the OpenJRE.
diff --git a/doc/languages-frameworks/java.xml b/doc/languages-frameworks/java.xml
deleted file mode 100644
index bf0fc4883922..000000000000
--- a/doc/languages-frameworks/java.xml
+++ /dev/null
@@ -1,63 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-language-java">
- <title>Java</title>
-
- <para>
-  Ant-based Java packages are typically built from source as follows:
-<programlisting>
-stdenv.mkDerivation {
-  name = "...";
-  src = fetchurl { ... };
-
-  nativeBuildInputs = [ jdk ant ];
-
-  buildPhase = "ant";
-}
-</programlisting>
-  Note that <varname>jdk</varname> is an alias for the OpenJDK (self-built where available, or pre-built via Zulu). Platforms with OpenJDK not (yet) in Nixpkgs (<literal>Aarch32</literal>, <literal>Aarch64</literal>) point to the (unfree) <literal>oraclejdk</literal>.
- </para>
-
- <para>
-  JAR files that are intended to be used by other packages should be installed in <filename>$out/share/java</filename>. JDKs have a stdenv setup hook that add any JARs in the <filename>share/java</filename> directories of the build inputs to the <envar>CLASSPATH</envar> environment variable. For instance, if the package <literal>libfoo</literal> installs a JAR named <filename>foo.jar</filename> in its <filename>share/java</filename> directory, and another package declares the attribute
-<programlisting>
-buildInputs = [ libfoo ];
-nativeBuildInputs = [ jdk ];
-</programlisting>
-  then <envar>CLASSPATH</envar> will be set to <filename>/nix/store/...-libfoo/share/java/foo.jar</filename>.
- </para>
-
- <para>
-  Private JARs should be installed in a location like <filename>$out/share/<replaceable>package-name</replaceable></filename>.
- </para>
-
- <para>
-  If your Java package provides a program, you need to generate a wrapper script to run it using the OpenJRE. You can use <literal>makeWrapper</literal> for this:
-<programlisting>
-nativeBuildInputs = [ makeWrapper ];
-
-installPhase =
-  ''
-    mkdir -p $out/bin
-    makeWrapper ${jre}/bin/java $out/bin/foo \
-      --add-flags "-cp $out/share/java/foo.jar org.foo.Main"
-  '';
-</programlisting>
-  Note the use of <literal>jre</literal>, which is the part of the OpenJDK package that contains the Java Runtime Environment. By using <literal>${jre}/bin/java</literal> instead of <literal>${jdk}/bin/java</literal>, you prevent your package from depending on the JDK at runtime.
- </para>
-
- <para>
-  Note all JDKs passthru <literal>home</literal>, so if your application requires environment variables like <envar>JAVA_HOME</envar> being set, that can be done in a generic fashion with the <literal>--set</literal> argument of <literal>makeWrapper</literal>:
-<programlisting>
---set JAVA_HOME ${jdk.home}
-</programlisting>
- </para>
-
- <para>
-  It is possible to use a different Java compiler than <command>javac</command> from the OpenJDK. For instance, to use the GNU Java Compiler:
-<programlisting>
-nativeBuildInputs = [ gcj ant ];
-</programlisting>
-  Here, Ant will automatically use <command>gij</command> (the GNU Java Runtime) instead of the OpenJRE.
- </para>
-</section>
