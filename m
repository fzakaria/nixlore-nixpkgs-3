From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] build-support/substitute: warn on use
Date: Thu, 26 Nov 2026 20:21:35 +0000
Message-ID: <593818.patch.ec48a80ee54b@nixpkgs.nixlore.dev>
In-Reply-To: <593818@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818/commits/ec48a80ee54bd7a033d90f8840fc2cdb69e0ad8e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md         |  3 +-
 pkgs/build-support/substitute/substitute.nix | 41 +++++++++++---------
 2 files changed, 24 insertions(+), 20 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 479c5894d6f3..a43a59ad15fd 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -48,7 +48,8 @@
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
   - `nitro-tpm-attest` now exits with 75 instead of 1 on temporary failures, such as too little NV memory.
 
-- The `substitute` function now enables `strictDeps` and `__structuredAttrs` and no longer handles the `replacements` argument; `substitutions` should be used instead.
+- The `substitute` function is deprecated and will be removed at a later time.
+  While it's still available, it enables `strictDeps` and `__structuredAttrs` and no longer handles the `replacements` argument; `substitutions` should be used instead.
   The `replacements` argument has been deprecated since 24.05.
   `substitutions` is expected to be a list of arguments to the `substitute` Bash function in `stdenv`.
   These arguments can contain spaces.
diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
index 5f0b6c4dfc7e..162126f47d22 100644
--- a/pkgs/build-support/substitute/substitute.nix
+++ b/pkgs/build-support/substitute/substitute.nix
@@ -29,22 +29,25 @@ args:
 let
   name = args.name or (baseNameOf args.src);
 in
-stdenvNoCC.mkDerivation (
-  {
-    inherit name;
-    builder = ./substitute.sh;
-    inherit (args) src;
-    preferLocalBuild = true;
-    allowSubstitutes = false;
-    strictDeps = true;
-    __structuredAttrs = true;
-  }
-  // args
-  // lib.optionalAttrs (args ? substitutions) {
-    substitutions =
-      assert
-        lib.isList args.substitutions
-        || throw ''pkgs.substitute: For "${name}", `substitutions` is passed, which is expected to be a list, but it's a ${builtins.typeOf args.substitutions} instead.'';
-      args.substitutions;
-  }
-)
+lib.warnOnInstantiate
+  "The nix `substitute` function is deprecated. Use `replaceVars` if possible, or the bash `substitute` function."
+  stdenvNoCC.mkDerivation
+  (
+    {
+      inherit name;
+      builder = ./substitute.sh;
+      inherit (args) src;
+      preferLocalBuild = true;
+      allowSubstitutes = false;
+      strictDeps = true;
+      __structuredAttrs = true;
+    }
+    // args
+    // lib.optionalAttrs (args ? substitutions) {
+      substitutions =
+        assert
+          lib.isList args.substitutions
+          || throw ''pkgs.substitute: For "${name}", `substitutions` is passed, which is expected to be a list, but it's a ${builtins.typeOf args.substitutions} instead.'';
+        args.substitutions;
+    }
+  )
