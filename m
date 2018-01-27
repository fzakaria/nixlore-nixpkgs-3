From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: Remove examples platforms' `bigEndian` attr
Date: Sat, 27 Jan 2018 01:56:48 +0000
Message-ID: <34315.patch.46d501af3455@nixpkgs.nixlore.dev>
In-Reply-To: <34315@nixpkgs.nixlore.dev>
References: <34315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34315/commits/46d501af3455aaf73796fd2906acb112f9455d1e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They still have `parsed.cpu.significantByte` which has the same info.
---
 lib/systems/examples.nix        | 5 -----
 pkgs/top-level/all-packages.nix | 1 -
 2 files changed, 6 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 8d7d2440e889..31d96ab28f72 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -11,7 +11,6 @@ rec {
 
   sheevaplug = rec {
     config = "armv5tel-unknown-linux-gnueabi";
-    bigEndian = false;
     arch = "armv5tel";
     float = "soft";
     libc = "glibc";
@@ -21,7 +20,6 @@ rec {
 
   raspberryPi = rec {
     config = "armv6l-unknown-linux-gnueabihf";
-    bigEndian = false;
     arch = "armv6l";
     float = "hard";
     fpu = "vfp";
@@ -32,7 +30,6 @@ rec {
 
   armv7l-hf-multiplatform = rec {
     config = "arm-unknown-linux-gnueabihf";
-    bigEndian = false;
     arch = "armv7-a";
     float = "hard";
     fpu = "vfpv3-d16";
@@ -43,7 +40,6 @@ rec {
 
   aarch64-multiplatform = rec {
     config = "aarch64-unknown-linux-gnu";
-    bigEndian = false;
     arch = "aarch64";
     libc = "glibc";
     platform = platforms.aarch64-multiplatform;
@@ -68,7 +64,6 @@ rec {
 
   fuloongminipc = rec {
     config = "mips64el-unknown-linux-gnu";
-    bigEndian = false;
     arch = "mips";
     float = "hard";
     libc = "glibc";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dddadcf2b7eb..c7fe74da62e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5363,7 +5363,6 @@ with pkgs;
           # Ben Nanonote system
           crossSystem = {
             config = crossPrefix;
-            bigEndian = true;
             arch = "mips";
             float = "soft";
             libc = "uclibc";
