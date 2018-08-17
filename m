From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Fri, 17 Aug 2018 02:18:52 +0000
Message-ID: <30670.c413738063@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-413738063
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When working with plain C (not C++), the following worked for me (in a `shellHook`):
```
    export CLANG="${clang_4}/bin/clang -I ${llvmPackages_4.clang.libc_dev}/include"
```
And for C++, the following worked:
```bash
with import <nixpkgs> { }; llvmPackages_6.libcxxStdenv.mkDerivation {
  name        = "test-iostream";
  src         = lib.sourceFilesBySuffices ./. [".cpp"];
  buildPhase  = ''
    clang -isystem ${llvmPackages_6.libcxx}/include/c++/v1 -O1 -g -emit-llvm -c *.cpp
  '';
  installPhase = ''
    mkdir -p $out
    mv *.bc $out
  '';
}

```
