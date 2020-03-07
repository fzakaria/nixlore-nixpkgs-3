From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc2 -> rc3
Date: Sat, 07 Mar 2020 16:54:59 +0000
Message-ID: <81819.c596107867@nixpkgs.nixlore.dev>
In-Reply-To: <81819@nixpkgs.nixlore.dev>
References: <81819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81819#issuecomment-596107867
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Meinersbur Thanks for the hints! I have included the three relevant commits as patches to `llvm` and `clang`, and now I see (in the polly-flavoured `llvm`):
```
[nix-shell:~/nixpkgs]$ cat /nix/store/l8ij9nzph5m6pl0dr9zn3k22p4zaqgzi-llvm-10.0.0rc3/lib/cmake/llvm/LLVMConfigExtensions.cmake
set(LLVM_STATIC_EXTENSIONS Polly)
```
How can I test whether the corresponding `clang` also picks up the polly-flavour?

Looks like we are fine:
```
[nix-shell:~/nixpkgs]$ $(nix-build -A llvmPackages_10.clang-polly-unwrapped)/bin/clang -O3 -mllvm -polly -c file.c

[nix-shell:~/nixpkgs]$ $(nix-build -A llvmPackages_10.clang-unwrapped)/bin/clang -O3 -mllvm -polly -c file.c
clang (LLVM option parsing): Unknown command line argument '-polly'.  Try: 'clang (LLVM option parsing) --help'
clang (LLVM option parsing): Did you mean '--color'?
```
The non-polly flavour doesn't understand `-polly`, while the former, based on `llvm-polly` does. In the `llvm-polly` build, we simply add `polly` as a subdirectory into `$sourceRoot/tools`. The `clang` build then picks it up from there via `cmake` config file. No `LLVM_ENABLE_PROJECTS=polly` (or such) flags are needed.
