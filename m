From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/59] meta module: add tests
Date: Wed, 31 Aug 2016 05:13:53 +0000
Message-ID: <18142.patch.826de13ed6d0@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/826de13ed6d0471b37a720e17e397bc0ae708ef8
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/development/meta-attributes.xml    | 21 +++++++++++++++++--
 nixos/modules/misc/meta.nix                   | 16 +++++++++++---
 2 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/development/meta-attributes.xml b/nixos/doc/manual/development/meta-attributes.xml
index de0870314dcb..5d5da2f42a7b 100644
--- a/nixos/doc/manual/development/meta-attributes.xml
+++ b/nixos/doc/manual/development/meta-attributes.xml
@@ -14,8 +14,8 @@
 
 <para><literal>meta</literal> is a top level attribute like
   <literal>options</literal> and <literal>config</literal>. Available
-  meta-attributes are <literal>maintainers</literal> and
-  <literal>doc</literal>.</para>
+  meta-attributes are <literal>maintainers</literal>,
+  <literal>doc</literal> and <literal>tests</literal>.</para>
 
 <para>Each of the meta-attributes must be defined at most once per module
   file.</para>
@@ -35,6 +35,10 @@
     maintainers = with lib.maintainers; [ ericsagnes ]; <co
       xml:id='modules-meta-1' />
     doc = ./default.xml; <co xml:id='modules-meta-2' />
+    tests = { <co xml:id='modules-meta-3' />
+      containers-ipv4 = ./tests/containers-ipv4.nix;
+      containers-ipv6 = ./tests/containers-ipv6.nix;
+    };
   };
 }
 </programlisting>
@@ -57,6 +61,19 @@
   <programlisting>$ nix-build nixos/release.nix -A manual</programlisting>
  </callout>
 
+ <callout arearefs='modules-meta-3'>
+  <para>
+    <varname>tests</varname> is a set of which keys are test names and values
+    point to a test file. All the tests declared via this attribute are
+    automatically included in
+    <filename xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix">release.nix</filename>'s
+    <literal>tests.module</literal> set.
+    It is important to check that newly added and modified test are not
+    breaking by running them:
+  </para>
+  <programlisting>$ nix-build nixos/release.nix -A tests.module.TEST_NAME</programlisting>
+ </callout>
+
 </calloutlist>
 
 </section>
diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index 6a5738e47ff3..46baa62b1edf 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -22,9 +22,9 @@ let
             [{ inherit (def) file; value = def'; }]) def.value) defs));
   };
 
-  docFile = types.path // {
+  file = types.path // {
     # Returns tuples of
-    #   { file = "module location"; value = <path/to/doc.xml>; }
+    #   { file = "module location"; value = <path/to/file.ext>; }
     merge = loc: defs: defs;
   };
 in
@@ -45,7 +45,7 @@ in
       };
 
       doc = mkOption {
-        type = docFile;
+        type = file;
         internal = true;
         example = "./meta.xml";
         description = ''
@@ -54,6 +54,16 @@ in
         '';
       };
 
+      tests = mkOption {
+        type = with types; attrsOf file;
+        internal = true;
+        example = literalExample "./test.nix";
+        description = ''
+          Tests for the module. Tests get added to the tests attribute of release.nix with the test name prepended by "module-".
+          This option should be defined at most once per module.
+        '';
+      };
+
     };
   };
 
