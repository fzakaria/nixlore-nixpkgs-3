From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] types: added someOf
Date: Fri, 22 Jan 2016 06:56:18 +0000
Message-ID: <12534.patch.5efdcd4cf626@nixpkgs.nixlore.dev>
In-Reply-To: <12534@nixpkgs.nixlore.dev>
References: <12534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12534/commits/5efdcd4cf6261364d686dbd3aec4cae638a2c63a
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix                                      | 14 ++++++++++++++
 .../doc/manual/development/option-declarations.xml |  9 +++++++++
 2 files changed, 23 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index b833417e73d4..e83aa22deb30 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -126,6 +126,20 @@ rec {
       substSubModules = m: listOf (elemType.substSubModules m);
     };
 
+    # a listOf type with a restriction on valid values
+    # example: types.someOf types.package [ pkgs.vim pkgs.emacs ]
+    someOf = elemType: validValues:
+      let checkValues = validValues: values:
+        let invalidValues = subtractLists validValues values; 
+            showList = xs: "[${concatStringsSep " " (map toString xs)}]";
+        in
+        if (invalidValues == []) then true
+        else builtins.trace (''
+          Invalid value(s) ${showList invalidValues}.
+          Should be some of ${showList validValues}.
+        '') false;
+      in addCheck (listOf elemType) (checkValues validValues);
+
     attrsOf = elemType: mkOptionType {
       name = "attribute set of ${elemType.name}s";
       check = isAttrs;
diff --git a/nixos/doc/manual/development/option-declarations.xml b/nixos/doc/manual/development/option-declarations.xml
index ea5d1241876e..1f653bce12a4 100644
--- a/nixos/doc/manual/development/option-declarations.xml
+++ b/nixos/doc/manual/development/option-declarations.xml
@@ -124,6 +124,15 @@ options = {
     </listitem>
   </varlistentry>
 
+  <varlistentry>
+    <term><varname>types.someOf</varname> <replaceable>t</replaceable> <replaceable>[v]</replaceable></term>
+    <listitem>
+      <para>A list of elements of type <replaceable>t</replaceable> with a list of valid values of [v]
+      (e.g., <literal>types.someOf types.str ["a" "b"]</literal> is a list of
+      strings where ["a"], ["b"] or ["a" "b"] are the only valid values).</para>
+    </listitem>
+  </varlistentry>
+
   <varlistentry>
     <term><varname>types.attrsOf</varname> <replaceable>t</replaceable></term>
     <listitem>
