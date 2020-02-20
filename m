From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: 1.1 -> 1.3
Date: Thu, 20 Feb 2020 05:32:21 +0000
Message-ID: <79174.c588617579@nixpkgs.nixlore.dev>
In-Reply-To: <79174@nixpkgs.nixlore.dev>
References: <79174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79174#issuecomment-588617579
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

julia  test failed

│   %5  = Test.Expr(:comparison, %2, ==, %4)                                                                                    [20/1955]
│   %6  = Test.Expr(:comparison, $(QuoteNode(:(test12806()))), :(==), $(QuoteNode(:((true, true, false, [1])))))
│         @_2 = Test.eval_test(%5, %6, $(QuoteNode(:(#= /build/source/test/core.jl:951 =#))), $(QuoteNode(false)))
└──       $(Expr(:leave, 1))
3 ─       goto #9
4 ┄       $(Expr(:leave, 1))
5 ─       #4111#_e = $(Expr(:the_exception))
│   %12 = #4111#_e isa Test.InterruptException
└──       goto #7 if not %12
6 ─       Test.rethrow()
└──       goto #8
7 ─       false
8 ┄ %17 = #4111#_e
│   %18 = Base.getproperty(Test.Base, :catch_stack)
│   %19 = (%18)()
│         @_2 = Test.Threw(%17, %19, $(QuoteNode(:(#= /build/source/test/core.jl:951 =#))))
└──       $(Expr(:pop_exception, :(%1)))
9 ┄ %22 = @_2
│         Test.do_test(%22, $(QuoteNode(:(test12806() == (true, true, false, [1])))))
└──       return
), 0x0000000000000001)  …  Ptr{Nothing} @0x00007fffc9b84b25, Ptr{Nothing} @0x00007ffff7aeb8a1, Ptr{Nothing} @0x00007fffc9b849d8, Ptr{Nothing} @0x00007ffff7aeb8a1, Ptr{Nothing} @0x00007fffc9b8487e, Ptr{Nothing} @0x00007ffff7aeb8a1, Ptr{Nothing} @0x00007fffc9b846f8, Ptr{Nothing} @0x00007fffc9b81c35, Ptr{Nothing} @0x00007ffff7af78ee, Ptr{Nothing} @0x0000000000000000] == Base.StackTraces.StackFrame[]
Error in testset REPL:
Test Failed at /build/source/usr/share/julia/stdlib/v1.3/REPL/test/replcompletions.jl:107

), 0x0000000000000001)  …  Ptr{Nothing} @0x00007fffc9b84b25, Ptr{Nothing} @0x00007ffff7aeb8a1, Ptr{Nothing} @0x00007fffc9b849d8, Ptr{Nothing} @0x00007ffff7aeb8a1, Ptr{Nothing} @0x00007fffc9b8487e, Ptr{Nothing} @0x00007ffff7aeb8a1, Ptr{Nothing} @0x00007fffc9b846f8, Ptr{Nothing} @0x00007fffc9b81c35, Ptr{Nothing} @0x00007ffff7af78ee, Ptr{Nothing} @0x0000000000000000] == Base.StackTraces.StackFrame[]
Error in testset REPL:
Test Failed at /build/source/usr/share/julia/stdlib/v1.3/REPL/test/replcompletions.jl:107
  Expression: count(isequal("REPL"), c) == 1
   Evaluated: 2 == 1
Error in testset precompile:
Error During Test at none:1
  Test threw exception
  Expression: precompile

Error in testset stress:
Error During Test at none:1
  Test threw exception
  Expression: stress

ERROR: LoadError: Test run finished with errors
in expression starting at /build/source/test/runtests.jl:62
make[1]: *** [Makefile:25: all] Error 1
make[1]: Leaving directory '/build/source/test'
make: *** [Makefile:584: testall] Error 2
builder for '/nix/store/az57bwbvh5fd346i29q4cwkqcnxsmdm3-julia-1.3.1.drv' failed with exit code 2
error: build of '/nix/store/az57bwbvh5fd346i29q4cwkqcnxsmdm3-julia-1.3.1.drv' failed
