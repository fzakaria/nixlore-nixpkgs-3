From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/types: add intBetween
Date: Sat, 08 Jul 2017 12:21:25 +0000
Message-ID: <27239.patch.3a639efea42d@nixpkgs.nixlore.dev>
In-Reply-To: <27239@nixpkgs.nixlore.dev>
References: <27239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27239/commits/3a639efea42db23f8a917627838aca89ded2c41d
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An int type that checks the value range.
---
 lib/types.nix                                 |  6 ++++++
 nixos/doc/manual/development/option-types.xml | 11 +++++++++++
 2 files changed, 17 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 50aa6d770852..e154ca8b71c0 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -114,6 +114,12 @@ rec {
       merge = mergeOneOption;
     };
 
+    intBetween = min: max:
+      addCheck types.int (x: x >= min && x <= max) // {
+        name = "intBetween";
+        description = "integer between ${toString min} and ${toString max} (both inclusively)";
+      };
+
     str = mkOptionType {
       name = "str";
       description = "string";
diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
index 441393c98276..d50fe05619fb 100644
--- a/nixos/doc/manual/development/option-types.xml
+++ b/nixos/doc/manual/development/option-types.xml
@@ -26,6 +26,17 @@
     <term><varname>types.int</varname></term>
     <listitem><para>An integer.</para></listitem>
   </varlistentry>
+  <varlistentry>
+    <term>
+      <varname>types.intBetween</varname>
+      <replaceable>min</replaceable>
+      <replaceable>max</replaceable>
+    </term>
+    <listitem><para>An integer between <replaceable>min</replaceable>
+        and <replaceable>max</replaceable> (both inclusive).
+        Useful for e.g. port ranges.
+    </para></listitem>
+  </varlistentry>
   <varlistentry>
     <term><varname>types.path</varname></term>
     <listitem><para>A filesystem path, defined as anything that when coerced to 
