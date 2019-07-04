From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] Build with clangStdenv for now and pass GCC headers
Date: Thu, 04 Jul 2019 22:53:31 +0000
Message-ID: <64319.patch.6cbc561e37be@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/6cbc561e37bed001e556567f35ad42614a3dcea9
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 13 +++++++++----
 pkgs/development/interpreters/cling/flags.nix   |  7 +++----
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 1458274146d8..7cd236ae6c6e 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -1,6 +1,6 @@
-{ clangStdenv,
-  python,
+{ python,
   fetchFromGitHub,
+  clangStdenv,
   libffi,
   git,
   cmake,
@@ -21,8 +21,13 @@
 }:
 
 let
+  # Make sure to use the stdenv that uses libc++ (the LLVM C++ standard library)
+  # and not libstdc++ (the GNU one)
+  # envToUse = llvmPackages_5.libcxxStdenv;
+  envToUse = clangStdenv;
+
   # For using cling as a library (i.e. with xeus-cling)
-  clingFull = clangStdenv.mkDerivation rec {
+  clingFull = envToUse.mkDerivation rec {
     name = "cling";
 
     src = fetchgit {
@@ -95,7 +100,7 @@ if isolate then
     buildInputs = [makeWrapper];
   } ''
     makeWrapper ${baseCling}/bin/cling $out/bin/cling \
-      --add-flags "${clangStdenv.lib.concatStringsSep " " (callPackage ./flags.nix {cling = baseCling;})}"
+      --add-flags "${envToUse.lib.concatStringsSep " " (callPackage ./flags.nix {cling = baseCling;})}"
   ''
 else
   baseCling
diff --git a/pkgs/development/interpreters/cling/flags.nix b/pkgs/development/interpreters/cling/flags.nix
index bce1e2a4e9a9..f93c48b8165a 100644
--- a/pkgs/development/interpreters/cling/flags.nix
+++ b/pkgs/development/interpreters/cling/flags.nix
@@ -1,4 +1,4 @@
-{cling, llvmPackages_5, glibc}:
+{cling, gcc-unwrapped, glibc}:
 
 # This file contains a list of flags used to "isolate" a Cling installation.
 # This means
@@ -18,11 +18,10 @@
 [
   "-nostdinc"
   "-nostdinc++"
+  "-I" "${gcc-unwrapped}/include/c++/9.3.0"
   "-I" "${cling}/include"
   "-I" "${glibc.dev}/include"
-  "-I" "${llvmPackages_5.libcxx}/include/c++/v1"
+  "-I" "${gcc-unwrapped}/include/c++/9.3.0/x86_64-unknown-linux-gnu"
   "-I" "${cling}/lib/clang/5.0.2/include"
   "-L" "${cling}/lib"
-  "-L" "${llvmPackages_5.libcxx}/lib"
-  "-l" "${llvmPackages_5.libcxx}/lib/libc++.so"
 ]
