From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/doc: push all the `enable*' options to the top of the configuration.nix(5) manual page
Date: Thu, 21 Apr 2016 00:10:20 +0000
Message-ID: <14860.patch.3c89e4d17be4@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860/commits/3c89e4d17be4c3baf8602216322629dce5670a21
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 86a39322ba51..569b2942d37c 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -15,14 +15,6 @@ let
     else if builtins.isFunction x then "<function>"
     else x;
 
-  # Clean up declaration sites to not refer to the NixOS source tree.
-  optionsList' = flip map optionsList (opt: opt // {
-    declarations = map stripAnyPrefixes opt.declarations;
-  }
-  // optionalAttrs (opt ? example) { example = substFunction opt.example; }
-  // optionalAttrs (opt ? default) { default = substFunction opt.default; }
-  // optionalAttrs (opt ? type) { type = substFunction opt.type; });
-
   # We need to strip references to /nix/store/* from options,
   # including any `extraSources` if some modules came from elsewhere,
   # or else the build will fail.
@@ -32,8 +24,25 @@ let
   prefixesToStrip = map (p: "${toString p}/") ([ ../../.. ] ++ extraSources);
   stripAnyPrefixes = flip (fold removePrefix) prefixesToStrip;
 
+  # Clean up declaration sites to not refer to the NixOS source tree.
+  optionsList' = flip map optionsList (opt: opt // {
+    declarations = map stripAnyPrefixes opt.declarations;
+  }
+  // optionalAttrs (opt ? example) { example = substFunction opt.example; }
+  // optionalAttrs (opt ? default) { default = substFunction opt.default; }
+  // optionalAttrs (opt ? type) { type = substFunction opt.type; });
+
+  # Custom "less" that pushes up all the things ending in ".enable*"
+  isEnable = x: hasPrefix "enable" (last (splitString "." x));
+  enableFirst = a: b: if       isEnable a && !isEnable b then true
+                      else if !isEnable a &&  isEnable b then false
+                      else a < b;
+
+  # Customly sort option list for the man page.
+  optionsList'' = sort (a: b: enableFirst a.name b.name) optionsList';
+
   # Convert the list of options into an XML file.
-  optionsXML = builtins.toFile "options.xml" (builtins.toXML optionsList');
+  optionsXML = builtins.toFile "options.xml" (builtins.toXML optionsList'');
 
   optionsDocBook = runCommand "options-db.xml" {} ''
     optionsXML=${optionsXML}
