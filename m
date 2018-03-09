From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Fri, 09 Mar 2018 16:51:00 +0000
Message-ID: <36669.patch.c83988287c7b@nixpkgs.nixlore.dev>
In-Reply-To: <36669@nixpkgs.nixlore.dev>
References: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669/commits/c83988287c7bda8ff4cba1c500b70b56c78e6e50
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of playing a cat-and-mouse game of finding out what feature we
managed to miss enabling in our own variant of busybox shell, just
use a minimal version of Bash.

At current point the Bash version is roughly 500 kB bigger.
---
 .../linux/busybox/sandbox-shell.nix           | 27 --------------
 pkgs/shells/bash/sandbox-shell.nix            | 36 +++++++++++++++++++
 pkgs/tools/package-management/nix/default.nix |  4 +--
 pkgs/top-level/all-packages.nix               |  5 ++-
 4 files changed, 42 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/busybox/sandbox-shell.nix
 create mode 100644 pkgs/shells/bash/sandbox-shell.nix

diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
deleted file mode 100644
index b94fae7f787b..000000000000
--- a/pkgs/os-specific/linux/busybox/sandbox-shell.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ busybox, hostPlatform }:
-
-# Minimal shell for use as basic /bin/sh in sandbox builds
-busybox.override {
-  # musl roadmap has RISC-V support projected for 1.1.20
-  useMusl = !hostPlatform.isRiscV;
-  enableStatic = true;
-  enableMinimal = true;
-  extraConfig = ''
-    CONFIG_FEATURE_FANCY_ECHO y
-    CONFIG_FEATURE_SH_MATH y
-    CONFIG_FEATURE_SH_MATH_64 y
-
-    CONFIG_ASH y
-    CONFIG_ASH_OPTIMIZE_FOR_SIZE y
-
-    CONFIG_ASH_ALIAS y
-    CONFIG_ASH_BASH_COMPAT y
-    CONFIG_ASH_CMDCMD y
-    CONFIG_ASH_ECHO y
-    CONFIG_ASH_GETOPTS y
-    CONFIG_ASH_INTERNAL_GLOB y
-    CONFIG_ASH_JOB_CONTROL y
-    CONFIG_ASH_PRINTF y
-    CONFIG_ASH_TEST y
-  '';
-}
diff --git a/pkgs/shells/bash/sandbox-shell.nix b/pkgs/shells/bash/sandbox-shell.nix
new file mode 100644
index 000000000000..d7042daa6a76
--- /dev/null
+++ b/pkgs/shells/bash/sandbox-shell.nix
@@ -0,0 +1,36 @@
+{ stdenv, lib, bash, glibc, musl }:
+
+let
+  # musl roadmap has RISC-V support projected for 1.1.20
+  useMusl = !stdenv.hostPlatform.isRiscV;
+
+in
+
+# Minimal shell for use as basic /bin/sh in sandbox builds
+bash.overrideAttrs (attrs: {
+  outputs = [ "out" ];
+
+  # Musl baseline size is 957K
+  configureFlags = (attrs.configureFlags or []) ++ [
+    "--disable-help-builtin"            # -56 K
+    "--disable-multibyte"               # -206 K
+    "--with-bash-malloc=no"             # -20 K
+    "--disable-debugger"                # -4 K
+    "--disable-function-import"         # -0 K? probably gets implicitly disabled with -static
+    "--disable-bang-history"            # -4 K
+    "--disable-prompt-string-decoding"  # -0 K? probably already implicitly disabled without readline
+  ];
+
+  # Make a static build. It does have an --enable-static-link flag but it doesn't work.
+  buildInputs = (attrs.buildInputs or []) ++ lib.optional (!useMusl) glibc.static;
+  postConfigure = (attrs.postConfigure or "") + (if useMusl then ''
+    makeFlagsArray+=("CC=${stdenv.cc.targetPrefix}cc -Os -static -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
+  '' else ''
+    makeFlagsArray+=("CC=${stdenv.cc.targetPrefix}cc -Os -static")
+  '');
+
+  # Strip further, seems to be needed for some reason.
+  postFixup = (attrs.postFixup or "") + ''
+    strip $out/bin/bash
+  '';
+})
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index a768ff848021..44fd90b8c26b 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, fetchFromGitHub, perl, curl, bzip2, sqlite, openssl ? null, xz
 , pkgconfig, boehmgc, perlPackages, libsodium, aws-sdk-cpp, brotli
 , autoreconfHook, autoconf-archive, bison, flex, libxml2, libxslt, docbook5, docbook5_xsl
-, libseccomp, busybox-sandbox-shell
+, libseccomp, bash-sandbox-shell
 , hostPlatform, buildPlatform
 , storeDir ? "/nix/store"
 , stateDir ? "/nix/var"
@@ -10,7 +10,7 @@
 
 let
 
-  sh = busybox-sandbox-shell;
+  sh = bash-sandbox-shell;
 
   common = { name, suffix ? "", src, fromGit ? false }: stdenv.mkDerivation rec {
     inherit name src;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f464d3cb288..0201dee9fe33 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5678,6 +5678,10 @@ with pkgs;
     texinfo = null;
     interactive = stdenv.isCygwin; # patch for cygwin requires readline support
   });
+  bash-sandbox-shell = callPackage ../shells/bash/sandbox-shell.nix { };
+
+  # TODO: release.nix in Nix still refers to it via this name
+  busybox-sandbox-shell = bash-sandbox-shell;
 
   # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
   bashInteractive = appendToName "interactive" (callPackage ../shells/bash/4.4.nix {
@@ -12876,7 +12880,6 @@ with pkgs;
   bridge-utils = callPackage ../os-specific/linux/bridge-utils { };
 
   busybox = callPackage ../os-specific/linux/busybox { };
-  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix { };
 
   cachefilesd = callPackage ../os-specific/linux/cachefilesd { };
 
