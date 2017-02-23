From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add example on how to override compile flags for a package
Date: Thu, 23 Feb 2017 21:15:00 +0000
Message-ID: <23123.patch.a359603d69d2@nixpkgs.nixlore.dev>
In-Reply-To: <23123@nixpkgs.nixlore.dev>
References: <23123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23123/commits/a359603d69d27afebb8b4e0fc5bda91cade7c8ab
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions.xml | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/doc/functions.xml b/doc/functions.xml
index efe2590ddfb4..d1b42a72bc95 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -173,6 +173,43 @@
       </para>
     </note>
 
+    <para>
+      Some more examples follow.
+
+      <programlisting>optimizeWithFlags = pkg: flags:
+          pkgs.lib.overrideDerivation pkg (old:
+          let
+            newflags = pkgs.lib.foldl' (acc: x: "${acc} ${x}") "" flags;
+            oldflags = if (pkgs.lib.hasAttr "NIX_CFLAGS_COMPILE" old)
+              then "${old.NIX_CFLAGS_COMPILE}"
+              else "";
+          in
+          {
+            NIX_CFLAGS_COMPILE = "${oldflags} ${newflags}";
+          });
+      </programlisting>
+    </para>
+
+    <para>
+      The above function can be used to override override the
+      <varname>NIX_CFLAGS_COMPILE</varname>
+      variable and thus pass custom compiler flags.
+      It can then be used like so:
+
+      <programlisting>
+        environment.systemPackages = let
+          mutt = optimizeWithFlags pkgs.mutt [ "-O3" "-march=native" ];
+        in
+          [ mutt # and more
+          ];
+      </programlisting>
+
+      to compile
+      <literal>mutt</literal> with
+      <literal>-O3<literal> and
+      <literal>-march=native<literal>, for example.
+    </para>
+
   </section>
 
   <section xml:id="sec-lib-makeOverridable">
