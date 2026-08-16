From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib.options: add optionToDoc
Date: Sun, 16 Aug 2026 16:10:56 +0000
Message-ID: <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/b8604bf5f45cb0e19e9fa8723130b6897cd1156a
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816161056.CaTht-cFSHiLCMrVOECt5MswN-fIOh6FwDDMmFJ7a2I@z>

---
 lib/default.nix |   2 +
 lib/options.nix | 350 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 352 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index c7bc8d04be75..b80a084e320a 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -535,6 +535,8 @@ let
         getFiles
         optionAttrSetToDocList
         optionAttrSetToDocList'
+        optionToDoc
+        optionToDoc'
         scrubOptionValue
         literalExpression
         showOption
diff --git a/lib/options.nix b/lib/options.nix
index 968995a38a17..e7c829a2de11 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -9,6 +9,7 @@ let
     concatLists
     concatMap
     concatMapStringsSep
+    elem
     filter
     foldl'
     head
@@ -27,21 +28,33 @@ let
     ;
   inherit (lib.attrsets)
     attrByPath
+    attrNames
     attrValues
     catAttrs
+    foldlAttrs
+    mapAttrs'
+    mapAttrsToList
+    nameValuePair
     optionalAttrs
     showAttrPath
     ;
   inherit (lib.strings)
     concatMapStrings
     concatStringsSep
+    escapeURL
+    hasPrefix
+    isStringLike
+    replaceStrings
+    toLower
     ;
   inherit (lib.types)
     mkOptionType
     ;
   inherit (lib.lists)
     last
+    remove
     toList
+    unique
     ;
   prioritySuggestion = ''
     Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
@@ -52,6 +65,219 @@ let
     ((opt.type or { }).emptyValue or { }) ? value && (opt.type or { }).getSubModules or null == null;
 
   hasOptionDefault = opt: opt ? defaultText || opt ? default || hasEmptyValueDefault opt;
+
+  isJsonValue =
+    v:
+    let
+      t = builtins.typeOf v;
+    in
+    elem t [
+      "null"
+      "bool"
+      "int"
+      "float"
+      "string"
+    ]
+    || (t == "list" && all isJsonValue v)
+    || (
+      t == "set" && !isDerivation v && !isStringLike v && !v ? _type && all isJsonValue (attrValues v)
+    );
+
+  flattenAnyOf = list: unique (concatMap (s: if s ? anyOf then flattenAnyOf s.anyOf else [ s ]) list);
+
+  escapeJsonPointer = s: escapeURL (replaceStrings [ "~" "/" ] [ "~0" "~1" ] s);
+
+  primitiveTypes = {
+    str = "string";
+    nonemptystr = "string";
+    singlelinestr = "string";
+    separatedstring = "string";
+    lines = "string";
+    path = "string";
+    package = "string";
+    int = "integer";
+    intbetween = "integer";
+    unsignedint = "integer";
+    positiveint = "integer";
+    bool = "boolean";
+    boolbyor = "boolean";
+    float = "number";
+    numberbetween = "number";
+    numbernonnegative = "number";
+    numberpositive = "number";
+  };
+
+  enumJsonTypes = {
+    string = "string";
+    int = "integer";
+    bool = "boolean";
+  };
+
+  typeToSchema =
+    mode:
+    let
+      mkLeaf = schema: {
+        inherit schema;
+        referenced = [ ];
+        defs = { };
+      };
+      mkRef = d: {
+        schema."$ref" = "#/$defs/${escapeJsonPointer d}";
+      };
+      combineAnyOf = results: {
+        schema.anyOf = flattenAnyOf (map (r: r.schema) results);
+        referenced = concatMap (r: r.referenced) results;
+        defs = foldl' (acc: r: acc // r.defs) { } results;
+      };
+      go =
+        seen: type: subDocs:
+        let
+          name = toLower (type.name or "");
+          desc = type.description or (type.name or "");
+          nested = type.nestedTypes or { };
+        in
+        if desc != "" && elem type seen then
+          (mkRef desc)
+          // {
+            referenced = [ desc ];
+            defs = { };
+          }
+        else
+          let
+            seen' = seen ++ [ type ];
+            elemRes = if nested ? elemType then go seen' nested.elemType subDocs else mkLeaf { };
+            subRes = {
+              schema = subDocs.schema or subDocs;
+              defs = subDocs.defs or { };
+              referenced = subDocs.referenced or [ ];
+            };
+
+            primType =
+              primitiveTypes.${name} or (
+                if hasPrefix "strmatching " name || hasPrefix "passwdentry " name then
+                  "string"
+                else if hasPrefix "unsignedint" name || hasPrefix "signedint" name then
+                  "integer"
+                else
+                  null
+              );
+
+            base =
+              if primType != null then
+                mkLeaf { type = primType; }
+              else if name == "enum" then
+                let
+                  vals = type.functor.payload.values or [ ];
+                  t = builtins.typeOf (head vals);
+                in
+                mkLeaf (
+                  {
+                    enum = vals;
+                  }
+                  // optionalAttrs (vals != [ ] && enumJsonTypes ? ${t} && all (v: builtins.typeOf v == t) vals) {
+                    type = enumJsonTypes.${t};
+                  }
+                )
+              else if name == "nullor" then
+                if
+                  elemRes.schema ? type && isString elemRes.schema.type && attrNames elemRes.schema == [ "type" ]
+                then
+                  elemRes
+                  // {
+                    schema.type = [
+                      elemRes.schema.type
+                      "null"
+                    ];
+                  }
+                else
+                  combineAnyOf [
+                    (mkLeaf { type = "null"; })
+                    elemRes
+                  ]
+              else if name == "either" then
+                combineAnyOf [
+                  (go seen' nested.left { })
+                  (go seen' nested.right { })
+                ]
+              else if name == "coercedto" then
+                if mode == "output" then
+                  go seen' nested.finalType subDocs
+                else
+                  combineAnyOf [
+                    (go seen' nested.coercedType { })
+                    (go seen' nested.finalType subDocs)
+                  ]
+              else if name == "listof" then
+                elemRes
+                // {
+                  schema = {
+                    type = "array";
+                    items = elemRes.schema;
+                  };
+                }
+              else if name == "attrsof" || name == "lazyattrsof" then
+                elemRes
+                // {
+                  schema = {
+                    type = "object";
+                    additionalProperties = elemRes.schema;
+                  };
+                }
+              else if name == "attrs" then
+                mkLeaf {
+                  type = "object";
+                  additionalProperties = true;
+                }
+              else if name == "attrtag" then
+                subRes
+                // {
+                  schema.oneOf = mapAttrsToList (tagName: tagSchema: {
+                    type = "object";
+                    properties.${tagName} = tagSchema;
+                    required = [ tagName ];
+                    additionalProperties = false;
+                  }) (subRes.schema.properties or { });
+                }
+              else if name == "submodule" then
+                let
+                  rawFf = nested.freeformType or null;
+                  ffType =
+                    if rawFf != null && toLower (rawFf.name or "") == "nullor" && rawFf.nestedTypes ? elemType then
+                      rawFf.nestedTypes.elemType
+                    else
+                      rawFf;
+                  ffRes = if ffType != null then go seen' ffType { } else mkLeaf { };
+                in
+                {
+                  schema = {
+                    type = "object";
+                  }
+                  // subRes.schema
+                  // {
+                    additionalProperties = if ffType == null then false else ffRes.schema.additionalProperties or true;
+                  };
+                  defs = subRes.defs // ffRes.defs;
+                  referenced = subRes.referenced ++ ffRes.referenced;
+                }
+              else if name == "functionto" then
+                mkLeaf { }
+              else if nested ? elemType then
+                elemRes
+              else
+                subRes;
+          in
+          if desc != "" && elem desc base.referenced then
+            (mkRef desc)
+            // {
+              referenced = remove desc base.referenced;
+              defs = base.defs // {
+                ${desc} = base.schema;
+              };
+            }
+          else
+            base;
+    in
+    go [ ];
 in
 rec {
 
@@ -678,6 +904,130 @@ rec {
       empty = [ ];
     } options;
 
+  /**
+    Generate a JSON Schema (Draft 2020-12) attribute set from evaluated module options.
+    Equivalent to `optionToDoc' { }`.
+
+    # Type
+
+    ```
+    optionToDoc :: (OptionSet | Option) -> AttrSet
+    ```
+  */
+  optionToDoc = optionToDoc' { };
+
+  /**
+    Generate a JSON Schema (Draft 2020-12) attribute set from evaluated module options
+    using static option declarations (`getSubOptions`).
+
+    # Inputs
+
+    `mode` (optional, default `"input"`)
+
+    : When `"input"`, only options without defaults are in `required` and `coercedTo` accepts both types.
+      When `"output"`, all evaluated options are in `required` and `coercedTo` resolves to its final type.
+
+    `xExtensions` (optional, default `true`)
+
+    : When `true`, Nix-specific annotations are prefixed with `x-` (`x-nixType`, `x-defaultText`,
+      `x-declarations`, etc.) following OpenAPI extension conventions.
+      When `false`, bare attribute names are used.
+
+    `options`
+
+    : Evaluated module options attribute set (e.g. `(evalModules { ... }).options`).
+
+    # Type
+
+    ```
+    optionToDoc' :: { mode ? String, xExtensions ? Bool } -> (OptionSet | Option) -> AttrSet
+    ```
+  */
+  optionToDoc' =
+    {
+      mode ? "input",
+      xExtensions ? true,
+    }:
+    assert elem mode [
+      "input"
+      "output"
+    ];
+    assert isBool xExtensions;
+    options:
+    let
+      ext = name: if xExtensions then "x-${name}" else name;
+      res = foldOptionSet {
+        onOption =
+          doc: subDocs: opt:
+          let
+            tRes = typeToSchema mode opt.type subDocs;
+            defaultVal =
+              if opt ? default then
+                { inherit (opt) default; }
+              else if !(opt ? defaultText) && hasEmptyValueDefault opt then
+                { default = opt.type.emptyValue.value; }
+              else
+                { };
+            extFields = {
+              nixType = doc.type;
+              inherit (doc) declarations internal visible;
+            }
+            // optionalAttrs (doc ? default) { defaultText = doc.default; }
+            // optionalAttrs (doc ? example) { inherit (doc) example; }
+            // optionalAttrs (doc ? relatedPackages) { inherit (doc) relatedPackages; };
+            schema =
+              tRes.schema
+              // {
+                inherit (doc) readOnly;
+              }
+              // optionalAttrs (doc.description != null) { inherit (doc) description; }
+              // optionalAttrs (defaultVal ? default && isJsonValue defaultVal.default) defaultVal
+              // optionalAttrs (opt ? example && isJsonValue opt.example) { examples = [ opt.example ]; }
+              // mapAttrs' (n: nameValuePair (ext n)) extFields;
+          in
+          {
+            inherit schema;
+            inherit (tRes) defs;
+          };
+        onAttrSet =
+          recurse: set:
+          let
+            clean = removeAttrs set [
+              "_module"
+              "_freeformOptions"
+            ];
+            childResults = mapAttrs (_: recurse) clean;
+            req = filter (
+              n:
+              let
+                opt = clean.${n};
+              in
+              isOption opt && (mode == "output" || !hasOptionDefault opt)
+            ) (attrNames clean);
+          in
+          {
+            schema = {
+              type = "object";
+              properties = mapAttrs (_: r: r.schema) childResults;
+            }
+            // optionalAttrs (req != [ ]) { required = req; };
+            defs = foldlAttrs (
+              acc: _: r:
+              acc // r.defs
+            ) { } childResults;
+          };
+        empty = {
+          schema = { };
+          defs = { };
+        };
+      } options;
+    in
+    {
+      "$schema" = "https://json-schema.org/draft/2020-12/schema";
+      "$defs" = res.defs;
+    }
+    // res.schema;
+
   /**
     This function recursively removes all derivation attributes from
     `x` except for the `name` attribute.
