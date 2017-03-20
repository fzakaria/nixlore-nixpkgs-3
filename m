From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb and gdb need to be signed on darwin
Date: Mon, 20 Mar 2017 04:33:16 +0000
Message-ID: <18420.c287677312@nixpkgs.nixlore.dev>
In-Reply-To: <18420@nixpkgs.nixlore.dev>
References: <18420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18420#issuecomment-287677312
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The header file in question, `DNBConfig.h`, is actually generated during the building process; its missing status is due to parallel building.  With the below patch, I can extend the building process to almost the final stage, where the failure of searching for `codesign` aborts it.  But as #17406 suggests, there seems to be no simple solutions for this problem.

```
diff --git a/pkgs/development/compilers/llvm/3.7/lldb.nix b/pkgs/development/compilers/llvm/3.7/lldb.nix
index 294410f998..7ded817d4a 100644
--- a/pkgs/development/compilers/llvm/3.7/lldb.nix
+++ b/pkgs/development/compilers/llvm/3.7/lldb.nix
@@ -10,6 +10,9 @@
 , clang-unwrapped
 , python2
 , version
+, darwin
+, libxml2
+, perl
 }:

 stdenv.mkDerivation {
@@ -23,9 +26,15 @@ stdenv.mkDerivation {
       scripts/Python/build-swig-Python.sh
   '';

-  buildInputs = [ cmake python2 which swig ncurses zlib libedit ];
+  buildInputs = [ cmake python2 which swig ncurses zlib libedit ]
+    ++ stdenv.lib.optionals stdenv.isDarwin
+         (with darwin; [ bootstrap_cmds  ])
+           ++ (with darwin.apple_sdk.frameworks; [ Carbon Cocoa Foundation ])
+           ++ [ libxml2 perl ];

-  preConfigure = ''
+  preConfigure = if stdenv.isDarwin then ''
+    export LDFLAGS="-ldl"
+  '' else ''
     export CXXFLAGS="-pthread"
     export LDFLAGS="-ldl"
   '';
@@ -38,7 +47,7 @@ stdenv.mkDerivation {
     "-DLLDB_DISABLE_LIBEDIT=1" # https://llvm.org/bugs/show_bug.cgi?id=28898
   ];

-  enableParallelBuilding = true;
+  enableParallelBuilding = !stdenv.isDarwin;

   meta = {
     description = "A next-generation high-performance debugger";
```
