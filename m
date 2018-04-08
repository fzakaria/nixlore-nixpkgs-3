From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] gdb, lldb: codesign it!
Date: Sun, 08 Apr 2018 23:55:36 +0000
Message-ID: <38624.patch.ca788ecac4ce@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624/commits/ca788ecac4ce5d147c4d1ae146d1aadf43128952
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives us the codesigned derivation darwin.gdb, darwin.lldb, and
darwin.dtrace.

Fixes #18420
Fixes #17406
---
 pkgs/top-level/darwin-packages.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index d1d5aa470bca..164c981da040 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -1,7 +1,20 @@
-{ pkgs, darwin, stdenv, callPackage, callPackages, newScope }:
+{ pkgs, darwin, stdenv, callPackage, callPackages, newScope, runCommand, config }:
 
 let
   apple-source-releases = callPackage ../os-specific/darwin/apple-source-releases { };
+
+
+  codesign = drv: runCommand "codesign" {
+    nativeBuildInputs = [apple-source-releases.security_systemkeychain];
+  } ''
+    mkdir -p $out/bin
+    for bin in ${drv}/bin/*; do
+      cp $bin $out/bin
+    done
+    for bin in $out/bin/*; do
+      codesign -s ${config.codesign_identity or "nixpkgs"} $bin
+    done
+  '';
 in
 
 (apple-source-releases // {
@@ -69,4 +82,8 @@ in
 
   darling = callPackage ../os-specific/darwin/darling/default.nix { };
 
+  # sign some things that need signatures to work
+  gdb = codesign pkgs.gdb;
+  lldb = codesign pkgs.lldb;
+  dtrace = codesign pkgs.dtrace-xcode;
 })
