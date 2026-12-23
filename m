From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gjs: enable structuredAttrs, modernize
Date: Wed, 23 Dec 2026 10:19:45 +0000
Message-ID: <606341.patch.1f36d1956639@nixpkgs.nixlore.dev>
In-Reply-To: <606341@nixpkgs.nixlore.dev>
References: <606341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606341/commits/1f36d1956639e3eb1ef37540fcd5da6b21a52c71
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223101945.kQGeZwfGcfWtdebR0ZJ5imjHeYSbFX58H_Gxv2CnUko@z>

---
 pkgs/by-name/gj/gjs/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 66df42e871ca..c072bce278b0 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -24,6 +24,7 @@
   which,
   xvfb-run,
   nixosTests,
+  testers,
   installTests ? true,
 }:
 
@@ -105,11 +106,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
+    (lib.mesonOption "installed_test_prefix" "${placeholder "installedTests"}")
     (lib.mesonBool "skip_gtk_tests" (!finalAttrs.finalPackage.doCheck))
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isMusl) [
-    "-Dprofiler=disabled"
+    (lib.mesonEnable "profiler" (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl))
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
@@ -118,11 +117,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs build/choose-tests-locale.sh
-    substituteInPlace installed-tests/debugger-test.sh --subst-var-by gjsConsole $out/bin/gjs-console
+    substituteInPlace installed-tests/debugger-test.sh --replace-fail "@gjsConsole@" "$out/bin/gjs-console"
   ''
   + lib.optionalString stdenv.hostPlatform.isMusl ''
     substituteInPlace installed-tests/js/meson.build \
-      --replace "'Encoding'," "#'Encoding',"
+      --replace-fail "'Encoding'," "#'Encoding',"
   '';
 
   preCheck = ''
@@ -166,6 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       installed-tests = nixosTests.installed-tests.gjs;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
 
     updateScript = gnome.updateScript {
@@ -174,6 +174,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "JavaScript bindings for GNOME";
     homepage = "https://gitlab.gnome.org/GNOME/gjs/blob/master/doc/Home.md";
@@ -181,5 +183,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "gjs";
     teams = [ lib.teams.gnome ];
     inherit (gobject-introspection.meta) platforms badPlatforms;
+    pkgConfigModules = [ "gjs-1.0" ];
   };
 })
