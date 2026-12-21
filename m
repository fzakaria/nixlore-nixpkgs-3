From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] root: 6.42.00 -> 6.42.02
Date: Mon, 21 Dec 2026 21:33:59 +0000
Message-ID: <605724.patch.bfc342b4e62e@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/bfc342b4e62e5af3a55c43f07fc70ae26611aa66
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update ROOT, and also set the C++ standard to C++20 explicitly. That's
because of ROOT also being a C++ interpreter, and downstream project
that use the interpreter need to use a consistent C++ version. And right
now, because ROOT takes the default C++ version of the compiler, the
ROOT C++ version is inconsistent between Linux and Nix Darwin (C++20 vs.
C++17), which makes things unnecessarily complicated.
---
 pkgs/by-name/ro/root/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index ffb111267fe9..fef6f9c372fa 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -58,7 +58,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "root";
-  version = "6.42.00";
+  version = "6.42.02";
 
   passthru = {
     tests = import ./tests { inherit callPackage; } // {
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${finalAttrs.version}.source.tar.gz";
-    hash = "sha256-lkmtFtV3O9BRmetePMoVgIR6MMlZ4+aMNxe0ccFUxLI=";
+    hash = "sha256-hNUEGUpg4SYe8miiit4DuHuiVJJpW3gfkaOi9e8VIr0=";
   };
 
   # Hashes are checked at ROOT build time, so wrong downloads will not be silently accepted
@@ -182,6 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    "-DCMAKE_CXX_STANDARD=20"
     "-DClang_DIR=${finalAttrs.clang}/lib/cmake/clang"
     "-Dbuiltin_clang=OFF"
     "-Dbuiltin_llvm=OFF"
