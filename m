From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] Add params
Date: Sat, 15 Jul 2017 03:18:31 +0000
Message-ID: <27394.patch.673ad0369df5@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/673ad0369df575bc537f09408ac9402ac6fe548c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 21 +++++++++++++++++----
 lib/docs.nix    | 11 ++++++++++-
 lib/lists.nix   |  7 ++++++-
 3 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index 9bb9e7253284..a15cc85560b7 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -19,10 +19,12 @@ let
   attrsOnly = attrset: lib.filterAttrs (k: v: builtins.isAttrs v) attrset;
 
   docbookFromDoc = { name, pos, libgroupname }: {
-        # MUST match lib/doc.nix's mkDoc function signature
+        # MUST match lib/doc.nix's mkDoc function signaturex
         description,
         examples ? [],
-        type ? false
+        type ? false,
+        params ? [],
+        return ? null
       }:
     let
       exampleDocbook = lib.strings.concatMapStrings ({title, body}:
@@ -39,14 +41,25 @@ let
         <subtitle><literal>${type}</literal></subtitle>
         '';
 
+      paramsDocbook = if params == [] then ""
+        else let
+          paramDocbook = lib.concatMapStrings
+            (param: ''
+              <listitem>
+                <para><parameter>${param.name}</parameter> <type>${param.type}</type> ${param.description}</para>
+              </listitem>
+            '')
+            params;
+        in "<orderedlist>${paramDocbook}</orderedlist>";
+
     in ''
       <section xml:id="fn-${cleanId libgroupname}-${cleanId name}">
-        <title>${name}</title>
+        <title><methodname>${name}</methodname></title>
         ${typeDocbook}
         <para>${mkGithubLink pos.file pos.line}</para>
 
-
         <para>${description}</para>
+        ${paramsDocbook}
 
         ${exampleDocbook}
       </section>
diff --git a/lib/docs.nix b/lib/docs.nix
index 239cf27013cc..1c969b022033 100644
--- a/lib/docs.nix
+++ b/lib/docs.nix
@@ -4,9 +4,18 @@
 
     let
       validate = {
+        # MUST match doc/default.nix's docbookFromDoc function signature
         description,
         examples ? [],
-        type ? false
+        type ? false,
+        params ? [],
+        return ? null
       }: x;
     in validate x;
+
+  mkP = name: type: description:
+    { inherit name type description; };
+
+  mkR = type: description:
+    { inherit type description; };
 }
diff --git a/lib/lists.nix b/lib/lists.nix
index ab32e55984c9..b11cb5739913 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -38,7 +38,12 @@ rec {
       <literal>fold op nul [x_1 x_2 ... x_n] == op x_1 (op x_2 ... (op x_n nul))</literal>.
       (This is Haskell's <literal>foldr</literal>).
     '';
-
+    params = [
+      (mkP "op" "a -> b -> b" "")
+      (mkP "nul" "b" "initial value")
+      (mkP "list" "[a]" "")
+    ];
+    return = mkP "b" "";
     examples =[
       { title = "constructing a concat function with foldr";
         body = ''
