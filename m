From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] nixos doc: module meta attribute section cleanup
Date: Fri, 07 Oct 2016 08:54:03 +0000
Message-ID: <19319.patch.d1da98e1bd5f@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/d1da98e1bd5fffe1b4555bdf489beda7f2dc8e22
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/development/meta-attributes.xml    | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/nixos/doc/manual/development/meta-attributes.xml b/nixos/doc/manual/development/meta-attributes.xml
index cebd16c2a9d0..de0870314dcb 100644
--- a/nixos/doc/manual/development/meta-attributes.xml
+++ b/nixos/doc/manual/development/meta-attributes.xml
@@ -4,20 +4,20 @@
         version="5.0"
         xml:id="sec-meta-attributes">
 
-<title>Meta-attributes</title>
+<title>Meta Attributes</title>
 
-<para>Like Nix packages, NixOS modules can declare meta-attributes to provide 
-  extra information.  Module meta-attributes are defined in the 
-  <filename 
-    xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/meta.nix">meta.nix</filename> 
+<para>Like Nix packages, NixOS modules can declare meta-attributes to provide
+  extra information. Module meta attributes are defined in the
+  <filename
+    xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/meta.nix">meta.nix</filename>
   special module.</para>
 
-<para><literal>meta</literal> is a top level attribute like 
-  <literal>options</literal> and <literal>config</literal>. Available 
-  meta-attributes are <literal>maintainers</literal> and 
+<para><literal>meta</literal> is a top level attribute like
+  <literal>options</literal> and <literal>config</literal>. Available
+  meta-attributes are <literal>maintainers</literal> and
   <literal>doc</literal>.</para>
 
-<para>Each of the meta-attributes must be defined at most once per module 
+<para>Each of the meta-attributes must be defined at most once per module
   file.</para>
 
 <programlisting>
@@ -26,13 +26,13 @@
   options = {
     ...
   };
-  
+
   config = {
     ...
   };
-  
+
   meta = {
-    maintainers = with lib.maintainers; [ ericsagnes ]; <co 
+    maintainers = with lib.maintainers; [ ericsagnes ]; <co
       xml:id='modules-meta-1' />
     doc = ./default.xml; <co xml:id='modules-meta-2' />
   };
@@ -48,11 +48,11 @@
 
  <callout arearefs='modules-meta-2'>
   <para>
-    <varname>doc</varname> point to a valid docbook file containing the module 
-    documentation, its contents are automatically added to the <xref 
+    <varname>doc</varname> points to a valid DocBook file containing the module
+    documentation. Its contents is automatically added to <xref
       linkend="ch-configuration"/>.
-    Changes to a module documentation must be checked to be non-breaking by 
-    building the NixOS manual.
+    Changes to a module documentation have to be checked to not break
+    building the NixOS manual:
   </para>
   <programlisting>$ nix-build nixos/release.nix -A manual</programlisting>
  </callout>
