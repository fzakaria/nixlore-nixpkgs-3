From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup: Move documentation to nixos docs
Date: Thu, 23 Feb 2017 21:15:03 +0000
Message-ID: <23123.patch.a93ff25d6b22@nixpkgs.nixlore.dev>
In-Reply-To: <23123@nixpkgs.nixlore.dev>
References: <23123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23123/commits/a93ff25d6b22ed9fe74f619c2546972b5698f853
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions.xml                             | 22 -------------------
 .../configuration/customizing-packages.xml    | 22 +++++++++++++++++++
 2 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/doc/functions.xml b/doc/functions.xml
index 7432f941269d..efe2590ddfb4 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -97,28 +97,6 @@
       </para>
     </note>
 
-    <para>
-      <literal>overrideAttrs</literal> can be used to write a helper function to
-      override compiler flags for a package:
-
-      <programlisting>optimizeWithFlag = pkg: flag:
-        pkg.overrideAttrs (attrs: {
-          NIX_CFLAGS_COMPILE = (attrs.NIX_CFLAGS_COMPILE or "") + " ${flag}";
-        });
-      </programlisting>
-
-      This function can be used to override the
-      <varname>NIX_CFLAGS_COMPILE</varname>
-      variable and thus pass custom compiler flags:
-
-      <programlisting>environment.systemPackages = let
-          mutt = optimizeWithFlag pkgs.mutt "-march=native";
-        in
-          [ mutt # and more
-          ];
-      </programlisting>
-    </para>
-
   </section>
 
 
diff --git a/nixos/doc/manual/configuration/customizing-packages.xml b/nixos/doc/manual/configuration/customizing-packages.xml
index 8aa01fb57a09..031f9953fa49 100644
--- a/nixos/doc/manual/configuration/customizing-packages.xml
+++ b/nixos/doc/manual/configuration/customizing-packages.xml
@@ -90,4 +90,26 @@ be passed your customised instance.  (However, the value
 original rather than overridden instance, to prevent an infinite
 recursion.)</para>
 
+<para>
+  <literal>overrideAttrs</literal> can be used to write a helper function to
+  override compiler flags for a package:
+
+  <programlisting>optimizeWithFlag = pkg: flag:
+    pkg.overrideAttrs (attrs: {
+      NIX_CFLAGS_COMPILE = (attrs.NIX_CFLAGS_COMPILE or "") + " ${flag}";
+    });
+  </programlisting>
+
+  This function can be used to override the
+  <varname>NIX_CFLAGS_COMPILE</varname>
+  variable and thus pass custom compiler flags:
+
+  <programlisting>environment.systemPackages = let
+      mutt = optimizeWithFlag pkgs.mutt "-march=native";
+    in
+      [ mutt # and more
+      ];
+  </programlisting>
+</para>
+
 </section>
