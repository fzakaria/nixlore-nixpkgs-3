From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! Add example on how to override compile flags for a package
Date: Thu, 23 Feb 2017 21:15:01 +0000
Message-ID: <23123.patch.3ba80599fe14@nixpkgs.nixlore.dev>
In-Reply-To: <23123@nixpkgs.nixlore.dev>
References: <23123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23123/commits/3ba80599fe14d98834333e15f0cf20bd56c957e4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions.xml | 59 ++++++++++++++++++-----------------------------
 1 file changed, 22 insertions(+), 37 deletions(-)

diff --git a/doc/functions.xml b/doc/functions.xml
index d1b42a72bc95..75a8699d46f7 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -97,6 +97,28 @@
       </para>
     </note>
 
+    <para>
+      <literal>overrideAttrs</literal> can be used to write a helper function to
+      override compiler flags for a package:
+
+      <programlisting>optimizeWithFlag = pkg: flag:
+        pkg.overrideAttrs (attrs: {
+          NIX_CFLAGS_COMPILE = (attrs.NIX_CFLAGS_COMPILE or "") + "${flag}";
+        });
+      </programlisting>
+
+      This function can be used to override the
+      <varname>NIX_CFLAGS_COMPILE</varname>
+      variable and thus pass custom compiler flags:
+
+      <programlisting>environment.systemPackages = let
+          mutt = optimizeWithFlag pkgs.mutt "-march=native";
+        in
+          [ mutt # and more
+          ];
+      </programlisting>
+    </para>
+
   </section>
 
 
@@ -173,43 +195,6 @@
       </para>
     </note>
 
-    <para>
-      Some more examples follow.
-
-      <programlisting>optimizeWithFlags = pkg: flags:
-          pkgs.lib.overrideDerivation pkg (old:
-          let
-            newflags = pkgs.lib.foldl' (acc: x: "${acc} ${x}") "" flags;
-            oldflags = if (pkgs.lib.hasAttr "NIX_CFLAGS_COMPILE" old)
-              then "${old.NIX_CFLAGS_COMPILE}"
-              else "";
-          in
-          {
-            NIX_CFLAGS_COMPILE = "${oldflags} ${newflags}";
-          });
-      </programlisting>
-    </para>
-
-    <para>
-      The above function can be used to override override the
-      <varname>NIX_CFLAGS_COMPILE</varname>
-      variable and thus pass custom compiler flags.
-      It can then be used like so:
-
-      <programlisting>
-        environment.systemPackages = let
-          mutt = optimizeWithFlags pkgs.mutt [ "-O3" "-march=native" ];
-        in
-          [ mutt # and more
-          ];
-      </programlisting>
-
-      to compile
-      <literal>mutt</literal> with
-      <literal>-O3<literal> and
-      <literal>-march=native<literal>, for example.
-    </para>
-
   </section>
 
   <section xml:id="sec-lib-makeOverridable">
