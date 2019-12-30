From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clarify error message of 'assigning to top-level attribute'
Date: Mon, 30 Dec 2019 20:34:38 +0000
Message-ID: <76702.c569788969@nixpkgs.nixlore.dev>
In-Reply-To: <76702@nixpkgs.nixlore.dev>
References: <76702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76702#issuecomment-569788969
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof did you get this error when you tried to add some `options.` to your module?

I think this is most common case. And perhaps we can solve it the other way round - support `options.` inside config. Something like
```
diff --git a/lib/modules.nix b/lib/modules.nix
index 44db77b5d1c..482cba3b4fb 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -120,7 +120,7 @@ rec {
       then { meta = m.meta; }
       else {};
     in
-    if m ? config || m ? options then
+    if m ? config then
       let badAttrs = removeAttrs m ["_file" "key" "disabledModules" "imports" "options" "config" "meta"]; in
       if badAttrs != {} then
         throw "Module `${key}' has an unsupported attribute `${head (attrNames badAttrs)}'. This is caused by assignments to the top-level attr
ibutes `config' or `options'."
@@ -137,8 +137,8 @@ rec {
         key = toString m.key or key;
         disabledModules = m.disabledModules or [];
         imports = m.require or [] ++ m.imports or [];
-        options = {};
-        config = mkMerge [ (removeAttrs m ["_file" "key" "disabledModules" "require" "imports"]) metaSet ];
+        options = m.options or {};
+        config = mkMerge [ (removeAttrs m ["_file" "key" "disabledModules" "require" "imports" "options" ]) metaSet ];
       };
 
   applyIfFunction = key: f: args@{ config, options, lib, ... }: if isFunction f then
```
@nbp @Infinisil what do you think?
