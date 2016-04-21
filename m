From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib: add `packages' option to mkOption, implement `literalPackage*' functions
Date: Thu, 21 Apr 2016 00:10:21 +0000
Message-ID: <14860.patch.7f499ae8a8cc@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860/commits/7f499ae8a8cc24fbd9694cb53b7308bb075d78c9
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows one to specify "related packages" in NixOS that get rendered into
the configuration.nix(5) man page. The interface philosophy is pretty much
stolen from TeX bibliography.
---
 lib/options.nix | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 444ec37e6eaf..a98cd66db65c 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -15,6 +15,7 @@ rec {
     , defaultText ? null # Textual representation of the default, for in the manual.
     , example ? null # Example value used in the manual.
     , description ? null # String describing the option.
+    , packages ? [] # Related packages to be specified with `literalPackages*' functions
     , type ? null # Option type, providing type-checking and value merging.
     , apply ? null # Function that converts the option value to something else.
     , internal ? null # Whether the option is for NixOS developers only.
@@ -77,6 +78,16 @@ rec {
   getValues = map (x: x.value);
   getFiles = map (x: x.file);
 
+  # Generate DocBook documentation for a list of packages
+  packageListToDocString = packages:
+    let
+      describePkg = n: p:
+          "<listitem>"
+        + "<para><option>${n}</option> (${p.name}): ${p.meta.description or "???"}.</para>"
+        # Lots of `longDescription's break DocBook, so we just wrap them into <programlisting>
+        + optionalString (p.meta ? longDescription) "\n<programlisting>${p.meta.longDescription}</programlisting>"
+        + "</listitem>";
+    in "<itemizedlist>${concatStringsSep "\n" (map ({name, value}: describePkg name value) packages)}</itemizedlist>";
 
   # Generate documentation template from the list of option declaration like
   # the set generated with filterOptionSets.
@@ -87,16 +98,17 @@ rec {
       let
         docOption = rec {
           name = showOption opt.loc;
-          description = opt.description or (throw "Option `${name}' has no description.");
+          description = (opt.description or (throw "Option `${name}' has no description."))
+                      + optionalString (opt ? packages && opt.packages != []) "\n\n${packageListToDocString opt.packages}";
           declarations = filter (x: x != unknownModule) opt.declarations;
           internal = opt.internal or false;
           visible = opt.visible or true;
           readOnly = opt.readOnly or false;
           type = opt.type.name or null;
         }
-        // (if opt ? example then { example = scrubOptionValue opt.example; } else {})
-        // (if opt ? default then { default = scrubOptionValue opt.default; } else {})
-        // (if opt ? defaultText then { default = opt.defaultText; } else {});
+        // (optionalAttrs (opt ? example)     { example = scrubOptionValue opt.example; })
+        // (optionalAttrs (opt ? default)     { default = scrubOptionValue opt.default; })
+        // (optionalAttrs (opt ? defaultText) { default = opt.defaultText; });
 
         subOptions =
           let ss = opt.type.getSubOptions opt.loc;
@@ -124,6 +136,14 @@ rec {
      functions. */
   literalExample = text: { _type = "literalExample"; inherit text; };
 
+  /* For use in the ‘packages’ option attribute. */
+  literalPackage' = pkgs: n: p: nameValuePair "${optionalString (n != "") (n + ".")}${p}" (getAttrFromPath (splitString "." p) pkgs);
+
+  literalPackages' = pkgs: n: l: map (literalPackage' pkgs n) l;
+
+  literalPackage = pkgs: n: literalPackage' { inherit pkgs; } "" n;
+
+  literalPackages = pkgs: l: literalPackages' { inherit pkgs; } "" l;
 
   /* Helper functions. */
   showOption = concatStringsSep ".";
