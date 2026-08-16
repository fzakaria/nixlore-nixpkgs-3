From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib/tests: add tests for optionToDoc
Date: Sun, 16 Aug 2026 16:10:57 +0000
Message-ID: <553364.patch.b307f61e0dbe@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/b307f61e0dbed00302a1be9c73f5fcc42bb9ba63
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816161057.iioAEtcnTBUanvygqbXD7uNH2GSN9G2ktKLs0UJwl5s@z>

---
 lib/tests/misc.nix | 435 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 435 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e44bf7cee071..50da8a905fe1 100644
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
@@ -3571,6 +3573,439 @@ runTests {
     ];
   };
 
+  testOptionToDocBasic = {
+    expr =
+      let
+        doc =
+          optionToDoc
+            (evalModules {
+              modules = [
+                {
+                  options.boot.enable = lib.mkOption {
+                    type = lib.types.bool;
+                    default = false;
+                    example = true;
+                    description = "Enable boot";
+                  };
+                  options.noDesc = lib.mkOption {
+                    type = lib.types.bool;
+                    default = true;
+                  };
+                  options.pkg = lib.mkOption {
+                    type = lib.types.package;
+                    default = {
+                      type = "derivation";
+                      name = "dummy";
+                      outPath = "/nix/store/dummy";
+                    };
+                  };
+                }
+              ];
+            }).options;
+      in
+      {
+        inherit (doc) "$schema" "$defs" type;
+        bootType = doc.properties.boot.type;
+        bootEnable = doc.properties.boot.properties.enable;
+        noDescHasDescription = doc.properties.noDesc ? description;
+        pkgHasDefault = doc.properties.pkg ? default;
+        pkgHasDefaultText = doc.properties.pkg ? "x-defaultText";
+      };
+    expected = {
+      "$schema" = "https://json-schema.org/draft/2020-12/schema";
+      "$defs" = { };
+      type = "object";
+      bootType = "object";
+      bootEnable = {
+        default = false;
+        description = "Enable boot";
+        examples = [ true ];
+        readOnly = false;
+        type = "boolean";
+        x-declarations = [ ];
+        x-defaultText = {
+          _type = "literalExpression";
+          text = "false";
+        };
+        x-example = {
+          _type = "literalExpression";
+          text = "true";
+        };
+        x-internal = false;
+        x-nixType = "boolean";
+        x-visible = true;
+      };
+      noDescHasDescription = false;
+      pkgHasDefault = false;
+      pkgHasDefaultText = true;
+    };
+  };
+
+  testOptionToDocTypes = {
+    expr =
+      let
+        stripMeta =
+          s:
+          removeAttrs s [
+            "readOnly"
+            "x-declarations"
+            "x-defaultText"
+            "x-internal"
+            "x-nixType"
+            "x-visible"
+          ];
+        doc =
+          optionToDoc
+            (evalModules {
+              modules = [
+                {
+                  options = {
+                    regexStr = lib.mkOption { type = lib.types.strMatching ".*(int|float|number|bool|attrsOf).*"; };
+                    passwdPath = lib.mkOption { type = lib.types.passwdEntry lib.types.path; };
+                    port = lib.mkOption { type = lib.types.port; };
+                    func = lib.mkOption { type = lib.types.functionTo lib.types.int; };
+                    nullStr = lib.mkOption { type = lib.types.nullOr lib.types.str; };
+                    nullEnum = lib.mkOption {
+                      type = lib.types.nullOr (
+                        lib.types.enum [
+                          "a"
+                          "b"
+                        ]
+                      );
+                    };
+                    intEnum = lib.mkOption {
+                      type = lib.types.enum [
+                        1
+                        2
+                      ];
+                    };
+                    emptyEnum = lib.mkOption { type = lib.types.enum [ ]; };
+                    multi = lib.mkOption {
+                      type = lib.types.oneOf [
+                        lib.types.int
+                        lib.types.str
+                        lib.types.bool
+                      ];
+                    };
+                    uniqList = lib.mkOption {
+                      type = lib.types.unique { message = "unique"; } (lib.types.listOf lib.types.str);
+                    };
+                    plainAttrs = lib.mkOption { type = lib.types.attrs; };
+                  };
+                }
+              ];
+            }).options;
+      in
+      mapAttrs (_: stripMeta) doc.properties;
+    expected = {
+      regexStr = {
+        type = "string";
+      };
+      passwdPath = {
+        type = "string";
+      };
+      port = {
+        type = "integer";
+      };
+      func = { };
+      nullStr = {
+        default = null;
+        type = [
+          "string"
+          "null"
+        ];
+      };
+      nullEnum = {
+        default = null;
+        anyOf = [
+          { type = "null"; }
+          {
+            enum = [
+              "a"
+              "b"
+            ];
+            type = "string";
+          }
+        ];
+      };
+      intEnum = {
+        enum = [
+          1
+          2
+        ];
+        type = "integer";
+      };
+      emptyEnum = {
+        enum = [ ];
+      };
+      multi = {
+        anyOf = [
+          { type = "integer"; }
+          { type = "string"; }
+          { type = "boolean"; }
+        ];
+      };
+      uniqList = {
+        default = [ ];
+        items = {
+          type = "string";
+        };
+        type = "array";
+      };
+      plainAttrs = {
+        additionalProperties = true;
+        default = { };
+        type = "object";
+      };
+    };
+  };
+
+  testOptionToDocSubmodules = {
+    expr =
+      let
+        doc =
+          optionToDoc
+            (evalModules {
+              modules = [
+                {
+                  options = {
+                    vhosts = lib.mkOption {
+                      type = lib.types.attrsOf (
+                        lib.types.submodule {
+                          options.ssl = lib.mkOption {
+                            type = lib.types.bool;
+                            default = false;
+                          };
+                        }
+                      );
+                    };
+                    emptySub = lib.mkOption { type = lib.types.submodule { }; };
+                    freeformStr = lib.mkOption {
+                      type = lib.types.submodule {
+                        freeformType = lib.types.attrsOf lib.types.str;
+                        options.inner = lib.mkOption { type = lib.types.str; };
+                      };
+                    };
+                    freeformOpen = lib.mkOption {
+                      type = lib.types.submodule { freeformType = lib.types.attrs; };
+                    };
+                    freeformNullOr = lib.mkOption {
+                      type = lib.types.submodule {
+                        freeformType = lib.types.nullOr (lib.types.attrsOf lib.types.int);
+                      };
+                    };
+                    tag = lib.mkOption {
+                      type = lib.types.attrTag {
+                        a = lib.mkOption {
+                          type = lib.types.bool;
+                          default = false;
+                        };
+                      };
+                    };
+                  };
+                }
+              ];
+            }).options;
+        p = doc.properties;
+        tagChoice = builtins.head p.tag.oneOf;
+      in
+      {
+        vhostsType = p.vhosts.type;
+        vhostsSslType = p.vhosts.additionalProperties.properties.ssl.type;
+        emptySub = {
+          inherit (p.emptySub) type additionalProperties;
+        };
+        freeformStr = {
+          additionalType = p.freeformStr.additionalProperties.type;
+          innerType = p.freeformStr.properties.inner.type;
+          inherit (p.freeformStr) required;
+        };
+        freeformOpen = {
+          inherit (p.freeformOpen) type additionalProperties;
+        };
+        freeformNullOrType = p.freeformNullOr.additionalProperties.type;
+        tagChoice = {
+          inherit (tagChoice) type required additionalProperties;
+          aType = tagChoice.properties.a.type;
+        };
+      };
+    expected = {
+      vhostsType = "object";
+      vhostsSslType = "boolean";
+      emptySub = {
+        type = "object";
+        additionalProperties = false;
+      };
+      freeformStr = {
+        additionalType = "string";
+        innerType = "string";
+        required = [ "inner" ];
+      };
+      freeformOpen = {
+        type = "object";
+        additionalProperties = true;
+      };
+      freeformNullOrType = "integer";
+      tagChoice = {
+        type = "object";
+        required = [ "a" ];
+        additionalProperties = false;
+        aType = "boolean";
+      };
+    };
+  };
+
+  testOptionToDocRecursive = {
+    expr =
+      let
+        slashTree =
+          let
+            self = lib.mkOptionType {
+              name = "treeNode";
+              description = "tree/node";
+              check = _: true;
+              nestedTypes.elemType = lib.types.listOf self;
+            };
+          in
+          self;
+        doc =
+          optionToDoc
+            (evalModules {
+              modules = [
+                {
+                  options.json = lib.mkOption { type = lib.types.json; };
+                  options.slash = lib.mkOption { type = slashTree; };
+                }
+              ];
+            }).options;
+      in
+      {
+        jsonRef = doc.properties.json."$ref";
+        slashRef = doc.properties.slash."$ref";
+        defsKeys = builtins.attrNames doc."$defs";
+      };
+    expected = {
+      jsonRef = "#/$defs/JSON%20value";
+      slashRef = "#/$defs/tree~1node";
+      defsKeys = [
+        "JSON value"
+        "tree/node"
+      ];
+    };
+  };
+
+  testOptionToDocMode = {
+    expr =
+      let
+        opts =
+          (evalModules {
+            modules = [
+              {
+                options = {
+                  hasDefault = lib.mkOption {
+                    type = lib.types.str;
+                    default = "foo";
+                  };
+                  noDefault = lib.mkOption { type = lib.types.str; };
+                  coerced = lib.mkOption {
+                    type = lib.types.coercedTo lib.types.int toString lib.types.str;
+                  };
+                  emptyList = lib.mkOption { type = lib.types.listOf lib.types.str; };
+                  customEmpty = lib.mkOption {
+                    type = lib.mkOptionType {
+                      name = "customEmpty";
+                      emptyValue.value = 2;
+                    };
+                  };
+                  defaultTextOnly = lib.mkOption {
+                    type = lib.types.nullOr lib.types.str;
+                    defaultText = lib.literalExpression "pkgs.foo";
+                  };
+                };
+              }
+            ];
+          }).options;
+        inDoc = optionToDoc opts;
+        outDoc = optionToDoc' { mode = "output"; } opts;
+      in
+      {
+        inputRequired = inDoc.required;
+        outputRequired = outDoc.required;
+        coercedInputAnyOf = inDoc.properties.coerced.anyOf;
+        coercedOutputType = outDoc.properties.coerced.type;
+        emptyListDefault = inDoc.properties.emptyList.default;
+        customEmptyDefault = inDoc.properties.customEmpty.default;
+        defaultTextHasDefault = inDoc.properties.defaultTextOnly ? default;
+      };
+    expected = {
+      inputRequired = [
+        "coerced"
+        "noDefault"
+      ];
+      outputRequired = [
+        "coerced"
+        "customEmpty"
+        "defaultTextOnly"
+        "emptyList"
+        "hasDefault"
+        "noDefault"
+      ];
+      coercedInputAnyOf = [
+        { type = "integer"; }
+        { type = "string"; }
+      ];
+      coercedOutputType = "string";
+      emptyListDefault = [ ];
+      customEmptyDefault = 2;
+      defaultTextHasDefault = false;
+    };
+  };
+
+  testOptionToDocXExtensions = {
+    expr =
+      let
+        opts =
+          (evalModules {
+            modules = [
+              {
+                options.x = lib.mkOption {
+                  type = lib.types.int;
+                  default = 42;
+                };
+              }
+            ];
+          }).options;
+        prefixed = optionToDoc opts;
+        bare = optionToDoc' { xExtensions = false; } opts;
+      in
+      {
+        prefixedKeys = builtins.attrNames prefixed.properties.x;
+        bareKeys = builtins.attrNames bare.properties.x;
+      };
+    expected = {
+      prefixedKeys = [
+        "default"
+        "readOnly"
+        "type"
+        "x-declarations"
+        "x-defaultText"
+        "x-internal"
+        "x-nixType"
+        "x-visible"
+      ];
+      bareKeys = [
+        "declarations"
+        "default"
+        "defaultText"
+        "internal"
+        "nixType"
+        "readOnly"
+        "type"
+        "visible"
+      ];
+    };
+  };
+
   testFreeformOptions = {
     expr =
       let
