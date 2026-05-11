From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] substitute: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:15:01 +0000
Message-ID: <519141.patch.a9deb02e57c3@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/a9deb02e57c378ba1f36d564da54919a3d10960d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/substitute/substitute.nix | 37 ++++++++++++++------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
index 050e259f4eb1..a4feba7f0f0c 100644
--- a/pkgs/build-support/substitute/substitute.nix
+++ b/pkgs/build-support/substitute/substitute.nix
@@ -1,4 +1,21 @@
 { lib, stdenvNoCC }:
+
+let
+  inherit (lib)
+    concatLists
+    concatMapStringsSep
+    escapeShellArgs
+    isList
+    oldestSupportedReleaseIsAtLeast
+    optionalAttrs
+    pipe
+    splitString
+    toList
+    typeOf
+    warnIf
+    ;
+  inherit (lib.strings) escapeNixString;
+in
 /*
   This is a wrapper around `substitute` in the stdenv.
 
@@ -30,16 +47,16 @@ args:
 
 let
   name = args.name or (baseNameOf args.src);
-  deprecationReplacement = lib.pipe args.replacements [
-    lib.toList
-    (map (lib.splitString " "))
-    lib.concatLists
-    (lib.concatMapStringsSep " " lib.strings.escapeNixString)
+  deprecationReplacement = pipe args.replacements [
+    toList
+    (map (splitString " "))
+    concatLists
+    (concatMapStringsSep " " escapeNixString)
   ];
   optionalDeprecationWarning =
     # substitutions is only available starting 24.05.
     # TODO: Remove support for replacements sometime after the next release
-    lib.warnIf (args ? replacements && lib.oldestSupportedReleaseIsAtLeast 2405) ''
+    warnIf (args ? replacements && oldestSupportedReleaseIsAtLeast 2405) ''
       pkgs.substitute: For "${name}", `replacements` is used, which is deprecated since it doesn't support arguments with spaces. Use `substitutions` instead:
         substitutions = [ ${deprecationReplacement} ];'';
 in
@@ -52,11 +69,11 @@ optionalDeprecationWarning stdenvNoCC.mkDerivation (
     allowSubstitutes = false;
   }
   // args
-  // lib.optionalAttrs (args ? substitutions) {
+  // optionalAttrs (args ? substitutions) {
     substitutions =
       assert
-        lib.isList args.substitutions
-        || throw ''pkgs.substitute: For "${name}", `substitutions` is passed, which is expected to be a list, but it's a ${builtins.typeOf args.substitutions} instead.'';
-      lib.escapeShellArgs args.substitutions;
+        isList args.substitutions
+        || throw ''pkgs.substitute: For "${name}", `substitutions` is passed, which is expected to be a list, but it's a ${typeOf args.substitutions} instead.'';
+      escapeShellArgs args.substitutions;
   }
 )
