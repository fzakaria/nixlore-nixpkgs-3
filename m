From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Warn about the classpath hook and required jdk buildInput
Date: Fri, 08 Dec 2017 13:24:20 +0000
Message-ID: <32451.patch.ac05057631fb@nixpkgs.nixlore.dev>
In-Reply-To: <32451@nixpkgs.nixlore.dev>
References: <32451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32451/commits/ac05057631fb367ec54a261d59f9c1912ad284c8
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/java.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/languages-frameworks/java.xml b/doc/languages-frameworks/java.xml
index 2d40a254cedf..d60b31c60954 100644
--- a/doc/languages-frameworks/java.xml
+++ b/doc/languages-frameworks/java.xml
@@ -35,6 +35,12 @@ buildInputs = [ jdk libfoo ];
 then <envar>CLASSPATH</envar> will be set to
 <filename>/nix/store/...-libfoo/share/java/foo.jar</filename>.</para>
 
+<warning>
+  <para>If you omit <literal>jdk</literal> in the
+  <literal>buildInputs</literal> definition, the classpath will not be
+  set.</para>
+</warning>
+
 <para>Private JARs
 should be installed in a location like
 <filename>$out/share/<replaceable>package-name</replaceable></filename>.</para>
