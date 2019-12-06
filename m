From: "Chloe Kever" <lolbummer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] `lib.strings.intersperse` -> `lib.lists.intersperse`.
Date: Fri, 06 Dec 2019 13:10:09 +0000
Message-ID: <75102.patch.8527821b1a2e@nixpkgs.nixlore.dev>
In-Reply-To: <75102@nixpkgs.nixlore.dev>
References: <75102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75102/commits/8527821b1a2e2c0c85ced38b7f6e96bc53f52097
X-GitHub-Login: pinktrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`intersperse` is defined within `lib.strings` yet does not work for
sintersperse trings, only lists. Furthermore, it only returns a list. There is no
sense in a function that only works with lists being in the strings
library.
---
 lib/default.nix                            |  4 ++--
 lib/lists.nix                              | 17 +++++++++++++++++
 lib/strings.nix                            |  7 ++++---
 nixos/doc/manual/release-notes/rl-2003.xml |  5 +++++
 4 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 8af531525860..93294ea4a629 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -71,14 +71,14 @@ let
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting getOutput getBin
       getLib getDev chooseDevOutputs zipWithNames zip;
-    inherit (lists) singleton forEach foldr fold foldl foldl' imap0 imap1
+    inherit (lists) intersperse singleton forEach foldr fold foldl foldl' imap0 imap1
       concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range partition zipListsWith zipLists
       reverseList listDfs toposort sort naturalSort compareLists take
       drop sublist last init crossLists unique intersectLists
       subtractLists mutuallyExclusive groupBy groupBy';
     inherit (strings) concatStrings concatMapStrings concatImapStrings
-      intersperse concatStringsSep concatMapStringsSep
+      concatStringsSep concatMapStringsSep
       concatImapStringsSep makeSearchPath makeSearchPathOutput
       makeLibraryPath makeBinPath optionalString
       hasInfix hasPrefix hasSuffix stringToCharacters stringAsChars escape
diff --git a/lib/lists.nix b/lib/lists.nix
index f9f30412770a..7639fb57cb79 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -393,6 +393,23 @@ rec {
   reverseList = xs:
     let l = length xs; in genList (n: elemAt xs (l - n - 1)) l;
 
+  /* Place an element between each element of a list
+
+     Type: intersperse :: a -> [a] -> [a]
+
+     Example:
+       intersperse "/" ["usr" "local" "bin"]
+       => ["usr" "/" "local" "/" "bin"].
+  */
+  intersperse =
+    # Separator to add between elements
+    separator:
+    # Input list
+    list:
+    if list == [] || length list == 1
+    then list
+    else tail (lib.concatMap (x: [separator x]) list);
+
   /* Depth-First Search (DFS) for lists `list != []`.
 
      `before a b == true` means that `b` depends on `a` (there's an
diff --git a/lib/strings.nix b/lib/strings.nix
index 6dbb3d3a3e8b..b4659d3a2469 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -54,9 +54,10 @@ rec {
     separator:
     # Input list
     list:
-    if list == [] || length list == 1
+    lib.warn "`lib.strings.intersperse' is deprecated and will be removed. Please use `lib.lists.intersperse'."
+    (if list == [] || length list == 1
     then list
-    else tail (lib.concatMap (x: [separator x]) list);
+    else tail (lib.concatMap (x: [separator x]) list));
 
   /* Concatenate a list of strings with a separator between each element
 
@@ -67,7 +68,7 @@ rec {
         => "usr/local/bin"
   */
   concatStringsSep = builtins.concatStringsSep or (separator: list:
-    concatStrings (intersperse separator list));
+    concatStrings (lib.lists.intersperse separator list));
 
   /* Maps a function over a list of strings and then concatenates the
      result with the specified separator interspersed between
diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index b8af15f59c95..3b5efd6be4bb 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -205,6 +205,11 @@
       This has led to drastically reduced closed sizes for some rust crates since development dependencies are now in the <literal>lib</literal> output.
     </para>
    </listitem>
+   <listitem>
+    <para>
+      <literal>lib.strings.intersperse</literal> has been moved to <literal> lib.lists.intersperse</literal>.
+    </para>
+   </listitem>
    <listitem>
     <para>
      The packages <literal>openobex</literal> and <literal>obexftp</literal>
