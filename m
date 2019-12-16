From: "Tobias Pflug" <tobias.pflug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add setupHook to manylinux packages
Date: Mon, 16 Dec 2019 12:31:15 +0000
Message-ID: <75757.patch.29b9174cd6ea@nixpkgs.nixlore.dev>
In-Reply-To: <75757@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757/commits/29b9174cd6ea645bd8f06699aac99bdfaef6649b
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a setupHook to all manylinux packages which sets an
environment variable indicating the respectively supported manylinux
level. This environment variable can be used by interpreters to
identify that manylinux dependencies are actually available.
---
 .../interpreters/python/manylinux/default.nix       | 13 +++++++++----
 .../interpreters/python/manylinux/setup-hook.sh     |  1 +
 2 files changed, 10 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/manylinux/setup-hook.sh

diff --git a/pkgs/development/interpreters/python/manylinux/default.nix b/pkgs/development/interpreters/python/manylinux/default.nix
index a44ead23752b..6936672f836f 100644
--- a/pkgs/development/interpreters/python/manylinux/default.nix
+++ b/pkgs/development/interpreters/python/manylinux/default.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs }:
+{ makeSetupHook, lib, pkgs }:
 
 let
   # Create a derivation that links all desired manylinux libraries
@@ -68,14 +68,19 @@ let
     "libcrypt.so.1" = glibc;
     }));
 
+  createManyLinuxSetupHook = manylinuxVersion: makeSetupHook {
+    name = "manylinux${toString manylinuxVersion}-setup-hook";
+    substitutions = { inherit manylinuxVersion; };
+  } ./setup-hook.sh;
+
 in {
   # List of libraries that are needed for manylinux compatibility.
   # When using a wheel that is manylinux1 compatible, just extend
   # the `buildInputs` with one of these `manylinux` lists.
   # Additionally, add `autoPatchelfHook` to `nativeBuildInputs`.
-  manylinux1 = lib.unique (lib.attrValues manylinux1Libs);
-  manylinux2010 = lib.unique (lib.attrValues manylinux2010Libs);
-  manylinux2014 = lib.unique (lib.attrValues manylinux2014Libs);
+  manylinux1 = lib.unique (lib.attrValues manylinux1Libs) ++ [ (createManyLinuxSetupHook "1") ];
+  manylinux2010 = lib.unique (lib.attrValues manylinux2010Libs) ++ [ (createManyLinuxSetupHook "2010") ];
+  manylinux2014 = lib.unique (lib.attrValues manylinux2014Libs) ++ [ (createManyLinuxSetupHook "2014") ];
 
   # These are symlink trees to the relevant libs and are typically not needed
   # These exist so as to quickly test whether all required libraries are provided
diff --git a/pkgs/development/interpreters/python/manylinux/setup-hook.sh b/pkgs/development/interpreters/python/manylinux/setup-hook.sh
new file mode 100644
index 000000000000..8e6fc8d80b6f
--- /dev/null
+++ b/pkgs/development/interpreters/python/manylinux/setup-hook.sh
@@ -0,0 +1 @@
+export NIX_PYTHON_MANYLINUX="@manylinuxVersion@"
