From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bintools-wrapper, cc-wrapper, stdenv: infer propagateDoc automatically, but ...
Date: Wed, 05 Sep 2018 19:59:51 +0000
Message-ID: <46119.patch.6805be702d69@nixpkgs.nixlore.dev>
In-Reply-To: <46119@nixpkgs.nixlore.dev>
References: <46119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46119/commits/6805be702d69099de47cf67c69b8fb32b9b599e8
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... pin the old values in everywhere to avoid a mass rebuild.
---
 pkgs/build-support/bintools-wrapper/default.nix | 2 +-
 pkgs/build-support/cc-wrapper/default.nix       | 2 +-
 pkgs/stdenv/darwin/default.nix                  | 2 ++
 pkgs/stdenv/linux/default.nix                   | 1 +
 pkgs/top-level/all-packages.nix                 | 1 +
 5 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index b47081e258cb..4a26980e01ac 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -9,7 +9,7 @@
 , stdenvNoCC
 , bintools ? null, libc ? null, coreutils ? null, shell ? stdenvNoCC.shell, gnugrep ? null
 , nativeTools, noLibc ? false, nativeLibc, nativePrefix ? ""
-, propagateDoc ? !nativeTools
+, propagateDoc ? !nativeTools && bintools != null && bintools ? man
 , extraPackages ? [], extraBuildCommands ? ""
 , buildPackages ? {}
 , useMacosReexportHack ? false
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index a0c6913f0507..42b4f5e27c92 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -9,7 +9,7 @@
 , stdenvNoCC
 , cc ? null, libc ? null, bintools, coreutils ? null, shell ? stdenvNoCC.shell
 , nativeTools, noLibc ? false, nativeLibc, nativePrefix ? ""
-, propagateDoc ? !nativeTools
+, propagateDoc ? !nativeTools && cc != null && cc ? man
 , extraPackages ? [], extraBuildCommands ? ""
 , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
 , buildPackages ? {}
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index cda643c42fe3..ffbea65f9a37 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -75,6 +75,7 @@ in rec {
         inherit (last) stdenvNoCC;
 
         nativeTools  = false;
+        propagateDoc = true;
         nativeLibc   = false;
         inherit buildPackages coreutils gnugrep;
         libc         = last.pkgs.darwin.Libsystem;
@@ -377,6 +378,7 @@ in rec {
     shell       = "${pkgs.bash}/bin/bash";
 
     cc = pkgs.llvmPackages.libcxxClang.override {
+      propagateDoc = true;
       cc = pkgs.llvmPackages.clang-unwrapped;
     };
 
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index de58178a34ba..1200fa005d41 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -162,6 +162,7 @@ in
       binutils = import ../../build-support/bintools-wrapper {
         name = "bootstrap-stage0-binutils-wrapper";
         nativeTools = false;
+        propagateDoc = true;
         nativeLibc = false;
         buildPackages = { };
         libc = getLibc self;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e09e89b0b90e..838851879a51 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7306,6 +7306,7 @@ with pkgs;
     } @ extraArgs:
       callPackage ../build-support/cc-wrapper (let self = {
     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
+    propagateDoc = !(stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false);
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
     noLibc = !self.nativeLibc && (self.libc == null);
