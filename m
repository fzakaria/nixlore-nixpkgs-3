From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Thu, 13 Feb 2020 09:15:57 +0000
Message-ID: <78482.c585627469@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-585627469
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieGoldeneEnte rebased and squashed. PTAL, especially the commit message.

I think the last unresolved problem is
```
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libLLVM-' doesn't match anything in file '/nix/store/79zq8l1qcm5r84cisrxpvpx9la6zw903-llvm-10.0.0-branch/lib/cmake/llvm/LLVMExports-release.cmake'
```
what should we do on this?

Then we now have
``` diff
diff -u -r --color pkgs/development/compilers/llvm/9/clang/default.nix pkgs/development/compilers/llvm/10/clang/default.nix
--- pkgs/development/compilers/llvm/9/clang/default.nix      2020-02-05 13:50:53.682866235 +0100
+++ pkgs/development/compilers/llvm/10/clang/default.nix     2020-02-13 10:12:19.021121376 +0100
@@ -1,4 +1,4 @@
-{ stdenv, fetch, cmake, libxml2, llvm, version, clang-tools-extra_src, python3, lld
+{ stdenv, fetch, cmake, libxml2, llvm, version, clang-tools-extra_src, python
 , fixDarwinDylibNames
```
