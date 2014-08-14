From: "Gergely Risko" <errge@nilcons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Merge 3 runtime zlibs to 1
Date: Thu, 14 Aug 2014 00:46:56 +0000
Message-ID: <3584.patch.bfa8d1e3b388@nixpkgs.nixlore.dev>
In-Reply-To: <3584@nixpkgs.nixlore.dev>
References: <3584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3584/commits/bfa8d1e3b388a62060dbc35d3dd5a5b0e2f93576
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were 3 zlibs laying around in case of linux:
  - 1 used by gcc (for JAR handling in the Java frontend),
  - 1 used by stdenv other tools (e.g. binutils),
  - 1 for the rest of the system.

This was because of some knot-tying issues in the stage/round logic in
the linux specific pure stdenv builder.
---
 pkgs/stdenv/linux/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 23cccf223f4f..ff28d4eff249 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -248,6 +248,9 @@ rec {
     bootStdenv = stdenvLinuxBoot4;
   };
 
+  finalZlib = stdenvLinuxBoot3Pkgs.zlib;
+  finalBinutils = stdenvLinuxBoot4Pkgs.binutils.override { zlib = finalZlib; };
+  finalGCC = stdenvLinuxBoot4.gcc.gcc.override { zlib = finalZlib; };
 
   # 10) Construct the final stdenv.  It uses the Glibc and GCC, and
   #     adds in a new binutils that doesn't depend on bootstrap-tools,
@@ -272,9 +275,10 @@ rec {
       ++ [stdenvLinuxBoot4Pkgs.patchelf stdenvLinuxBoot4Pkgs.paxctl ];
 
     gcc = wrapGCC rec {
-      inherit (stdenvLinuxBoot4Pkgs) binutils coreutils;
+      inherit (stdenvLinuxBoot4Pkgs) coreutils;
+      binutils = finalBinutils;
       libc = stdenvLinuxGlibc;
-      gcc = stdenvLinuxBoot4.gcc.gcc;
+      gcc = finalGCC;
       shell = stdenvLinuxBoot4Pkgs.bash + "/bin/bash";
       name = "";
     };
@@ -292,7 +296,8 @@ rec {
     overrides = pkgs: {
       inherit gcc;
       inherit (stdenvLinuxBoot3Pkgs) glibc;
-      inherit (stdenvLinuxBoot4Pkgs) binutils;
+      binutils = finalBinutils;
+      zlib = finalZlib;
       inherit (stdenvLinuxBoot4Pkgs)
         gzip bzip2 xz bash coreutils diffutils findutils gawk
         gnumake gnused gnutar gnugrep gnupatch patchelf
