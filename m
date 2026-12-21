From: "swsammy" <g.0gn15@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixVersions.git: 2.37pre20261202_edcb7373 -> 2.37pre20261220_2984107c
Date: Mon, 21 Dec 2026 04:12:08 +0000
Message-ID: <605333.patch.3e79b62d3e39@nixpkgs.nixlore.dev>
In-Reply-To: <605333@nixpkgs.nixlore.dev>
References: <605333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605333/commits/3e79b62d3e39630da2c9e221be92ee345224e0cf
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/li/libgit2/package.nix           | 36 +++++++++++++++----
 pkgs/tools/package-management/nix/default.nix | 14 +++++---
 .../nix/modular/src/libexpr-c/package.nix     | 10 ++++--
 .../nix/modular/src/libfetchers-c/package.nix | 10 ++++--
 .../nix/modular/src/libflake-c/package.nix    | 10 ++++--
 .../nix/modular/src/libmain-c/package.nix     | 10 ++++--
 .../nix/modular/src/libstore-c/package.nix    | 10 ++++--
 .../modular/src/libstore-tests/package.nix    |  4 ++-
 .../nix/modular/src/libutil-c/package.nix     | 10 ++++--
 .../nix/modular/src/libutil/package.nix       |  2 +-
 10 files changed, 84 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index cddee3395be5..86147abbe761 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -15,6 +15,7 @@
   libgit2-glib,
   python3Packages,
   gitstatus,
+  nixVersions,
   llhttp,
   withGssapi ? false,
   withExperimentalSha256 ? false,
@@ -120,13 +121,34 @@ stdenv.mkDerivation (finalAttrs: {
         ln -s git2-experimental $dev/include/git2
       '';
 
-  passthru.tests = lib.optionalAttrs (lib.versionOlder finalAttrs.version "2") (
-    lib.mapAttrs (_: v: v.override { libgit2 = finalAttrs.finalPackage; }) {
-      inherit libgit2-glib;
-      inherit (python3Packages) pygit2;
-      inherit (gitstatus) romkatv_libgit2;
-    }
-  );
+  passthru.tests =
+    if lib.versionAtLeast finalAttrs.version "2" then
+      let
+        components = nixVersions.nixComponents_git.overrideScope (
+          _: _: {
+            libgit2 = finalAttrs.finalPackage;
+          }
+        );
+      in
+      {
+        nix-fetchers = components.nix-fetchers-tests.tests.run;
+      }
+      //
+        lib.optionalAttrs
+          (
+            stdenv.hostPlatform.isUnix
+            && !stdenv.hostPlatform.isStatic
+            && stdenv.buildPlatform.canExecute stdenv.hostPlatform
+          )
+          {
+            nix-functional = components.nix-functional-tests;
+          }
+    else
+      lib.mapAttrs (_: v: v.override { libgit2 = finalAttrs.finalPackage; }) {
+        inherit libgit2-glib;
+        inherit (python3Packages) pygit2;
+        inherit (gitstatus) romkatv_libgit2;
+      };
 
   meta = {
     changelog = "https://github.com/libgit2/libgit2/releases/tag/${finalAttrs.src.tag}";
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 79fcbaeb428b..daa167b43a54 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -226,17 +226,21 @@ lib.makeExtensible (
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "edcb73734cd2cbecca76dff7c4db28f06cc0522e";
-            hash = "sha256-AmIYNNhX6FcVksjI4yqMOrkAL4w91MN/jfYdJvGHhIc=";
+            rev = "2984107c252701cd23103cdc6b8ac2b229ebe7a9";
+            hash = "sha256-DCYK7ChSuKmLHU8o3LvkcbyxXNznTbMzAcW3+xAE7M4=";
           };
         in
         (nixDependencies.callPackage ./modular/packages.nix {
-          version = "2.37pre20261202_${lib.substring 0 8 src.rev}";
+          version = "2.37pre20261220_${lib.substring 0 8 src.rev}";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = removeFunctionalTests commonDisabledTests src;
-        }).appendPatches
-          [ ];
+        }).overrideScope
+          (
+            _: _: {
+              libgit2 = pkgs.libgit2_2;
+            }
+          );
 
       git = addTests "git" self.nixComponents_git.nix-everything;
 
diff --git a/pkgs/tools/package-management/nix/modular/src/libexpr-c/package.nix b/pkgs/tools/package-management/nix/modular/src/libexpr-c/package.nix
index ee5e0de62af3..d7f21374c7d3 100644
--- a/pkgs/tools/package-management/nix/modular/src/libexpr-c/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libexpr-c/package.nix
@@ -22,9 +22,13 @@ mkMesonLibrary (finalAttrs: {
     nix-expr
   ];
 
-  mesonFlags = lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
-    lib.mesonBool "plugin-c-api" withPluginCAPI
-  );
+  mesonFlags =
+    if lib.versionAtLeast version "2.37pre20261220" then
+      lib.optional withPluginCAPI "-Ddefault_library=both"
+    else
+      lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
+        lib.mesonBool "plugin-c-api" withPluginCAPI
+      );
 
   meta = {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
diff --git a/pkgs/tools/package-management/nix/modular/src/libfetchers-c/package.nix b/pkgs/tools/package-management/nix/modular/src/libfetchers-c/package.nix
index 1d6d850ee71b..7bec73eee65e 100644
--- a/pkgs/tools/package-management/nix/modular/src/libfetchers-c/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libfetchers-c/package.nix
@@ -26,9 +26,13 @@ mkMesonLibrary (finalAttrs: {
     nix-fetchers
   ];
 
-  mesonFlags = lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
-    lib.mesonBool "plugin-c-api" withPluginCAPI
-  );
+  mesonFlags =
+    if lib.versionAtLeast version "2.37pre20261220" then
+      lib.optional withPluginCAPI "-Ddefault_library=both"
+    else
+      lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
+        lib.mesonBool "plugin-c-api" withPluginCAPI
+      );
 
   meta = {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
diff --git a/pkgs/tools/package-management/nix/modular/src/libflake-c/package.nix b/pkgs/tools/package-management/nix/modular/src/libflake-c/package.nix
index a61e83cf63bc..cd8670428237 100644
--- a/pkgs/tools/package-management/nix/modular/src/libflake-c/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libflake-c/package.nix
@@ -26,9 +26,13 @@ mkMesonLibrary (finalAttrs: {
     nix-flake
   ];
 
-  mesonFlags = lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
-    lib.mesonBool "plugin-c-api" withPluginCAPI
-  );
+  mesonFlags =
+    if lib.versionAtLeast version "2.37pre20261220" then
+      lib.optional withPluginCAPI "-Ddefault_library=both"
+    else
+      lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
+        lib.mesonBool "plugin-c-api" withPluginCAPI
+      );
 
   meta = {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
diff --git a/pkgs/tools/package-management/nix/modular/src/libmain-c/package.nix b/pkgs/tools/package-management/nix/modular/src/libmain-c/package.nix
index 0c1357832254..2d4f3f97c56b 100644
--- a/pkgs/tools/package-management/nix/modular/src/libmain-c/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libmain-c/package.nix
@@ -26,9 +26,13 @@ mkMesonLibrary (finalAttrs: {
     nix-main
   ];
 
-  mesonFlags = lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
-    lib.mesonBool "plugin-c-api" withPluginCAPI
-  );
+  mesonFlags =
+    if lib.versionAtLeast version "2.37pre20261220" then
+      lib.optional withPluginCAPI "-Ddefault_library=both"
+    else
+      lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
+        lib.mesonBool "plugin-c-api" withPluginCAPI
+      );
 
   meta = {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
diff --git a/pkgs/tools/package-management/nix/modular/src/libstore-c/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore-c/package.nix
index 288d9fc64550..ca03ee236298 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore-c/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore-c/package.nix
@@ -22,9 +22,13 @@ mkMesonLibrary (finalAttrs: {
     nix-store
   ];
 
-  mesonFlags = lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
-    lib.mesonBool "plugin-c-api" withPluginCAPI
-  );
+  mesonFlags =
+    if lib.versionAtLeast version "2.37pre20261220" then
+      lib.optional withPluginCAPI "-Ddefault_library=both"
+    else
+      lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
+        lib.mesonBool "plugin-c-api" withPluginCAPI
+      );
 
   meta = {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
diff --git a/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
index b98e257f4e0a..fc20dbd3a2ff 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
@@ -11,6 +11,7 @@
   sqlite,
 
   openssl,
+  python3,
 
   rapidcheck,
   gtest,
@@ -61,7 +62,8 @@ mkMesonExecutable (finalAttrs: {
             nativeBuildInputs = [
               writableTmpDirAsHomeHook
               (lib.getBin openssl)
-            ];
+            ]
+            ++ lib.optional (lib.versionAtLeast version "2.37pre20261220") python3;
           }
           ''
             export _NIX_TEST_UNIT_DATA=${data + "/src/libstore-tests/data"}
diff --git a/pkgs/tools/package-management/nix/modular/src/libutil-c/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil-c/package.nix
index 4542287d037b..2bedfcafc19b 100644
--- a/pkgs/tools/package-management/nix/modular/src/libutil-c/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libutil-c/package.nix
@@ -20,9 +20,13 @@ mkMesonLibrary (finalAttrs: {
     nix-util
   ];
 
-  mesonFlags = lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
-    lib.mesonBool "plugin-c-api" withPluginCAPI
-  );
+  mesonFlags =
+    if lib.versionAtLeast version "2.37pre20261220" then
+      lib.optional withPluginCAPI "-Ddefault_library=both"
+    else
+      lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.35") (
+        lib.mesonBool "plugin-c-api" withPluginCAPI
+      );
 
   meta = {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
diff --git a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
index ca72fbb4f231..5b6aab134018 100644
--- a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
@@ -29,8 +29,8 @@ mkMesonLibrary (finalAttrs: {
     libblake3
   ]
   ++ lib.optional (lib.versionAtLeast version "2.35pre") zstd
+  ++ lib.optional (lib.versionOlder version "2.37pre20261220") libsodium
   ++ [
-    libsodium
     openssl
   ]
   ++ lib.optional stdenv.hostPlatform.isx86_64 libcpuid;
