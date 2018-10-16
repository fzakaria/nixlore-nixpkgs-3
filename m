From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixpkgs doc: add doctests to some attrsets functions
Date: Tue, 16 Oct 2018 01:55:29 +0000
Message-ID: <48497.patch.a98464d52a26@nixpkgs.nixlore.dev>
In-Reply-To: <48497@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497/commits/a98464d52a26e141f7b97e06139695b51399c557
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library/attrsets.xml | 44 ++++++++++++++++++++++--------
 1 file changed, 32 insertions(+), 12 deletions(-)

diff --git a/doc/functions/library/attrsets.xml b/doc/functions/library/attrsets.xml
index 65d0b40e2e82..346578180e9f 100644
--- a/doc/functions/library/attrsets.xml
+++ b/doc/functions/library/attrsets.xml
@@ -53,19 +53,29 @@
 
   <example xml:id="function-library-lib.attrset.attrByPath-example-value-exists">
    <title>Extracting a value from a nested attribute set</title>
-<programlisting><![CDATA[
+   <para>
+<programlisting role="input"><![CDATA[
 let set = { a = { b = 3; }; };
 in lib.attrsets.attrByPath [ "a" "b" ] 0 set
-=> 3
 ]]></programlisting>
+    returns:
+<programlisting role="output"><![CDATA[
+3
+]]></programlisting>
+   </para>
   </example>
 
   <example xml:id="function-library-lib.attrset.attrByPath-example-default-value">
    <title>No value at the path, instead using the default</title>
-<programlisting><![CDATA[
+   <para>
+<programlisting role="input"><![CDATA[
 lib.attrsets.attrByPath [ "a" "b" ] 0 {}
-=> 0
 ]]></programlisting>
+    returns:
+<programlisting role="output"><![CDATA[
+0
+]]></programlisting>
+   </para>
   </example>
  </section>
 
@@ -1648,7 +1658,8 @@ lib.attrsets.zipAttrs
 
   <example xml:id="function-library-lib.attrsets.recursiveUpdateUntil-example">
    <title>Recursively merging two attribute sets</title>
-<programlisting><![CDATA[
+   <para>
+<programlisting role="input"><![CDATA[
 lib.attrsets.recursiveUpdateUntil (path: l: r: path == ["foo"])
   {
     # first attribute set
@@ -1662,13 +1673,17 @@ lib.attrsets.recursiveUpdateUntil (path: l: r: path == ["foo"])
     foo.quz = 2;
     baz = 4;
   }
-=> {
+]]></programlisting>
+    returns:
+<programlisting role="output"><![CDATA[
+{
   foo.bar = 1; # 'foo.*' from the second set
   foo.quz = 2; #
   bar = 3;     # 'bar' from the first set
   baz = 4;     # 'baz' from the second set
 }
-     ]]></programlisting>
+]]></programlisting>
+   </para>
   </example>
  </section>
 
@@ -1712,20 +1727,25 @@ lib.attrsets.recursiveUpdateUntil (path: l: r: path == ["foo"])
 
   <example xml:id="function-library-lib.attrsets.recursiveUpdate-example">
    <title>Recursively merging two attribute sets</title>
-<programlisting><![CDATA[
-recursiveUpdate
+   <para>
+<programlisting role="input">
+lib.attrsets.recursiveUpdate
   {
     boot.loader.grub.enable = true;
     boot.loader.grub.device = "/dev/hda";
   }
   {
     boot.loader.grub.device = "";
-  }
-=> {
+    }
+</programlisting>
+    returns:
+<programlisting role="output">
+{
   boot.loader.grub.enable = true;
   boot.loader.grub.device = "";
 }
-]]></programlisting>
+</programlisting>
+   </para>
   </example>
  </section>
 </section>
