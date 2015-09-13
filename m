From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 3.7
Date: Sun, 13 Sep 2015 23:30:31 +0000
Message-ID: <9815.c139928283@nixpkgs.nixlore.dev>
In-Reply-To: <9815@nixpkgs.nixlore.dev>
References: <9815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9815#issuecomment-139928283
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, trivial fix. According to the man page, install_name_tool ignores the "-id" command when used on non-dylibs, but in OS X 10.11 this is no longer the case; it will give an error. Ralith, here is the patch to fix it:

<pre>
diff --git a/pkgs/development/compilers/llvm/3.7/libc++abi.nix b/pkgs/development/compilers/llvm/3.7/libc++abi.nix
index cbccfd4..a1b300f 100644
--- a/pkgs/development/compilers/llvm/3.7/libc++abi.nix
+++ b/pkgs/development/compilers/llvm/3.7/libc++abi.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {

   installPhase = if stdenv.isDarwin
     then ''
-      for file in lib/*; do
+      for file in lib/*.dylib; do
         # this should be done in CMake, but having trouble figuring out
         # the magic combination of necessary CMake variables
         # if you fancy a try, take a look at
</pre>
