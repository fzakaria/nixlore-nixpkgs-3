From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do we need LLVM 3.3 through 3.7 in nixpkgs?
Date: Wed, 02 Mar 2016 15:49:15 +0000
Message-ID: <12310.c191296364@nixpkgs.nixlore.dev>
In-Reply-To: <12310@nixpkgs.nixlore.dev>
References: <12310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12310#issuecomment-191296364
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we kill `llvm_33`?

```
$ git grep llvm_33
pkgs/top-level/all-packages.nix:  clang_33 = wrapCC (clangUnwrapped llvm_33 ../development/compilers/llvm/3.3/clang.nix);
pkgs/top-level/all-packages.nix:    llvm = llvm_33;
pkgs/top-level/all-packages.nix:  llvm_33 = callPackage ../development/compilers/llvm/3.3/llvm.nix { };

[ielectric@guava:~/dev/nixpkgs]$ on release-16.03
$ git grep clang_33
pkgs/top-level/all-packages.nix:  clang_33 = wrapCC (clangUnwrapped llvm_33 ../development/compilers/llvm/3.3/clang.nix);
```
