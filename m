From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixpkgs.lib: Add types.strMatching
Date: Fri, 09 Feb 2018 12:25:09 +0000
Message-ID: <34760.patch.5ce2352f8baf@nixpkgs.nixlore.dev>
In-Reply-To: <34760@nixpkgs.nixlore.dev>
References: <34760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34760/commits/5ce2352f8baf7ff1a8d8fa1edb6a41cd56330f7f
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83048c4fe02d69a4f0d7e832fbca30d21813ece3)
---
 lib/types.nix                                 | 7 +++++++
 nixos/doc/manual/development/option-types.xml | 6 ++++++
 2 files changed, 13 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 62c6a978af90..70cd410b3128 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -121,6 +121,13 @@ rec {
       merge = mergeOneOption;
     };
 
+    strMatching = pattern: mkOptionType {
+      name = "strMatching ${escapeNixString pattern}";
+      description = "string matching the pattern ${pattern}";
+      check = x: str.check x && builtins.match pattern x != null;
+      inherit (str) merge;
+    };
+
     # Merge multiple definitions by concatenating them (with the given
     # separator between the values).
     separatedString = sep: mkOptionType rec {
diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
index 7b86e518aaf1..b8c2dd7cb4d1 100644
--- a/nixos/doc/manual/development/option-types.xml
+++ b/nixos/doc/manual/development/option-types.xml
@@ -62,6 +62,12 @@
     <listitem><para>A string. Multiple definitions are concatenated with a 
         collon <literal>":"</literal>.</para></listitem>
   </varlistentry>
+  <varlistentry>
+    <term><varname>types.strMatching</varname></term>
+    <listitem><para>A string matching a specific regular expression. Multiple
+    definitions cannot be merged.  The regular expression is processed using
+    <literal>builtins.match</literal>.</para></listitem>
+  </varlistentry>
 </variablelist>
 
  </section>
