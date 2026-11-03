From: "Andre (Kay)" <kaayzouee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antlr3_5: make code generation reproducible
Date: Tue, 03 Nov 2026 16:21:59 +0000
Message-ID: <582738.patch.a001b507053c@nixpkgs.nixlore.dev>
In-Reply-To: <582738@nixpkgs.nixlore.dev>
References: <582738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738/commits/a001b507053ca109fa2bbcfded52d50ae35776f0
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Normalize generated timestamps and preserve rule, rewrite and
 exception ordering.
- Recompile affected Java classes and update the complete JAR
  deterministically.
- Add regression tests for grammar generation, output consistency
  and Java 5 bytecode compatibility.

Assisted-by: GPT-6 (used for making regression tests).
---
 pkgs/by-name/an/antlr3_5/package.nix          | 109 +++++++++++++++++-
 .../an/antlr3_5/reproducible-codegen.patch    |  33 ++++++
 pkgs/by-name/an/antlr3_5/tests/M.g            |   4 +
 .../by-name/an/antlr3_5/tests/NestedRewrite.g |   4 +
 pkgs/by-name/an/antlr3_5/tests/Rewrite.g      |   5 +
 pkgs/by-name/an/antlr3_5/tests/S.g            |   3 +
 pkgs/by-name/an/antlr3_5/tests/Smoke.java     |   8 ++
 pkgs/by-name/an/antlr3_5/tests/T.g            |   3 +
 pkgs/by-name/an/antlr3_5/tests/ThrowsOrder.g  |   4 +
 9 files changed, 167 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/an/antlr3_5/reproducible-codegen.patch
 create mode 100644 pkgs/by-name/an/antlr3_5/tests/M.g
 create mode 100644 pkgs/by-name/an/antlr3_5/tests/NestedRewrite.g
 create mode 100644 pkgs/by-name/an/antlr3_5/tests/Rewrite.g
 create mode 100644 pkgs/by-name/an/antlr3_5/tests/S.g
 create mode 100644 pkgs/by-name/an/antlr3_5/tests/Smoke.java
 create mode 100644 pkgs/by-name/an/antlr3_5/tests/T.g
 create mode 100644 pkgs/by-name/an/antlr3_5/tests/ThrowsOrder.g

diff --git a/pkgs/by-name/an/antlr3_5/package.nix b/pkgs/by-name/an/antlr3_5/package.nix
index 678910f093ab..8f3aef31e923 100644
--- a/pkgs/by-name/an/antlr3_5/package.nix
+++ b/pkgs/by-name/an/antlr3_5/package.nix
@@ -4,16 +4,25 @@
   fetchpatch,
   fetchurl,
   fetchFromGitHub,
+  jdk,
+  jdk8,
   jre,
+  runCommand,
+  temurin-bin-8,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "antlr";
   version = "3.5.2";
   jar = fetchurl {
-    url = "https://www.antlr3.org/download/antlr-${version}-complete.jar";
+    url = "https://www.antlr3.org/download/antlr-${finalAttrs.version}-complete.jar";
     sha256 = "0srjwxipwsfzmpi0v32d1l5lzk9gi5in8ayg33sq8wyp8ygnbji6";
   };
+  antlrSources = fetchurl {
+    url = "https://repo1.maven.org/maven2/org/antlr/antlr/${finalAttrs.version}/antlr-${finalAttrs.version}-sources.jar";
+    hash = "sha256-4o3u9At0BAH31wdd4k/5VFG916m6zj6YoTib/YoVTTQ=";
+  };
+
   src = fetchFromGitHub {
     owner = "antlr";
     repo = "antlr3";
@@ -28,18 +37,103 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  legacyJdk =
+    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64 then temurin-bin-8 else jdk8;
+  nativeBuildInputs = [
+    jdk
+    finalAttrs.legacyJdk
+  ];
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p java-src classes
+    (cd java-src; ${jdk}/bin/jar xf ${finalAttrs.antlrSources})
+
+    # Normalize CRLF to LF.
+    sed -i 's/\r$//' \
+      java-src/org/antlr/Tool.java \
+      java-src/org/antlr/tool/CompositeGrammar.java \
+      java-src/org/antlr/tool/Rule.java \
+      java-src/org/antlr/grammar/v3/DefineGrammarItemsWalker.java
+
+    patch -l -p1 -d java-src < ${./reproducible-codegen.patch}
+
+    ${finalAttrs.legacyJdk}/bin/javac -source 1.5 -target 1.5 -Xlint:-options \
+      -cp "${finalAttrs.jar}" \
+      -d classes \
+      java-src/org/antlr/Tool.java \
+      java-src/org/antlr/tool/CompositeGrammar.java \
+      java-src/org/antlr/tool/Rule.java \
+      java-src/org/antlr/grammar/v3/DefineGrammarItemsWalker.java
+
+    cp "${finalAttrs.jar}" "antlr-${finalAttrs.version}-complete.jar"
+    (cd classes; find org -type f -name '*.class' | LC_ALL=C sort) |
+    while IFS= read -r cls; do
+      ${jdk}/bin/jar \
+        --update \
+        --file "antlr-${finalAttrs.version}-complete.jar" \
+        --date 1980-01-01T00:00:02Z \
+        -C classes "$cls"
+    done
+
+    runHook postBuild
+  '';
+
   installPhase = ''
     mkdir -p "$out"/{lib/antlr,bin,include}
-    cp "$jar" "$out/lib/antlr/antlr-${version}-complete.jar"
+    cp "antlr-${finalAttrs.version}-complete.jar" "$out/lib/antlr/antlr-${finalAttrs.version}-complete.jar"
     cp runtime/Cpp/include/* $out/include/
 
     echo "#! ${stdenv.shell}" >> "$out/bin/antlr"
-    echo "'${jre}/bin/java' -cp '$out/lib/antlr/antlr-${version}-complete.jar' -Xms200M -Xmx400M org.antlr.Tool \"\$@\"" >> "$out/bin/antlr"
+    echo "'${jre}/bin/java' -cp '$out/lib/antlr/antlr-${finalAttrs.version}-complete.jar' -Xms200M -Xmx400M org.antlr.Tool \"\$@\"" >> "$out/bin/antlr"
 
     chmod a+x "$out/bin/antlr"
     ln -s "$out/bin/antlr"{,3}
   '';
 
+  passthru.tests.reproducibility =
+    runCommand "antlr3-reproducibility-test"
+      {
+        nativeBuildInputs = [ jdk ];
+        antlrPkg = finalAttrs.finalPackage;
+      }
+      ''
+        export LC_ALL=C
+        mkdir check
+        (
+          cd check
+          cp ${./tests}/*.g .
+
+          for TZ in UTC Pacific/Honolulu; do
+            mkdir -p "$TZ"
+            cp ./*.g "$TZ/"
+            (
+              cd "$TZ"
+              export TZ
+              "$antlrPkg/bin/antlr3" -lib . M.g
+              "$antlrPkg/bin/antlr3" Rewrite.g
+              "$antlrPkg/bin/antlr3" NestedRewrite.g
+              "$antlrPkg/bin/antlr3" ThrowsOrder.g
+            )
+          done
+
+          diff -r UTC Pacific/Honolulu
+          cd UTC
+          test -s MParser.java
+          test -s NestedRewriteParser.java
+          grep -q '1980-01-01 00:00:00' RewriteParser.java
+          grep -Eq 'a\(\)[[:space:]]+throws IOException, SQLException, TimeoutException, RecognitionException' ThrowsOrderParser.java
+
+          cp ${./tests/Smoke.java} .
+          ${jdk}/bin/javac -cp "$antlrPkg/lib/antlr/antlr-${finalAttrs.version}-complete.jar" *.java
+          ${jdk}/bin/java -cp ".:$antlrPkg/lib/antlr/antlr-${finalAttrs.version}-complete.jar" Smoke
+
+          ${jdk}/bin/javap -verbose -classpath "$antlrPkg/lib/antlr/antlr-${finalAttrs.version}-complete.jar" org.antlr.Tool | grep 'major version: 49$' > /dev/null
+        )
+
+        touch "$out"
+      '';
+
   inherit jre;
 
   meta = {
@@ -52,9 +146,12 @@ stdenv.mkDerivation rec {
       walk parse trees.
     '';
     homepage = "https://www.antlr.org/";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = [ lib.maintainers.kaayzouee ];
   };
-}
+})
diff --git a/pkgs/by-name/an/antlr3_5/reproducible-codegen.patch b/pkgs/by-name/an/antlr3_5/reproducible-codegen.patch
new file mode 100644
index 000000000000..84000ddf7a9b
--- /dev/null
+++ b/pkgs/by-name/an/antlr3_5/reproducible-codegen.patch
@@ -0,0 +1,33 @@
+diff --git a/org/antlr/Tool.java b/org/antlr/Tool.java
+--- a/org/antlr/Tool.java
++++ b/org/antlr/Tool.java
+@@ -1067 +1067 @@
+-        return new StringBuffer().append(sy).append("-").append(sm).append("-").append(sd).append(" ").append(sh).append(":").append(smin).append(":").append(ssec).toString();
++        return "1980-01-01 00:00:00";
+diff --git a/org/antlr/tool/CompositeGrammar.java b/org/antlr/tool/CompositeGrammar.java
+--- a/org/antlr/tool/CompositeGrammar.java
++++ b/org/antlr/tool/CompositeGrammar.java
+@@ -288 +288 @@
+-		Set<Rule> rules = new HashSet<Rule>();
++		Set<Rule> rules = new java.util.LinkedHashSet<Rule>();
+diff --git a/org/antlr/tool/Rule.java b/org/antlr/tool/Rule.java
+--- a/org/antlr/tool/Rule.java
++++ b/org/antlr/tool/Rule.java
+@@ -175 +175 @@
+-		throwsSpec = new HashSet<String>();
++		throwsSpec = new java.util.LinkedHashSet<String>();
+diff --git a/org/antlr/grammar/v3/DefineGrammarItemsWalker.java b/org/antlr/grammar/v3/DefineGrammarItemsWalker.java
+--- a/org/antlr/grammar/v3/DefineGrammarItemsWalker.java
++++ b/org/antlr/grammar/v3/DefineGrammarItemsWalker.java
+@@ -1783 +1783 @@
+-        	exceptions = new HashSet<String>();
++        	exceptions = new java.util.LinkedHashSet<String>();
+@@ -3483 +3483 @@
+-        			currentRewriteRule.rewriteRefsDeep = new HashSet<GrammarAST>();
++        			currentRewriteRule.rewriteRefsDeep = new java.util.LinkedHashSet<GrammarAST>();
+@@ -3622 +3622 @@
+-        		currentRewriteBlock.rewriteRefsShallow = new HashSet<GrammarAST>();
++        		currentRewriteBlock.rewriteRefsShallow = new java.util.LinkedHashSet<GrammarAST>();
+@@ -3623 +3623 @@
+-        		currentRewriteBlock.rewriteRefsDeep = new HashSet<GrammarAST>();
++        		currentRewriteBlock.rewriteRefsDeep = new java.util.LinkedHashSet<GrammarAST>();
diff --git a/pkgs/by-name/an/antlr3_5/tests/M.g b/pkgs/by-name/an/antlr3_5/tests/M.g
new file mode 100644
index 000000000000..47f4401d0fe0
--- /dev/null
+++ b/pkgs/by-name/an/antlr3_5/tests/M.g
@@ -0,0 +1,4 @@
+grammar M;
+import S,T;
+s : a b c d ;
+B : 'b' ;
diff --git a/pkgs/by-name/an/antlr3_5/tests/NestedRewrite.g b/pkgs/by-name/an/antlr3_5/tests/NestedRewrite.g
new file mode 100644
index 000000000000..120c8154ddab
--- /dev/null
+++ b/pkgs/by-name/an/antlr3_5/tests/NestedRewrite.g
@@ -0,0 +1,4 @@
+grammar NestedRewrite;
+options { output=AST; }
+a : A B C D -> (A B (C D)?)?;
+A : 'a'; B : 'b'; C : 'c'; D : 'd';
diff --git a/pkgs/by-name/an/antlr3_5/tests/Rewrite.g b/pkgs/by-name/an/antlr3_5/tests/Rewrite.g
new file mode 100644
index 000000000000..e2be811d150a
--- /dev/null
+++ b/pkgs/by-name/an/antlr3_5/tests/Rewrite.g
@@ -0,0 +1,5 @@
+grammar Rewrite;
+options { output=AST; }
+a : ID INT -> ^(INT ID);
+ID : ('a'..'z')+;
+INT : ('0'..'9')+;
diff --git a/pkgs/by-name/an/antlr3_5/tests/S.g b/pkgs/by-name/an/antlr3_5/tests/S.g
new file mode 100644
index 000000000000..6579c9511b32
--- /dev/null
+++ b/pkgs/by-name/an/antlr3_5/tests/S.g
@@ -0,0 +1,3 @@
+parser grammar S;
+a : B ;
+b : B ;
diff --git a/pkgs/by-name/an/antlr3_5/tests/Smoke.java b/pkgs/by-name/an/antlr3_5/tests/Smoke.java
new file mode 100644
index 000000000000..127a35102c97
--- /dev/null
+++ b/pkgs/by-name/an/antlr3_5/tests/Smoke.java
@@ -0,0 +1,8 @@
+import org.antlr.runtime.*;
+class Smoke {
+  public static void main(String[] args) throws Exception {
+    RewriteParser parser = new RewriteParser(new CommonTokenStream(new RewriteLexer(new ANTLRStringStream("abc123"))));
+    if (!"(123 abc)".equals(((org.antlr.runtime.tree.Tree) parser.a().getTree()).toStringTree())) throw new AssertionError();
+    if (parser.getNumberOfSyntaxErrors() != 0) throw new AssertionError();
+  }
+}
diff --git a/pkgs/by-name/an/antlr3_5/tests/T.g b/pkgs/by-name/an/antlr3_5/tests/T.g
new file mode 100644
index 000000000000..c1820899cf3b
--- /dev/null
+++ b/pkgs/by-name/an/antlr3_5/tests/T.g
@@ -0,0 +1,3 @@
+parser grammar T;
+c : B ;
+d : B ;
diff --git a/pkgs/by-name/an/antlr3_5/tests/ThrowsOrder.g b/pkgs/by-name/an/antlr3_5/tests/ThrowsOrder.g
new file mode 100644
index 000000000000..80cb6df6cd1f
--- /dev/null
+++ b/pkgs/by-name/an/antlr3_5/tests/ThrowsOrder.g
@@ -0,0 +1,4 @@
+grammar ThrowsOrder;
+@header {import java.io.IOException; import java.sql.SQLException; import java.util.concurrent.TimeoutException;}
+a throws IOException, SQLException, TimeoutException : ID;
+ID : 'a';
