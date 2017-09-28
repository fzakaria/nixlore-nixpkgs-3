From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Thu, 28 Sep 2017 23:35:29 +0000
Message-ID: <29877.c332991841@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-332991841
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Currently three cases are not supported:
1. Adding `clang` to build inputs yet using `gcc`.
2. Using `clang` and `gcc` compilers in the same derivation.
3. Installing `clang` into the system (and using it outside a derivation to compile C++ code).

So far there seems to be no need for the second case. The first is just inconvenient (and may be improved by exposing `llvmPackages.clang-unwrapped` as `libclang`). However, the third is valuable, and if we support it, this will likely add support for the other two.

(As an aside, `include-what-you-use` also requires manual specification of those `NIX_CXXSTDLIB_COMPILE` flags from `libstdc++-hook.sh` on the command line. This is not likely to be improved by changes to `clang`.)

@Ericson2314 Binding the wrapped `clang` to `libc++` sounds perfect.
