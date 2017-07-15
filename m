From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] Make good links to sections
Date: Sat, 15 Jul 2017 03:18:30 +0000
Message-ID: <27394.patch.81ad920f0517@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/81ad920f051739175dc626c7602947fbff78564f
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index 59bd03e5a378..9bb9e7253284 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -9,6 +9,8 @@ let
       ghUrl = "${rootUrl}${commitHash}/${filePath}#L${toString line}";
     in "<link xlink:href=\"${ghUrl}\">${filePath}:${toString line}</link>";
 
+  cleanId = lib.strings.replaceChars [ "'" ] [ "-prime" ];
+
   pkgs = import ./.. { };
   lib = pkgs.lib;
   sources = lib.sourceFilesBySuffices ./. [".xml"];
@@ -16,7 +18,7 @@ let
 
   attrsOnly = attrset: lib.filterAttrs (k: v: builtins.isAttrs v) attrset;
 
-  docbookFromDoc = { name, pos }: {
+  docbookFromDoc = { name, pos, libgroupname }: {
         # MUST match lib/doc.nix's mkDoc function signature
         description,
         examples ? [],
@@ -38,7 +40,7 @@ let
         '';
 
     in ''
-      <section>
+      <section xml:id="fn-${cleanId libgroupname}-${cleanId name}">
         <title>${name}</title>
         ${typeDocbook}
         <para>${mkGithubLink pos.file pos.line}</para>
@@ -53,22 +55,22 @@ let
 
 
 
-  libSetDocFragments = libset: lib.mapAttrsToList
+  libSetDocFragments = libgroupname: libset: lib.mapAttrsToList
     (name: value:
       let
         pos = builtins.unsafeGetAttrPos name libset;
-      in docbookFromDoc { inherit pos name; } value
+      in docbookFromDoc { inherit pos name libgroupname; } value
     )
     (if builtins.hasAttr "docs" libset then libset.docs else {});
 
   libDocFragments = lib.mapAttrsToList
     (name: value:
       let
-        docs = (lib.strings.concatStrings (libSetDocFragments value));
+        docs = (lib.strings.concatStrings (libSetDocFragments name value));
       in if builtins.stringLength docs == 0
       then ""
       else ''
-        <section>
+        <section xml:id="fn-${cleanId name}">
           <title>${name}</title>
 
           ${docs}
