From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Tue, 21 Apr 2020 13:05:04 +0000
Message-ID: <82694.rc412166384@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc411447647@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc411447647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r412166384
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -64,10 +64,13 @@ stdenv.mkDerivation rec {
>        patchShebangs .
>    '';
>  
> -  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isLinux ''
> +  postPatch = ''
> +    # Fix runnable/extra-files/cpp11.cpp:2:10: fatal error: 'cstddef' file not found
> +    substituteInPlace dmd/test/runnable/cpp11.d --replace " -std=c++11" " -std=c++11 -x c++"

Right, when I put back the `CC=$CXX`, this test fails:
```
Running dshell tests
 ... dshell/test6952.d
==============================
Test 'dshell/test6952.d' failed. The logged output:
[COMPILE_TEST] '/tmp/d/dmd/generated/linux/release/64/dmd' '-conf=' '-m64' '-fPIC' '-odtest_results/dshell/test6952' '-oftest_results/dshell/test6952/run' '-I=/tmp/d/dmd/test/dshell' '-I=test_results/dshell/test6952' '-I=/tmp/d/dmd/test/tools/dshell_prebuilt' '-i' '-i=-dshell_prebuilt' 'test_results/dshell_prebuilt.o' '/tmp/d/dmd/test/dshell/test6952.d'
[RUN_TEST] 'test_results/dshell/test6952/run'
core.exception.AssertError@/tmp/d/dmd/test/dshell/test6952.d(32): Couldn't find 'cc' in compiler output:
predefs   DigitalMars Posix linux ELFv1 CRuntime_Glibc CppRuntime_Gcc LittleEndian D_Version2 all D_SIMD D_InlineAsm_X86_64 X86_64 D_LP64 D_PIC assert D_ModuleInfo D_Exceptions D_TypeInfo D_HardFloat
binary    /tmp/d/dmd/generated/linux/release/64/dmd
version   v2.091.0

config
DFLAGS    (none)
parse     main
importall main
import    object	(dshell/extra-files/test6952/object.d)
semantic  main
semantic2 main
semantic3 main
code      main
function  main._start
function  main.main
g++ test_results/dshell/test6952/main.o -o test_results/dshell/test6952/main -g -m64 -nostartfiles -nostdlib -nodefaultlibs -lpthread -lm -lrt -ld
```
because that test expects to find either `cc` or `gcc` in the verbose output.
