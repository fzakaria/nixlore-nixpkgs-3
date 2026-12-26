From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd.makedev: use the correct target machine
Date: Sat, 26 Dec 2026 21:47:40 +0000
Message-ID: <607787.patch.6d9d35965e90@nixpkgs.nixlore.dev>
In-Reply-To: <607787@nixpkgs.nixlore.dev>
References: <607787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607787/commits/6d9d35965e90a5ab221353707599403b22eca19d
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/default.nix            | 13 +++++++++++++
 .../bsd/openbsd/pkgs/makedev/package.nix            | 10 +++++++---
 pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix  | 13 ++-----------
 3 files changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/default.nix b/pkgs/os-specific/bsd/openbsd/default.nix
index 2c9dc92e24ab..8a15a022bed6 100644
--- a/pkgs/os-specific/bsd/openbsd/default.nix
+++ b/pkgs/os-specific/bsd/openbsd/default.nix
@@ -22,6 +22,19 @@ makeScopeWithSplicing' {
     // {
       version = "8.0";
 
+      openbsd-lib.mkBsdMachine =
+        platform:
+        {
+          aarch64 = "arm64";
+          armv7l = "armv7";
+          i486 = "i386";
+          i586 = "i386";
+          i686 = "i386";
+          x86_64 = "amd64";
+          riscv64 = "riscv64";
+        }
+        .${platform.parsed.cpu.name};
+
       stdenvLibcMinimal = stdenvNoLibc.override (old: {
         cc = old.cc.override {
           libc = self.libcMinimal;
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix
index 48f5b7176b20..a111c40637be 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makedev/package.nix
@@ -1,5 +1,7 @@
 {
   mkDerivation,
+  openbsd-lib,
+  stdenv,
   runtimeShell,
   m4,
 }:
@@ -7,6 +9,7 @@
 mkDerivation {
   pname = "MAKEDEV";
   path = "etc";
+  noCC = true;
 
   patches = [ ./bash.patch ];
 
@@ -15,6 +18,7 @@ mkDerivation {
   ];
 
   preBuild = ''
+    cd etc.${openbsd-lib.mkBsdMachine stdenv.targetPlatform}
     mkdir -p $out/share/doc
   '';
   buildTargets = [ "MAKEDEV" ];
@@ -22,14 +26,14 @@ mkDerivation {
   # patch some build artifacts
   # gnu m4 doesn't seem to recognize the expr() macro but it's only used for simple arithmetic so we convert it to bash
   postBuild = ''
-    substituteInPlace etc.$TARGET_MACHINE_ARCH/MAKEDEV --replace-fail "/bin/sh -" "${runtimeShell}"
-    sed -E -i -e '/^PATH=.*/d' -e 's/expr\((.*)\)/$((\1))/g' etc.$TARGET_MACHINE_ARCH/MAKEDEV
+    substituteInPlace MAKEDEV --replace-fail "/bin/sh -" "${runtimeShell}"
+    sed -E -i -e '/^PATH=.*/d' -e 's/expr\((.*)\)/$((\1))/g' MAKEDEV
   '';
 
   # The install procedure is also weird since this is supposed to live in /dev
   postInstall = ''
     mkdir -p $out/bin
-    cp etc.$TARGET_MACHINE_ARCH/MAKEDEV $out/bin
+    cp MAKEDEV $out/bin
     chmod +x $out/bin/MAKEDEV
   '';
 
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
index ce1d2419af43..3b0dcebef531 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
@@ -9,6 +9,7 @@
   source,
   bsdSetupHook,
   openbsdSetupHook,
+  openbsd-lib,
   makeMinimal,
   install,
   tsort,
@@ -28,16 +29,6 @@ lib.makeOverridable (
       else
         stdenv;
 
-    machineMap = {
-      aarch64 = "arm64";
-      armv7l = "armv7";
-      i486 = "i386";
-      i586 = "i386";
-      i686 = "i386";
-      x86_64 = "amd64";
-      riscv64 = "riscv64";
-    };
-
     archMap = {
       aarch64 = "aarch64";
       armv7l = "arm";
@@ -82,7 +73,7 @@ lib.makeOverridable (
       env = rec {
         HOST_SH = stdenv'.shell;
 
-        MACHINE = machineMap.${stdenv'.hostPlatform.parsed.cpu.name};
+        MACHINE = openbsd-lib.mkBsdMachine stdenv'.hostPlatform;
         MACHINE_ARCH = archMap.${stdenv'.hostPlatform.parsed.cpu.name};
         MACHINE_CPU = MACHINE_ARCH;
 
