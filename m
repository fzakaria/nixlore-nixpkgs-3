From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0 fails to build
Date: Tue, 29 Jan 2019 21:26:38 +0000
Message-ID: <54634.c458713461@nixpkgs.nixlore.dev>
In-Reply-To: <54634@nixpkgs.nixlore.dev>
References: <54634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54634#issuecomment-458713461
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems after running the install from `unstable` I now have julia 1.0.3:
```
julia> versioninfo()
Julia Version 1.0.3
Commit 099e826241 (2018-12-18 01:34 UTC)
Platform Info:
  OS: Linux (x86_64-unknown-linux-gnu)
  CPU: Intel(R) Core(TM) i5-5250U CPU @ 1.60GHz
  WORD_SIZE: 64
  LIBM: libopenlibm
  LLVM: libLLVM-6.0.0 (ORCJIT, broadwell)
```
however trying to show a simple plot using `Gadfly` results in this:

```
julia> using Gadfly
[ Info: Precompiling Gadfly [c91e804a-d5a3-530f-b6f0-dfbca275c004]
ERROR: LoadError: No deps.jl file could be found. Please try running Pkg.build("Arpack").
Currently, the build command might fail when Julia has been built from source
and the recommendation is to use the official binaries from julialang.org.
For more info see https://github.com/JuliaLinearAlgebra/Arpack.jl/issues/5.

Stacktrace:
 [1] top-level scope at /home/doyougnu/.julia/packages/Arpack/UiiMc/src/Arpack.jl:19
 [2] include at ./boot.jl:317 [inlined]
 [3] include_relative(::Module, ::String) at ./loading.jl:1044
 [4] include(::Module, ::String) at ./sysimg.jl:29
 [5] top-level scope at none:2
 [6] eval at ./boot.jl:319 [inlined]
 [7] eval(::Expr) at ./client.jl:393
 [8] top-level scope at ./none:3
in expression starting at /home/doyougnu/.julia/packages/Arpack/UiiMc/src/Arpack.jl:16
```

tracking down Arpack and trying to build yields:

```
julia> Pkg.build("Arpack")
  Building Arpack → `~/.julia/packages/Arpack/UiiMc/deps/build.log`
┌ Error: Error building `Arpack`:
│ ERROR: LoadError: LibraryProduct(nothing, ["libarpack"], :libarpack, "Prefix(/home/doyo
│ Stacktrace:
│  [1] error(::String) at ./error.jl:33
│  [2] #write_deps_file#152(::Bool, ::Function, ::String, ::Array{LibraryProduct,1}) at /
│  [3] (::getfield(BinaryProvider, Symbol("#kw##write_deps_file")))(::NamedTuple{(:verbos
e:0
│  [4] top-level scope at none:0
│  [5] include at ./boot.jl:317 [inlined]
│  [6] include_relative(::Module, ::String) at ./loading.jl:1044
│  [7] include(::Module, ::String) at ./sysimg.jl:29
│  [8] include(::String) at ./client.jl:392
│  [9] top-level scope at none:0
│ in expression starting at /home/doyougnu/.julia/packages/Arpack/UiiMc/deps/build.jl:74
└ @ Pkg.Operations /build/source/usr/share/julia/stdlib/v1.0/Pkg/src/Operations.jl:1097
```

Looks like this is a well known [issue](https://github.com/JuliaLinearAlgebra/Arpack.jl/issues/5) on Linux when building Julia from source.
