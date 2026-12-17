From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.options: add mkIntOption, mkStrOption, mkStrListOption
Date: Thu, 17 Dec 2026 15:40:53 +0000
Message-ID: <603819.patch.80d8503a77c3@nixpkgs.nixlore.dev>
In-Reply-To: <603819@nixpkgs.nixlore.dev>
References: <603819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603819/commits/80d8503a77c37c8ee232f90ef6e242258b4de0cf
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix                               |   3 +
 lib/options.nix                               | 133 ++++++++++++++++++
 lib/tests/modules.sh                          |  22 +++
 .../modules/declare-mkIntStrListOption.nix    |  29 ++++
 lib/tests/modules/mk-derived-options.nix      |  24 ++++
 5 files changed, 211 insertions(+)
 create mode 100644 lib/tests/modules/declare-mkIntStrListOption.nix
 create mode 100644 lib/tests/modules/mk-derived-options.nix

diff --git a/lib/default.nix b/lib/default.nix
index c7bc8d04be75..69e26e7008fd 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -526,6 +526,9 @@ let
       inherit (self.options)
         isOption
         mkEnableOption
+        mkIntOption
+        mkStrOption
+        mkStrListOption
         mkSinkUndeclaredOptions
         mergeDefaultOption
         mergeOneOption
diff --git a/lib/options.nix b/lib/options.nix
index 158cbac09613..e84d9a086586 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -193,6 +193,53 @@ rec {
       type = lib.types.bool;
     };
 
+  /**
+    Creates an Option attribute set for an integer option.
+
+    # Inputs
+
+    `description`
+
+    : Description of the option.
+
+    `default`
+
+    : Default value of the option.
+
+    Structured function argument
+
+    : Attribute set containing the following attributes.
+
+      `example`
+
+      : An example value for the option. Default: `null`
+
+    # Examples
+    :::{.example}
+    ## `lib.options.mkIntOption` usage example
+
+    ```nix
+    mkIntOption "Number of parallel jobs." 1 { }
+    ```
+    :::
+  */
+  mkIntOption =
+    description: default:
+    {
+      example ? null,
+    }:
+    let
+      type = lib.types.int;
+    in
+    lib.mkOption {
+      inherit
+        default
+        description
+        example
+        type
+        ;
+    };
+
   /**
     Creates an Option attribute set for an option that specifies the
     package a module should use for some purpose.
@@ -376,6 +423,92 @@ rec {
       // attrs
     );
 
+  /**
+    Creates an Option attribute set for a string option.
+
+    # Inputs
+
+    `description`
+
+    : Description of the option.
+
+    `default`
+
+    : Default value of the option.
+
+    Structured function argument
+
+    : Attribute set containing the following attributes.
+
+      `example`
+
+      : An example value for the option. Default: `null`
+
+    # Examples
+    :::{.example}
+    ## `lib.options.mkStrOption` usage example
+
+    ```nix
+    mkStrOption "Location of the configuration file." "/etc/myapp.conf" { }
+    ```
+    :::
+  */
+  mkStrOption =
+    description: default:
+    {
+      example ? null,
+    }:
+    let
+      type = lib.types.str;
+    in
+    lib.mkOption {
+      inherit
+        default
+        description
+        example
+        type
+        ;
+    };
+
+  /**
+    Creates an Option attribute set for an option whose value is a list of strings.
+
+    # Inputs
+
+    `description`
+
+    : Description of the option.
+
+    `default`
+
+    : Default value of the option.
+
+    Structured function argument
+
+    : Attribute set containing the following attributes.
+
+      `example`
+
+      : An example value for the option. Default: `null`
+  */
+  mkStrListOption =
+    description: list:
+    {
+      example ? null,
+    }:
+    let
+      type = lib.types.listOf lib.types.str;
+      default = list;
+    in
+    lib.mkOption {
+      inherit
+        type
+        default
+        description
+        example
+        ;
+    };
+
   /**
     A merge function that merges multiple definitions of an option into a single value
 
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 05e8eec11c4f..2b6ec9dd1e5f 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -448,6 +448,22 @@ checkConfigOutput '^"hello"$' config.packageInvalidIdentifier.pname ./declare-mk
 checkConfigOutput '^"pkgs\.\\"123\\"\.\\"with\\\\\\"quote\\"\.hello"$' options.packageInvalidIdentifier.defaultText.text ./declare-mkPackageOption.nix
 checkConfigOutput '^"pkgs\.\\"123\\"\.\\"with\\\\\\"quote\\"\.hello"$' options.packageInvalidIdentifierExample.example.text ./declare-mkPackageOption.nix
 
+# Check mkIntOption, mkStrOption, mkStrListOption
+checkConfigOutput '^42$' config.intOption ./declare-mkIntStrListOption.nix
+checkConfigOutput '^"An integer option\."$' options.intOption.description ./declare-mkIntStrListOption.nix
+checkConfigOutput '^"int"$' options.intOption.type.name ./declare-mkIntStrListOption.nix
+checkConfigOutput '^10$' options.intOptionWithExample.example ./declare-mkIntStrListOption.nix
+
+checkConfigOutput '^"default"$' config.strOption ./declare-mkIntStrListOption.nix
+checkConfigOutput '^"A string option\."$' options.strOption.description ./declare-mkIntStrListOption.nix
+checkConfigOutput '^"str"$' options.strOption.type.name ./declare-mkIntStrListOption.nix
+checkConfigOutput '^"bar"$' options.strOptionWithExample.example ./declare-mkIntStrListOption.nix
+
+STRICT_EVAL=1 checkConfigOutput '^\["a","b"\]$' config.strListOption ./declare-mkIntStrListOption.nix
+checkConfigOutput '^"A string list option\."$' options.strListOption.description ./declare-mkIntStrListOption.nix
+checkConfigOutput '^"listOf"$' options.strListOption.type.name ./declare-mkIntStrListOption.nix
+STRICT_EVAL=1 checkConfigOutput '^\["x","y"\]$' options.strListOptionWithExample.example ./declare-mkIntStrListOption.nix
+
 # submoduleWith
 
 ## specialArgs should work
@@ -866,6 +882,12 @@ checkConfigError 'A definition for option .attrList.badListElem. is not of type
 checkConfigError 'A definition for option .attrList.badString. is not of type .attribute list of string.. TypeError: Definition values:' config.attrListStrict.badString ./declare-attrList.nix
 checkConfigError 'A definition for option .attrList.badListString. is not of type .attribute list of string.. Each list element must be an attribute set, but got string' config.attrListStrict.badListString ./declare-attrList.nix
 
+# mk*Option helpers
+checkConfigOutput '^42$' config.intOpt ./mk-derived-options.nix
+checkConfigOutput '^"hello"$' config.strOpt ./mk-derived-options.nix
+checkConfigOutput '^"a,b"$' config.strListOptResult ./mk-derived-options.nix
+checkConfigOutput '^"bar"$' options.strOptWithExample.example ./mk-derived-options.nix
+
 # attrListWith valueMeta.definitions: file propagation
 checkConfigError 'the-defs-file\.nix' config.argv ./attrList-valueMeta-definitions-file-diagnostic-forwarding.nix
 
diff --git a/lib/tests/modules/declare-mkIntStrListOption.nix b/lib/tests/modules/declare-mkIntStrListOption.nix
new file mode 100644
index 000000000000..9edf52676979
--- /dev/null
+++ b/lib/tests/modules/declare-mkIntStrListOption.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+
+{
+  options = {
+    intOption = lib.mkIntOption "An integer option." 42 { };
+
+    intOptionWithExample = lib.mkIntOption "An integer option with example." 0 {
+      example = 10;
+    };
+
+    strOption = lib.mkStrOption "A string option." "default" { };
+
+    strOptionWithExample = lib.mkStrOption "A string option with example." "foo" {
+      example = "bar";
+    };
+
+    strListOption = lib.mkStrListOption "A string list option." [
+      "a"
+      "b"
+    ] { };
+
+    strListOptionWithExample = lib.mkStrListOption "A string list option with example." [ ] {
+      example = [
+        "x"
+        "y"
+      ];
+    };
+  };
+}
diff --git a/lib/tests/modules/mk-derived-options.nix b/lib/tests/modules/mk-derived-options.nix
new file mode 100644
index 000000000000..f5397d906ea5
--- /dev/null
+++ b/lib/tests/modules/mk-derived-options.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib.options) mkIntOption mkStrListOption mkStrOption;
+in
+{
+  options = {
+    intOpt = mkIntOption "an int" 42 { };
+    strOpt = mkStrOption "a str" "hello" { };
+    strListOpt = mkStrListOption "a str list" [ "a" "b" ] { };
+
+    strOptWithExample = mkStrOption "a str with example" "foo" {
+      example = "bar";
+    };
+
+    strListOptResult = lib.mkOption {
+      default = lib.concatStringsSep "," config.strListOpt;
+    };
+  };
+}
