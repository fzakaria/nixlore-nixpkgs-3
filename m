From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] generate all the docbook in one place
Date: Sat, 15 Jul 2017 03:18:25 +0000
Message-ID: <27394.patch.7c831fb5562f@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/7c831fb5562f2039751eb2047c38a2a3d25071a0
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 46 +++++++++++++++++++++++++++++++++++++---------
 lib/docs.nix    | 12 ++++++++++++
 lib/lists.nix   |  4 ++--
 3 files changed, 51 insertions(+), 11 deletions(-)
 create mode 100644 lib/docs.nix

diff --git a/doc/default.nix b/doc/default.nix
index 8c55184dad8c..92f230711e69 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -6,18 +6,46 @@ let
 
   attrsOnly = attrset: lib.filterAttrs (k: v: builtins.isAttrs v) attrset;
 
+  docbookFromDoc = { name, pos }: {
+        # MUST match lib/doc.nix's mkDoc function signature
+        description,
+        examples ? [],
+        type ? false
+      }:
+    let
+      exampleDocbook = lib.strings.concatMapStrings ({title, body}: ''
+        <example>
+          <title>${title}</title>
+          <programlisting><![CDATA[${body}]]></programlisting>
+        </example>
+
+      '') examples;
+
+      typeDocbook = if type == false then ""
+        else ''
+        <para>${type}</para>
+        '';
+
+    in ''
+      <section>
+        <title>${name}</title>
+        ${typeDocbook}
+        <para>${pos.file}:${toString pos.line}</para>
+
+        <para>${description}</para>
+
+        ${exampleDocbook}
+      </section>
+
+    '';
+
+
+
   libSetDocFragments = libset: lib.mapAttrsToList
     (name: value:
       let
-        pos = builtins.unsafeGetAttrPos name lib;
-      in ''
-        <section>
-          <title>${name}</title>
-          <para>${pos.file}:${toString pos.line}</para>
-
-        ${value}
-        </section>
-      ''
+        pos = builtins.unsafeGetAttrPos name libset;
+      in docbookFromDoc { inherit pos name; } value
     )
     (if builtins.hasAttr "docs" libset then libset.docs else {});
 
diff --git a/lib/docs.nix b/lib/docs.nix
new file mode 100644
index 000000000000..239cf27013cc
--- /dev/null
+++ b/lib/docs.nix
@@ -0,0 +1,12 @@
+{ lib }:
+{
+  mkDoc = x:
+
+    let
+      validate = {
+        description,
+        examples ? [],
+        type ? false
+      }: x;
+    in validate x;
+}
diff --git a/lib/lists.nix b/lib/lists.nix
index db4d75eaa043..ffe8640e7b77 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -29,14 +29,14 @@ rec {
 
 
   docs.foldr = mkDoc {
+    type = "foldr :: (a -> b -> b) -> b -> [a] -> b";
+
     description = ''
       "Right fold" a binary function <literal>op</literal> between
       successive elements of <literal>list</literal> with
       <literal>nul</literal> as the starting value, i.e.,
       <literal>fold op nul [x_1 x_2 ... x_n] == op x_1 (op x_2 ... (op x_n nul))</literal>.
       (This is Haskell's <literal>foldr</literal>).
-
-      Type: foldr :: (a -> b -> b) -> b -> [a] -> b
     '';
 
     examples =[
