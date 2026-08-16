From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] lib.options: add optionToDoc
Date: Sun, 16 Aug 2026 16:10:56 +0000
Message-ID: <553364.patch.da2ef19072ce@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/da2ef19072ce98e8cc3f39ca9660d82e62a3c850
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    |   2 +
 lib/options.nix    | 365 ++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 484 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 851 insertions(+)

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
index 871f923c8045..eb2fe2a411c1 100644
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
@@ -27,21 +28,30 @@ let
     ;
   inherit (lib.attrsets)
     attrByPath
+    attrNames
     attrValues
     catAttrs
+    foldlAttrs
     optionalAttrs
     showAttrPath
     ;
   inherit (lib.strings)
     concatMapStrings
     concatStringsSep
+    hasInfix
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
@@ -683,6 +693,361 @@ rec {
       empty = [ ];
     } options;
 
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
+  escapeJsonPointer = replaceStrings [ "~" "/" ] [ "~0" "~1" ];
+
+  typeToSchema' =
+    seen: type: subDocs:
+    let
+      name = toLower (type.name or "");
+      desc = type.description or (type.name or "");
+      nested = type.nestedTypes or { };
+      mkRef = desc: {
+        schema = {
+          "$ref" = "#/$defs/${escapeJsonPointer desc}";
+        };
+      };
+    in
+    if desc != "" && elem type seen then
+      (mkRef desc)
+      // {
+        referenced = [ desc ];
+        defs = { };
+      }
+    else
+      let
+        seen' = seen ++ [ type ];
+        elemRes =
+          if nested ? elemType then
+            typeToSchema' seen' nested.elemType subDocs
+          else
+            {
+              schema = { };
+              referenced = [ ];
+              defs = { };
+            };
+
+        mkLeaf = schema: {
+          inherit schema;
+          referenced = [ ];
+          defs = { };
+        };
+
+        combineAnyOf = results: {
+          schema = {
+            anyOf = flattenAnyOf (map (r: r.schema) results);
+          };
+          referenced = concatMap (r: r.referenced) results;
+          defs = foldl' (acc: r: acc // r.defs) { } results;
+        };
+
+        base =
+          if hasInfix "int" name then
+            mkLeaf {
+              type = "integer";
+            }
+          else if hasPrefix "bool" name then
+            mkLeaf {
+              type = "boolean";
+            }
+          else if hasInfix "float" name || hasInfix "number" name then
+            mkLeaf {
+              type = "number";
+            }
+          else if
+            hasInfix "str" name
+            || elem name [
+              "lines"
+              "path"
+              "package"
+            ]
+          then
+            mkLeaf {
+              type = "string";
+            }
+          else if name == "enum" then
+            let
+              vals = type.functor.payload.values or [ ];
+            in
+            mkLeaf (
+              {
+                enum = vals;
+              }
+              // optionalAttrs (all isString vals) {
+                type = "string";
+              }
+              // optionalAttrs (all isInt vals) {
+                type = "integer";
+              }
+              // optionalAttrs (all isBool vals) {
+                type = "boolean";
+              }
+            )
+          else if name == "nullor" then
+            combineAnyOf [
+              (mkLeaf { type = "null"; })
+              elemRes
+            ]
+          else if name == "either" then
+            combineAnyOf [
+              (typeToSchema' seen' nested.left { })
+              (typeToSchema' seen' nested.right { })
+            ]
+          else if name == "coercedto" then
+            combineAnyOf [
+              (typeToSchema' seen' nested.coercedType { })
+              (typeToSchema' seen' nested.finalType subDocs)
+            ]
+          else if name == "listof" then
+            elemRes
+            // {
+              schema = {
+                type = "array";
+                items = elemRes.schema;
+              };
+            }
+          else if hasInfix "attrsof" name then
+            elemRes
+            // {
+              schema = {
+                type = "object";
+                additionalProperties = elemRes.schema;
+              };
+            }
+          else if name == "attrs" then
+            mkLeaf {
+              type = "object";
+              additionalProperties = true;
+            }
+          else if name == "submodule" then
+            let
+              ffRes =
+                if nested ? freeformType && nested.freeformType.nestedTypes ? elemType then
+                  typeToSchema' seen' nested.freeformType.nestedTypes.elemType { }
+                else
+                  null;
+              freeform =
+                if !nested ? freeformType then
+                  false
+                else if ffRes != null then
+                  ffRes.schema
+                else
+                  true;
+            in
+            {
+              schema = (subDocs.schema or subDocs) // {
+                additionalProperties = freeform;
+              };
+              defs = (subDocs.defs or { }) // (if ffRes != null then ffRes.defs else { });
+              referenced = (subDocs.referenced or [ ]) ++ (if ffRes != null then ffRes.referenced else [ ]);
+            }
+          else if nested ? elemType then
+            elemRes
+          else
+            {
+              schema = subDocs.schema or subDocs;
+              defs = subDocs.defs or { };
+              referenced = subDocs.referenced or [ ];
+            };
+
+        isReferenced = desc != "" && elem desc base.referenced;
+      in
+      if isReferenced then
+        (mkRef desc)
+        // {
+          referenced = remove desc base.referenced;
+          defs = base.defs // {
+            ${desc} = base.schema;
+          };
+        }
+      else
+        base;
+
+  typeToSchema = typeToSchema' [ ];
+
+  /**
+    Generate documentation template as a JSON Schema compatible attribute set preserving module option structure.
+
+    # Inputs
+
+    `options`
+
+    : Evaluated module options attribute set (e.g. `(evalModules { ... }).options`).
+
+    # Type
+
+    ```
+    optionToDoc :: (OptionSet | Option) -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+    ## Generate option documentation
+
+    ```nix
+    optionToDoc (evalModules { modules = [ module ]; }).options
+    => {
+      "$schema" = "https://json-schema.org/draft/2020-12/schema";
+      "$defs" = { };
+      type = "object";
+      properties = {
+        boot = {
+          type = "object";
+          properties = {
+            enable = {
+              default = false;
+              description = "Enable boot";
+              readOnly = false;
+              type = "boolean";
+              x-declarations = [ ];
+              x-defaultText = { _type = "literalExpression"; text = "false"; };
+              x-internal = false;
+              x-nixType = "boolean";
+              x-visible = true;
+            };
+          };
+        };
+      };
+    }
+    ```
+    :::
+  */
+  optionToDoc = optionToDoc' { };
+
+  /**
+    Generate documentation template as a JSON Schema compatible attribute set preserving module option structure,
+    with configurable schema generation parameters.
+
+    # Inputs
+
+    `mode` (optional, default `"input"`)
+
+    : When `"input"`, only options without defaults are marked in `required`.
+      When `"output"`, all evaluated options are marked in `required`.
+
+    `xExtensions` (optional, default `true`)
+
+    : When `true`, Nix-specific non-standard JSON Schema fields are prefixed with `x-`
+      (e.g. `x-nixType`, `x-defaultText`, `x-declarations`) adhering to OpenAPI and
+      strict JSON Schema extension conventions.
+      When `false`, bare names (`nixType`, `defaultText`, `declarations`) are used.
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
+      nonStandardKeys = [
+        "type"
+        "default"
+        "declarations"
+        "internal"
+        "visible"
+        "example"
+        "relatedPackages"
+      ];
+      res = foldOptionSet {
+        onOption =
+          doc: subDocs: opt:
+          let
+            tRes = typeToSchema' [ ] opt.type subDocs;
+            schema =
+              removeAttrs doc (nonStandardKeys ++ optional (doc.description == null) "description")
+              // tRes.schema
+              // optionalAttrs (opt ? default && isJsonValue opt.default) { default = opt.default; }
+              // optionalAttrs (doc ? default) { ${ext "defaultText"} = doc.default; }
+              // optionalAttrs (doc ? example) { ${ext "example"} = doc.example; }
+              // optionalAttrs (doc ? relatedPackages) { ${ext "relatedPackages"} = doc.relatedPackages; }
+              // {
+                ${ext "nixType"} = doc.type;
+                ${ext "declarations"} = doc.declarations;
+                ${ext "internal"} = doc.internal;
+                ${ext "visible"} = doc.visible;
+              };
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
+              isOption opt && (if mode == "output" then true else !hasOptionDefault opt)
+            ) (attrNames clean);
+            properties = mapAttrs (_: r: r.schema) childResults;
+            defs = foldlAttrs (
+              acc: _: r:
+              acc // r.defs
+            ) { } childResults;
+          in
+          {
+            schema = {
+              type = "object";
+              inherit properties;
+            }
+            // optionalAttrs (req != [ ]) {
+              required = req;
+            };
+            inherit defs;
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
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e44bf7cee071..27dcfdf642ce 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -92,6 +92,8 @@ let
     nameValuePair
     optionalDrvAttr
     optionAttrSetToDocList
+    optionToDoc
+    optionToDoc'
     overrideExisting
     packagesFromDirectoryRecursive
     pipe
@@ -3571,6 +3573,488 @@ runTests {
     ];
   };
 
+  testOptionToDoc = {
+    expr =
+      let
+        module = {
+          options.boot.enable = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = "Enable boot";
+          };
+          options.services.nginx.virtualHosts = lib.mkOption {
+            type = lib.types.attrsOf (
+              lib.types.submodule {
+                options.enableSSL = lib.mkOption {
+                  type = lib.types.bool;
+                  default = false;
+                  description = "Enable SSL";
+                };
+              }
+            );
+            default = { };
+            description = "Virtual hosts";
+          };
+          options.tagTest = lib.mkOption {
+            type = lib.types.attrTag {
+              tagA = lib.mkOption {
+                type = lib.types.bool;
+                default = false;
+                description = "Tag A";
+              };
+            };
+            description = "AttrTag test option";
+          };
+          options.freeformSub = lib.mkOption {
+            type = lib.types.submodule {
+              freeformType = lib.types.attrsOf lib.types.str;
+              options.inner = lib.mkOption {
+                type = lib.types.str;
+              };
+            };
+          };
+          options.freeformOpenSub = lib.mkOption {
+            type = lib.types.submodule {
+              freeformType = lib.types.attrs;
+            };
+          };
+        };
+        options = (evalModules { modules = [ module ]; }).options;
+        optionDoc = optionToDoc options;
+        docList = optionAttrSetToDocList options;
+      in
+      {
+        # Top-level container schema
+        hasDefs = optionDoc ? "$defs" && optionDoc."$defs" == { };
+        hasSchema = optionDoc ? "$schema";
+        isObject = optionDoc.type == "object";
+
+        # Intermediate object schema verification
+        intermediateIsObject = optionDoc.properties.boot.type == "object";
+
+        # Standard option schema verification (no loc, no name)
+        bootEnableDescription = optionDoc.properties.boot.properties.enable.description;
+        bootEnableType = optionDoc.properties.boot.properties.enable.type;
+        bootEnableNixType = optionDoc.properties.boot.properties.enable."x-nixType";
+        bootEnableDefault = optionDoc.properties.boot.properties.enable.default;
+        bootEnableDefaultText = optionDoc.properties.boot.properties.enable."x-defaultText".text;
+        bootEnableHasNoLoc = !(optionDoc.properties.boot.properties.enable ? loc);
+        bootEnableHasNoName = !(optionDoc.properties.boot.properties.enable ? name);
+        bootEnableReadOnly = optionDoc.properties.boot.properties.enable.readOnly;
+        bootEnableDeclarations = optionDoc.properties.boot.properties.enable."x-declarations";
+
+        # Submodule nesting via additionalProperties (for attrsOf submodule)
+        vhostDescription =
+          optionDoc.properties.services.properties.nginx.properties.virtualHosts.description;
+        vhostType = optionDoc.properties.services.properties.nginx.properties.virtualHosts.type;
+        vhostNixType = optionDoc.properties.services.properties.nginx.properties.virtualHosts."x-nixType";
+        vhostSubOptionType =
+          optionDoc.properties.services.properties.nginx.properties.virtualHosts.additionalProperties.properties.enableSSL.type;
+
+        # attrTag nesting
+        attrTagDescription = optionDoc.properties.tagTest.description;
+        attrTagSubOptionType = optionDoc.properties.tagTest.properties.tagA.type;
+
+        # Freeform submodule additionalProperties & required
+        freeformAdditionalType = optionDoc.properties.freeformSub.additionalProperties.type;
+        freeformInnerType = optionDoc.properties.freeformSub.properties.inner.type;
+        freeformRequired = optionDoc.properties.freeformSub.required;
+        freeformOpenAdditionalProps = optionDoc.properties.freeformOpenSub.additionalProperties;
+
+        # Parity check: verify foldOptionSet preserves optionAttrSetToDocList traversal
+        docListCount = length docList;
+      };
+    expected = {
+      hasDefs = true;
+      hasSchema = true;
+      isObject = true;
+      intermediateIsObject = true;
+      bootEnableDescription = "Enable boot";
+      bootEnableType = "boolean";
+      bootEnableNixType = "boolean";
+      bootEnableDefault = false;
+      bootEnableDefaultText = "false";
+      bootEnableHasNoLoc = true;
+      bootEnableHasNoName = true;
+      bootEnableReadOnly = false;
+      bootEnableDeclarations = [ ];
+
+      vhostDescription = "Virtual hosts";
+      vhostType = "object";
+      vhostNixType = "attribute set of (submodule)";
+      vhostSubOptionType = "boolean";
+
+      attrTagDescription = "AttrTag test option";
+      attrTagSubOptionType = "boolean";
+
+      freeformAdditionalType = "string";
+      freeformInnerType = "string";
+      freeformRequired = [ "inner" ];
+      freeformOpenAdditionalProps = true;
+
+      docListCount = 24;
+    };
+  };
+
+  testOptionToDocComplex = {
+    expr =
+      let
+        eval = evalModules {
+          modules = [
+            {
+              options.nested = lib.mkOption {
+                type = lib.types.submodule {
+                  freeformType = lib.types.attrsOf lib.types.str;
+                  options.foo = lib.mkOption { type = lib.types.str; };
+                };
+              };
+              options.services.server = lib.mkOption {
+                type = lib.types.submodule {
+                  options = {
+                    port = lib.mkOption {
+                      type = lib.types.port;
+                      default = 8080;
+                    };
+                    tls = lib.mkOption {
+                      type = lib.types.nullOr (
+                        lib.types.submodule {
+                          options = {
+                            cert = lib.mkOption { type = lib.types.path; };
+                            key = lib.mkOption { type = lib.types.path; };
+                          };
+                        }
+                      );
+                      default = null;
+                    };
+                  };
+                };
+              };
+              options.coerced = lib.mkOption {
+                type = lib.types.coercedTo lib.types.int toString lib.types.str;
+              };
+              options.backends = lib.mkOption {
+                type = lib.types.listOf (
+                  lib.types.submodule {
+                    options = {
+                      host = lib.mkOption { type = lib.types.str; };
+                      weight = lib.mkOption {
+                        type = lib.types.int;
+                        default = 1;
+                      };
+                    };
+                  }
+                );
+                default = [ ];
+              };
+              options.mode = lib.mkOption {
+                type = lib.types.enum [
+                  "round-robin"
+                  "least-conn"
+                  "ip-hash"
+                ];
+                default = "round-robin";
+              };
+              options.timeout = lib.mkOption {
+                type = lib.types.either lib.types.int lib.types.str;
+                default = 30;
+              };
+              options.tags = lib.mkOption {
+                type = lib.types.unique { message = "must be unique"; } (lib.types.listOf lib.types.str);
+                default = [ "prod" ];
+              };
+              options.plainAttrs = lib.mkOption {
+                type = lib.types.attrs;
+                default = { };
+              };
+              options.noDesc = lib.mkOption {
+                type = lib.types.bool;
+                default = true;
+              };
+              options.multiOption = lib.mkOption {
+                type = lib.types.oneOf [
+                  lib.types.int
+                  lib.types.str
+                  lib.types.bool
+                ];
+              };
+              options.readOnlyOpt = lib.mkOption {
+                type = lib.types.int;
+                default = 42;
+                readOnly = true;
+              };
+              options.packageOption = lib.mkOption {
+                type = lib.types.package;
+                default = {
+                  type = "derivation";
+                  name = "dummy";
+                  outPath = "/nix/store/dummy";
+                };
+              };
+            }
+            {
+              # Options declared in submodule config must not leak into static schema of `nested`:
+              nested = _: {
+                options.bar = lib.mkOption { };
+                config.foo = "foo";
+              };
+              services.server.port = 9000;
+              backends = [ { host = "127.0.0.1"; } ];
+            }
+          ];
+        };
+        doc = optionToDoc eval.options;
+      in
+      {
+        hasSchema = doc ? "$schema";
+        hasDefs = doc ? "$defs";
+        rootRequired = doc.required;
+
+        nestedFooType = doc.properties.nested.properties.foo.type;
+        nestedFooRequired = doc.properties.nested.required;
+        nestedAdditionalType = doc.properties.nested.additionalProperties.type;
+        # Dynamic options declared in config do not appear in the static options schema:
+        nestedHasNoBar = !(doc.properties.nested.properties ? bar);
+
+        serverPortDefault = doc.properties.services.properties.server.properties.port.default;
+        serverPortType = doc.properties.services.properties.server.properties.port.type;
+        serverTlsAnyOfCount = length doc.properties.services.properties.server.properties.tls.anyOf;
+        serverTlsCertType =
+          (lib.last doc.properties.services.properties.server.properties.tls.anyOf).properties.cert.type;
+        serverTlsCertAdditionalProps =
+          (lib.last doc.properties.services.properties.server.properties.tls.anyOf).additionalProperties;
+
+        coercedAnyOfCount = length doc.properties.coerced.anyOf;
+
+        backendsType = doc.properties.backends.type;
+        backendsItemAdditionalProps = doc.properties.backends.items.additionalProperties;
+        backendsItemRequired = doc.properties.backends.items.required;
+
+        modeEnum = doc.properties.mode.enum;
+        modeDefault = doc.properties.mode.default;
+
+        timeoutAnyOfCount = length doc.properties.timeout.anyOf;
+        timeoutDefault = doc.properties.timeout.default;
+
+        tagsType = doc.properties.tags.type;
+        tagsItemType = doc.properties.tags.items.type;
+        tagsDefault = doc.properties.tags.default;
+
+        multiOptionAnyOfCount = length doc.properties.multiOption.anyOf;
+        multiOptionTypes = map (s: s.type) doc.properties.multiOption.anyOf;
+
+        plainAttrsAdditionalProps = doc.properties.plainAttrs.additionalProperties;
+        noDescHasDescription = doc.properties.noDesc ? description;
+        readOnlyOptIsReadOnly = doc.properties.readOnlyOpt.readOnly;
+        packageHasNoDefault = !(doc.properties.packageOption ? default);
+        packageHasDefaultText = doc.properties.packageOption ? "x-defaultText";
+        packageType = doc.properties.packageOption.type;
+      };
+    expected = {
+      hasSchema = true;
+      hasDefs = true;
+      rootRequired = [
+        "coerced"
+        "multiOption"
+        "nested"
+      ];
+
+      nestedFooType = "string";
+      nestedFooRequired = [ "foo" ];
+      nestedAdditionalType = "string";
+      nestedHasNoBar = true;
+
+      serverPortDefault = 8080;
+      serverPortType = "integer";
+      serverTlsAnyOfCount = 2;
+      serverTlsCertType = "string";
+      serverTlsCertAdditionalProps = false;
+
+      coercedAnyOfCount = 2;
+
+      backendsType = "array";
+      backendsItemAdditionalProps = false;
+      backendsItemRequired = [ "host" ];
+
+      modeEnum = [
+        "round-robin"
+        "least-conn"
+        "ip-hash"
+      ];
+      modeDefault = "round-robin";
+
+      timeoutAnyOfCount = 2;
+      timeoutDefault = 30;
+
+      tagsType = "array";
+      tagsItemType = "string";
+      tagsDefault = [ "prod" ];
+
+      multiOptionAnyOfCount = 3;
+      multiOptionTypes = [
+        "integer"
+        "string"
+        "boolean"
+      ];
+
+      plainAttrsAdditionalProps = true;
+      noDescHasDescription = false;
+      readOnlyOptIsReadOnly = true;
+      packageHasNoDefault = true;
+      packageHasDefaultText = true;
+      packageType = "string";
+    };
+  };
+
+  testOptionToDocRecursive = {
+    expr =
+      let
+        recursiveType =
+          let
+            self = lib.mkOptionType {
+              name = "jsonValue";
+              description = "JSON value";
+              check = _: true;
+              nestedTypes.elemType = lib.types.nullOr (lib.types.either lib.types.str (lib.types.listOf self));
+            };
+          in
+          self;
+        slashRecursiveType =
+          let
+            self = lib.mkOptionType {
+              name = "treeNode";
+              description = "tree/node";
+              check = _: true;
+              nestedTypes.elemType = lib.types.listOf self;
+            };
+          in
+          self;
+        eval = evalModules {
+          modules = [
+            {
+              options.tree = lib.mkOption {
+                type = recursiveType;
+                description = "Recursive tree option";
+              };
+              options.slashTree = lib.mkOption {
+                type = slashRecursiveType;
+                description = "Recursive tree option with slash";
+              };
+              options.nullOrUnion = lib.mkOption {
+                type = lib.types.nullOr (lib.types.either lib.types.str lib.types.int);
+              };
+              options.intEnum = lib.mkOption {
+                type = lib.types.enum [
+                  1
+                  2
+                  3
+                ];
+              };
+            }
+          ];
+        };
+        doc = optionToDoc eval.options;
+      in
+      {
+        hasSchema = doc ? "$schema";
+        hasDefs = doc ? "$defs" && doc."$defs" ? "JSON value" && doc."$defs" ? "tree/node";
+        treeRef = doc.properties.tree."$ref";
+        treeNixType = doc.properties.tree."x-nixType";
+        slashTreeRef = doc.properties.slashTree."$ref";
+        slashTreeNixType = doc.properties.slashTree."x-nixType";
+        nullOrUnionLength = length doc.properties.nullOrUnion.anyOf;
+        intEnumType = doc.properties.intEnum.type;
+        intEnumValues = doc.properties.intEnum.enum;
+      };
+    expected = {
+      hasSchema = true;
+      hasDefs = true;
+      treeRef = "#/$defs/JSON value";
+      treeNixType = "JSON value";
+      slashTreeRef = "#/$defs/tree~1node";
+      slashTreeNixType = "tree/node";
+      nullOrUnionLength = 3;
+      intEnumType = "integer";
+      intEnumValues = [
+        1
+        2
+        3
+      ];
+    };
+  };
+
+  testOptionToDocMode = {
+    expr =
+      let
+        module = {
+          options = {
+            hasDefault = lib.mkOption {
+              type = lib.types.str;
+              default = "foo";
+            };
+            noDefault = lib.mkOption {
+              type = lib.types.str;
+            };
+            emptyValueOpt = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+            };
+          };
+        };
+        eval = lib.evalModules { modules = [ module ]; };
+        inputDoc = optionToDoc eval.options;
+        outputDoc = optionToDoc' { mode = "output"; } eval.options;
+      in
+      {
+        inputRequired = inputDoc.required;
+        outputRequired = outputDoc.required;
+      };
+    expected = {
+      inputRequired = [ "noDefault" ];
+      outputRequired = [
+        "emptyValueOpt"
+        "hasDefault"
+        "noDefault"
+      ];
+    };
+  };
+
+  testOptionToDocXExtensions = {
+    expr =
+      let
+        module = {
+          options.test = lib.mkOption {
+            type = lib.types.int;
+            default = 42;
+            description = "Test option";
+          };
+        };
+        eval = evalModules { modules = [ module ]; };
+        docDefault = optionToDoc eval.options;
+        docBare = optionToDoc' { xExtensions = false; } eval.options;
+      in
+      {
+        defaultHasXNixType = docDefault.properties.test ? "x-nixType";
+        defaultHasXDefaultText = docDefault.properties.test ? "x-defaultText";
+        defaultHasXDeclarations = docDefault.properties.test ? "x-declarations";
+        defaultHasBareNixType = docDefault.properties.test ? nixType;
+
+        bareHasBareNixType = docBare.properties.test ? nixType;
+        bareHasBareDefaultText = docBare.properties.test ? defaultText;
+        bareHasBareDeclarations = docBare.properties.test ? declarations;
+        bareHasXNixType = docBare.properties.test ? "x-nixType";
+      };
+    expected = {
+      defaultHasXNixType = true;
+      defaultHasXDefaultText = true;
+      defaultHasXDeclarations = true;
+      defaultHasBareNixType = false;
+
+      bareHasBareNixType = true;
+      bareHasBareDefaultText = true;
+      bareHasBareDeclarations = true;
+      bareHasXNixType = false;
+    };
+  };
+
   testFreeformOptions = {
     expr =
       let
