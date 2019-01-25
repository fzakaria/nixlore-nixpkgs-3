From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Including llvm/Pass.h leads to compilation error on Darwin
Date: Fri, 25 Jan 2019 21:10:42 +0000
Message-ID: <54588.c457729613@nixpkgs.nixlore.dev>
In-Reply-To: <54588@nixpkgs.nixlore.dev>
References: <54588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54588#issuecomment-457729613
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure on how to integrate that into a package.
In https://github.com/NixOS/nixpkgs/blob/3ff636fb2e756ac57d7f0007dc2c6c2425401997/pkgs/development/compilers/ldc/default.nix#L125 the test is called and within that testsuite the command which is executed looks like this:

`clang++ -O3 -I/nix/store/v2cy85wwsr664hc0s9njqyjm4byrgkgg-llvm-5.0.2/include -stdlib=libc++ -fPIC -fvisibility-inlines-hidden -std=c++11 -pedantic -O3 -DNDEBUG -fno-exceptions -DLLVM_BUILD_GLOBAL_ISEL -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -fno-rtti -fpic -Wl,-flat_namespace -Wl,-undefined,suppress -shared /private/tmp/nix-build-ldcBuild-1.14.0-beta1.drv-14/ldc-1.14.0-beta1-src/tests/plugins/addFuncEntryCall/addFuncEntryCallPass.cpp -o addFuncEntryCallPass.so`

I am not able to change that commandline and adding `clang` to the nativeBuildInputs wasn't enough.
