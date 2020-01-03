From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Revert "lib/tests: Add submoduleWith tests"
Date: Fri, 03 Jan 2020 13:44:53 +0000
Message-ID: <76881.patch.32e2caf00b0f@nixpkgs.nixlore.dev>
In-Reply-To: <76881@nixpkgs.nixlore.dev>
References: <76881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76881/commits/32e2caf00b0ffaee373539786f340c573ed192d8
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cc81320a46d8f822da90c84aeb413de3e9b5f4a8.

See https://github.com/NixOS/nixpkgs/pull/75031
---
 lib/tests/modules.sh                          | 20 -------------
 .../modules/declare-submoduleWith-modules.nix | 30 -------------------
 .../declare-submoduleWith-noshorthand.nix     | 13 --------
 .../modules/declare-submoduleWith-path.nix    | 12 --------
 .../declare-submoduleWith-shorthand.nix       | 14 ---------
 .../modules/declare-submoduleWith-special.nix | 17 -----------
 .../define-submoduleWith-noshorthand.nix      |  3 --
 .../define-submoduleWith-shorthand.nix        |  3 --
 8 files changed, 112 deletions(-)
 delete mode 100644 lib/tests/modules/declare-submoduleWith-modules.nix
 delete mode 100644 lib/tests/modules/declare-submoduleWith-noshorthand.nix
 delete mode 100644 lib/tests/modules/declare-submoduleWith-path.nix
 delete mode 100644 lib/tests/modules/declare-submoduleWith-shorthand.nix
 delete mode 100644 lib/tests/modules/declare-submoduleWith-special.nix
 delete mode 100644 lib/tests/modules/define-submoduleWith-noshorthand.nix
 delete mode 100644 lib/tests/modules/define-submoduleWith-shorthand.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index da8c02e35ba8..79f5f0e76575 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -164,27 +164,7 @@ checkConfigOutput "true" config.enableAlias ./alias-with-priority.nix
 checkConfigOutput "false" config.enable ./alias-with-priority-can-override.nix
 checkConfigOutput "false" config.enableAlias ./alias-with-priority-can-override.nix
 
-# submoduleWith
-
-## specialArgs should work
-checkConfigOutput "foo" config.submodule.foo ./declare-submoduleWith-special.nix
-
-## shorthandOnlyDefines config behaves as expected
-checkConfigOutput "true" config.submodule.config ./declare-submoduleWith-shorthand.nix ./define-submoduleWith-shorthand.nix
-checkConfigError 'is not of type `boolean' config.submodule.config ./declare-submoduleWith-shorthand.nix ./define-submoduleWith-noshorthand.nix
-checkConfigError 'value is a boolean while a set was expected' config.submodule.config ./declare-submoduleWith-noshorthand.nix ./define-submoduleWith-shorthand.nix
-checkConfigOutput "true" config.submodule.config ./declare-submoduleWith-noshorthand.nix ./define-submoduleWith-noshorthand.nix
-
-## submoduleWith should merge all modules in one swoop
-checkConfigOutput "true" config.submodule.inner ./declare-submoduleWith-modules.nix
-checkConfigOutput "true" config.submodule.outer ./declare-submoduleWith-modules.nix
-
-## Paths should be allowed as values and work as expected
-# Temporarily disabled until https://github.com/NixOS/nixpkgs/pull/76861
-#checkConfigOutput "true" config.submodule.enable ./declare-submoduleWith-path.nix
-
 cat <<EOF
-====== module tests ======
 $pass Pass
 $fail Fail
 EOF
diff --git a/lib/tests/modules/declare-submoduleWith-modules.nix b/lib/tests/modules/declare-submoduleWith-modules.nix
deleted file mode 100644
index 4736ab41751b..000000000000
--- a/lib/tests/modules/declare-submoduleWith-modules.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, ... }: {
-  options.submodule = lib.mkOption {
-    type = lib.types.submoduleWith {
-      modules = [
-        {
-          options.inner = lib.mkOption {
-            type = lib.types.bool;
-            default = false;
-          };
-        }
-        {
-          outer = true;
-        }
-      ];
-    };
-    default = {};
-  };
-
-  config.submodule = lib.mkMerge [
-    ({ lib, ... }: {
-      options.outer = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-      };
-    })
-    {
-      inner = true;
-    }
-  ];
-}
diff --git a/lib/tests/modules/declare-submoduleWith-noshorthand.nix b/lib/tests/modules/declare-submoduleWith-noshorthand.nix
deleted file mode 100644
index af3b4ba470ff..000000000000
--- a/lib/tests/modules/declare-submoduleWith-noshorthand.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ lib, ... }: let
-  sub.options.config = lib.mkOption {
-    type = lib.types.bool;
-    default = false;
-  };
-in {
-  options.submodule = lib.mkOption {
-    type = lib.types.submoduleWith {
-      modules = [ sub ];
-    };
-    default = {};
-  };
-}
diff --git a/lib/tests/modules/declare-submoduleWith-path.nix b/lib/tests/modules/declare-submoduleWith-path.nix
deleted file mode 100644
index 477647f32121..000000000000
--- a/lib/tests/modules/declare-submoduleWith-path.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ lib, ... }: {
-  options.submodule = lib.mkOption {
-    type = lib.types.submoduleWith {
-      modules = [
-        ./declare-enable.nix
-      ];
-    };
-    default = {};
-  };
-
-  config.submodule = ./define-enable.nix;
-}
diff --git a/lib/tests/modules/declare-submoduleWith-shorthand.nix b/lib/tests/modules/declare-submoduleWith-shorthand.nix
deleted file mode 100644
index 63ac16293e2b..000000000000
--- a/lib/tests/modules/declare-submoduleWith-shorthand.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ lib, ... }: let
-  sub.options.config = lib.mkOption {
-    type = lib.types.bool;
-    default = false;
-  };
-in {
-  options.submodule = lib.mkOption {
-    type = lib.types.submoduleWith {
-      modules = [ sub ];
-      shorthandOnlyDefinesConfig = true;
-    };
-    default = {};
-  };
-}
diff --git a/lib/tests/modules/declare-submoduleWith-special.nix b/lib/tests/modules/declare-submoduleWith-special.nix
deleted file mode 100644
index 6b15c5bde203..000000000000
--- a/lib/tests/modules/declare-submoduleWith-special.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ lib, ... }: {
-  options.submodule = lib.mkOption {
-    type = lib.types.submoduleWith {
-      modules = [
-        ({ lib, ... }: {
-          options.foo = lib.mkOption {
-            default = lib.foo;
-          };
-        })
-      ];
-      specialArgs.lib = lib // {
-        foo = "foo";
-      };
-    };
-    default = {};
-  };
-}
diff --git a/lib/tests/modules/define-submoduleWith-noshorthand.nix b/lib/tests/modules/define-submoduleWith-noshorthand.nix
deleted file mode 100644
index 35e1607b6f1c..000000000000
--- a/lib/tests/modules/define-submoduleWith-noshorthand.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{
-  submodule.config.config = true;
-}
diff --git a/lib/tests/modules/define-submoduleWith-shorthand.nix b/lib/tests/modules/define-submoduleWith-shorthand.nix
deleted file mode 100644
index 17df248db8ef..000000000000
--- a/lib/tests/modules/define-submoduleWith-shorthand.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{
-  submodule.config = true;
-}
