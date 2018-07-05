From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] rewrite wrapCommand
Date: Thu, 05 Jul 2018 15:56:37 +0000
Message-ID: <43074.patch.808c1f48778e@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/808c1f48778e9e1c482df12f1de2f9c7f55e5607
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds two new builders:

- buildTree
- wrapExecutable

These each can be used to run wrapCommand.

buildTree can be used to generate an output path from an attribute
list of directories. For instance:

buildTree "test" {
  "/bin" = "${lib.getBin libxml2}/bin";
  "/lib" = "${lib.getLib libxml2}/lib";
  "/share/man" = "${lib.getOutput "man" libxml2}/share/man";
  "/share/doc" = "${lib.getOutput "doc" libxml2}/share/doc";
} {}

Puts the multiple output derivation libxml2 back into one output.

wrapExecutable will use makeWrapper to generate a single output
wrapped version of the old executable. For instance:

wrapExecutable "bash" {
  executable = "";
  makeWrapperArgs = [
    "--prefix" "PATH" ":"
    (lib.makeSearchPathOutput "bin" "bin" [ a b c d e f ])
  [])
}

Will generate wrapped bash with a, b, c, d, e, & f in the PATH.
---
 pkgs/build-support/trivial-builders.nix | 33 ++++++++++++++++++-------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 0fbeabca7085..c3a5366f7f22 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -206,20 +206,35 @@ rec {
   # Copy a list of paths to the Nix store.
   copyPathsToStore = builtins.map copyPathToStore;
 
-  # Create a wrapped binary from a file
-  wrapCommand = name: # the name of the command
-    { version
-    , executable
-    , ...
-    }@args: runCommand "${name}-${version}" (
-    (builtins.removeAttrs args ["version" "executable"]) // {
+  # Wrap an executable with makeWrapper.
+  wrapExecutable = name: { executable
+                         , makeWrapperArgs ? [], ... }@args: runCommand name
+    ((builtins.removeAttrs args ["executable" "makeWrapperArgs"]) // {
       nativeBuildInputs = [makeWrapper];
+      inherit makeWrapperArgs;
       # Pointless to do this on a remote machine.
       preferLocalBuild = true;
       allowSubstitutes = false;
     }) ''
       local -a args="($makeWrapperArgs)"
-      makeWrapper ${executable} $out/bin/${name} ''${args[@]}
-  '';
+      makeWrapper ${executable} $out ''${args[@]}
+    '';
 
+  # Build a tree from an attribute mapping of paths to files.
+  buildTree = name: tree: args: runCommand name (args // {
+    # Pointless to do this on a remote machine.
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+  }) (lib.concatStringsSep "\n" (lib.attrValues (lib.mapAttrs (path: file: ''
+      mkdir -p $(dirname $out${path})
+      ln -s ${file} $out${path}
+    '') tree)));
+
+  # Create a wrapped binary from a file
+  wrapCommand = name: { version, executable, makeWrapperArgs ? [], ... }@args:
+    buildTree "${name}-${version}" {
+      "/bin/${name}" = wrapExecutable "${name}-wrapper" ({
+        inherit executable makeWrapperArgs;
+      } // (removeAttrs args ["version" "executable" "makeWrapperArgs"]));
+    } (removeAttrs args ["version" "executable" "makeWrapperArgs"]);
 }
