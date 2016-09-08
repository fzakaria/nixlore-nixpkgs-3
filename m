From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb and gdb need to be signed on darwin
Date: Thu, 08 Sep 2016 08:57:04 +0000
Message-ID: <18420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18420
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
In file included from /private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-lldb-3.7.1.drv-0/lldb-3.7.1.src/tools/debugserver/source/DNBArch.h:18:
/private/var/folders/1f/2mj_ng1n2y3_wc59fgw3fn_r0000gn/T/nix-build-lldb-3.7.1.drv-0/lldb-3.7.1.src/tools/debugserver/source/MacOSX/MachException.h:20:10: fatal error: 'DNBConfig.h' file not found
#include "DNBConfig.h"
         ^
1 error generated.
```
### Steps to reproduce
- Apply a patch

```
diff --git a/pkgs/development/compilers/llvm/3.7/default.nix b/pkgs/development/compilers/llvm/3.7/default.nix
index d7864d1..857ed02 100644
--- a/pkgs/development/compilers/llvm/3.7/default.nix
+++ b/pkgs/development/compilers/llvm/3.7/default.nix
@@ -1,6 +1,6 @@
-{ newScope, stdenv, isl, fetchurl, overrideCC, wrapCC }:
+{ newScope, stdenv, isl, fetchurl, overrideCC, wrapCC, libxml2, darwin, perl }:
 let
-  callPackage = newScope (self // { inherit stdenv isl version fetch; });
+  callPackage = newScope (self // { inherit stdenv isl version fetch libxml2 darwin; });

   version = "3.7.1";

diff --git a/pkgs/development/compilers/llvm/3.7/lldb.nix b/pkgs/development/compilers/llvm/3.7/lldb.nix
index fe69130..3416516 100644
--- a/pkgs/development/compilers/llvm/3.7/lldb.nix
+++ b/pkgs/development/compilers/llvm/3.7/lldb.nix
@@ -10,6 +10,9 @@
 , clang-unwrapped
 , python
 , version
+, libxml2
+, darwin
+, perl
 }:

 stdenv.mkDerivation {
@@ -23,7 +26,13 @@ stdenv.mkDerivation {
       scripts/Python/build-swig-Python.sh
   '';

-  buildInputs = [ cmake python which swig ncurses zlib libedit ];
+  buildInputs = [ cmake python which swig ncurses zlib libedit
+  
+  libxml2
+  darwin.apple_sdk.frameworks.Foundation
+  perl
+  darwin.bootstrap_cmds
+];

   preConfigure = ''
     export CXXFLAGS="-pthread"
```
- Build lldb
## Technical details
- System: OSX 10.9+

The problem is that both gdb and  lldb need to be signed in order to work on OSX. It is said that lldb needs the certificate at the build time.

Similar bug in https://github.com/Homebrew/legacy-homebrew/issues/39621

Codesigning guides for [lldb](https://llvm.org/svn/llvm-project/lldb/trunk/docs/code-signing.txt) and [gdb](https://gcc.gnu.org/onlinedocs/gcc-4.9.2/gnat_ugn/Codesigning-the-Debugger.html)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18420
