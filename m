From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <cillian.deroiste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Nixpkgs manual: update the section on license attributes to use lib.licenses
Date: Thu, 19 Jun 2014 20:53:12 +0000
Message-ID: <3022.patch.ce0bd7d0ef2a@nixpkgs.nixlore.dev>
In-Reply-To: <3022@nixpkgs.nixlore.dev>
References: <3022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3022/commits/ce0bd7d0ef2ad5b45c22755e98ca99140361a96c
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix-env query example which previously used --meta --xml has been
changed to use --json so that the license metadata is included, see
NixOS/nix#288 . Catch-all licenses have also been added to
lib/licenses.nix since they may still be useful.

See also: #2999
---
 doc/meta.xml                                  | 102 ++++++------------
 lib/licenses.nix                              |  23 +++-
 pkgs/applications/misc/hello/ex-2/default.nix |   2 +-
 3 files changed, 56 insertions(+), 71 deletions(-)

diff --git a/doc/meta.xml b/doc/meta.xml
index 6c8e458509a7..c504b75fd5ab 100644
--- a/doc/meta.xml
+++ b/doc/meta.xml
@@ -17,7 +17,7 @@ meta = {
     It is fully customizable.
   '';
   homepage = http://www.gnu.org/software/hello/manual/;
-  license = "GPLv3+";
+  license = stdenv.lib.licenses.gpl3Plus;
 };
 </programlisting>
 
@@ -25,22 +25,32 @@ meta = {
 
 <para>Meta-attributes are not passed to the builder of the package.
 Thus, a change to a meta-attribute doesn’t trigger a recompilation of
-the package.  The value of a meta-attribute must a string.</para>
+the package. The value of a meta-attribute is usually a
+string. However, the license should ideally refer to an attribute from
+<link
+xlink:href="https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix"><filename>lib/licenses.nix</filename></link>.</para>
 
 <para>The meta-attributes of a package can be queried from the
 command-line using <command>nix-env</command>:
 
 <screen>
-$ nix-env -qa hello --meta --xml
-&lt;?xml version='1.0' encoding='utf-8'?>
-&lt;items>
-  &lt;item attrPath="hello" name="hello-2.3" system="i686-linux">
-    &lt;meta name="description" value="A program that produces a familiar, friendly greeting" />
-    &lt;meta name="homepage" value="http://www.gnu.org/software/hello/manual/" />
-    &lt;meta name="license" value="GPLv3+" />
-    &lt;meta name="longDescription" value="GNU Hello is a program that prints &amp;quot;Hello, world!&amp;quot; when you run it.&amp;#xA;It is fully customizable.&amp;#xA;" />
-  &lt;/item>
-&lt;/items>
+$ nix-env -qa hello --meta --json
+{
+    "nixpkgs.pkgs.hello": {
+        "name": "hello-2.9",
+        "system": "x86_64-linux"
+        "meta": {
+            "homepage": "http://www.gnu.org/software/hello/manual/",
+            "description": "A program that produces a familiar, friendly greeting",
+            "longDescription": "GNU Hello is a program that prints \"Hello, world!\" when you run it.\nIt is fully customizable.\n",
+            "license": {
+                "fullName": "GNU General Public License version 3 or later",
+                "shortName": "GPLv3+",
+                "url": "http://www.fsf.org/licensing/licenses/gpl.html"
+            },
+        },
+    }
+}
 </screen>
 
 <command>nix-env</command> knows about the
@@ -48,7 +58,7 @@ $ nix-env -qa hello --meta --xml
 
 <screen>
 $ nix-env -qa hello --description
-hello-2.3  A program that produces a familiar, friendly greeting
+hello-2.9  A program that produces a familiar, friendly greeting
 </screen>
 
 </para>
@@ -179,75 +189,29 @@ meta.hydraPlatforms = [];
 <note><para>This is just a first attempt at standardising the license
 attribute.</para></note>
 
-<para>The <varname>meta.license</varname> attribute must be one of the
-following:
+<para>The <varname>meta.license</varname> attribute should be an
+attribute from <link
+xlink:href="https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix"><filename>lib/licenses.nix</filename></link>
+although a plain string is valid. The following catch-all licenses may
+also be useful:
 
 <variablelist>
 
-  <varlistentry>
-    <term><varname>GPL</varname></term>
-    <listitem><para>GNU General Public License; version not
-    specified.</para></listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term><varname>GPLv2</varname></term>
-    <listitem><para>GNU General Public License, version
-    2.</para></listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term><varname>GPLv2+</varname></term>
-    <listitem><para>GNU General Public License, version
-    2 or higher.</para></listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term><varname>GPLv3</varname></term>
-    <listitem><para>GNU General Public License, version
-    3.</para></listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term><varname>GPLv3+</varname></term>
-    <listitem><para>GNU General Public License, version
-    3 or higher.</para></listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term><varname>bsd</varname></term>
-    <listitem><para>Catch-all for licenses that are essentially
-    similar to <link
-    xlink:href="http://www.gnu.org/licenses/license-list.html#ModifiedBSD">the
-    original BSD license with the advertising clause removed</link>,
-    i.e. permissive non-copyleft free software licenses.  This
-    includes the <link
-    xlink:href="http://www.gnu.org/licenses/license-list.html#X11License">X11
-    (“MIT”) License</link>.</para></listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term><varname>perl5</varname></term>
-    <listitem><para>The Perl 5 license (Artistic License, version 1
-    and GPL, version 1 or later).</para></listitem>
-  </varlistentry>
-
   <varlistentry>
     <term><varname>free</varname></term>
-    <listitem><para>Catch-all for free software licenses not listed
-    above.</para></listitem>
+    <listitem><para>Catch-all for free software licenses.</para></listitem>
   </varlistentry>
 
   <varlistentry>
     <term><varname>free-copyleft</varname></term>
-    <listitem><para>Catch-all for free, copyleft software licenses not
-    listed above.</para></listitem>
+    <listitem><para>Catch-all for free, copyleft software
+    licenses.</para></listitem>
   </varlistentry>
 
   <varlistentry>
     <term><varname>free-non-copyleft</varname></term>
-    <listitem><para>Catch-all for free, non-copyleft software licenses
-    not listed above.</para></listitem>
+    <listitem><para>Catch-all for free, non-copyleft software
+    licenses.</para></listitem>
   </varlistentry>
 
   <varlistentry>
diff --git a/lib/licenses.nix b/lib/licenses.nix
index e49528f2a2e6..1a188e0e7267 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -26,7 +26,7 @@
     shortName = "amd";
     fullName = "AMD License Agreement";
     url = http://developer.amd.com/amd-license-agreement/;
-  };#
+  };
 
   apsl20 = {
     shortName = "APSL 2.0";
@@ -46,6 +46,16 @@
     url = http://www.boost.org/LICENSE_1_0.txt;
   };
 
+  bsd = {
+    # Licenses similar to the original BSD license with the
+    # advertising clause removed, i.e. permissive non-copyleft free
+    # software licenses. This includes the (“MIT”) License
+    # http://www.gnu.org/licenses/license-list.html#X11License X11
+    shortName = "BSD";
+    fullName = "Catch-all for licenses that are similar to the modified BSD license";
+    url = "http://www.gnu.org/licenses/license-list.html#ModifiedBSD";
+  };
+
   bsd2 = {
     shortName = "BSD-2";
     fullName = "BSD license (2 clause)";
@@ -88,6 +98,12 @@
     url = http://www.eclipse.org/legal/epl-v10.html;
   };
 
+  gpl = {
+    shortName = "GPL";
+    fullName = "GNU General Public License version not specified";
+    url = http://www.gnu.org/licenses;
+  };
+
   gpl2 = {
     shortName = "GPLv2";
     fullName = "GNU General Public License version 2";
@@ -225,6 +241,11 @@
     fullname = "Public Domain";
   };
 
+  perl5 = {
+    shortName = "perl5";
+    fullName = "The Perl 5 license (Artistic License, version 1 and GPL, version 1 or later).";
+  };
+
   psfl = {
     shortName = "PSFL";
     fullName = "Python Software Foundation License";
diff --git a/pkgs/applications/misc/hello/ex-2/default.nix b/pkgs/applications/misc/hello/ex-2/default.nix
index d3ade1ab8505..715bf23f52c1 100644
--- a/pkgs/applications/misc/hello/ex-2/default.nix
+++ b/pkgs/applications/misc/hello/ex-2/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
       It is fully customizable.
     '';
     homepage = http://www.gnu.org/software/hello/manual/;
-    license = "GPLv3+";
+    license = stdenv.lib.licenses.gpl3Plus;
 
     maintainers = [ stdenv.lib.maintainers.ludo ];
     platforms = stdenv.lib.platforms.all;
