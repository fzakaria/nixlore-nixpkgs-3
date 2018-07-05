From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] trivial-builders: add wrapCommand function
Date: Thu, 05 Jul 2018 15:56:27 +0000
Message-ID: <43074.patch.96b612ce4c32@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/96b612ce4c323c3936a13e367ca15d2e28ad40f3
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a useful way to wrap a command without having to use a full
mkDerivation. There are a couple of options that can be passed to
control it.
---
 pkgs/build-support/default.nix          |  1 +
 pkgs/build-support/trivial-builders.nix | 18 +++++++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/default.nix b/pkgs/build-support/default.nix
index 95cfc870a385..bd93a7bdbfa7 100644
--- a/pkgs/build-support/default.nix
+++ b/pkgs/build-support/default.nix
@@ -3,6 +3,7 @@
 let
   trivialBuilders = import ./trivial-builders.nix {
     inherit lib stdenv stdenvNoCC lndir;
+    inherit (setupHooks) makeWrapper;
   };
 
   setupHooks = import ./setup-hooks {
diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index f9816b2d0d7c..0fbeabca7085 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, stdenvNoCC, lndir }:
+{ lib, stdenv, stdenvNoCC, lndir, makeWrapper }:
 
 let
 
@@ -206,4 +206,20 @@ rec {
   # Copy a list of paths to the Nix store.
   copyPathsToStore = builtins.map copyPathToStore;
 
+  # Create a wrapped binary from a file
+  wrapCommand = name: # the name of the command
+    { version
+    , executable
+    , ...
+    }@args: runCommand "${name}-${version}" (
+    (builtins.removeAttrs args ["version" "executable"]) // {
+      nativeBuildInputs = [makeWrapper];
+      # Pointless to do this on a remote machine.
+      preferLocalBuild = true;
+      allowSubstitutes = false;
+    }) ''
+      local -a args="($makeWrapperArgs)"
+      makeWrapper ${executable} $out/bin/${name} ''${args[@]}
+  '';
+
 }
