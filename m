From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Mon, 13 May 2019 06:37:28 +0000
Message-ID: <20649.c491694375@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-491694375
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst how do you deal with `ldconfig -p` calls? E.g. when compiling the Cairo package:

```
  Building Cairo ───→ `~/.julia/packages/Cairo/p68X8/deps/build.log`
┌ Error: Error building `Cairo`: 
│ /sbin/ldconfig: Can't open cache file /nix/store/xqs95fqkjb1kd102yjv5h5q57gcsafb3-glibc-2.27/etc/ld.so.cache
│ : No such file or directory
│ ERROR: LoadError: failed process: Process(`/sbin/ldconfig -p`, ProcessExited(1)) [1]
│ Stacktrace:
│  [1] error(::String, ::Base.Process, ::String, ::Int64, ::String) at ./error.jl:42
│  [2] pipeline_error at ./process.jl:785 [inlined]
│  [3] (::getfield(Base, Symbol("##512#513")){Base.Process})() at ./process.jl:620
│  [4] iterate(::Base.EachLine{Base.PipeEndpoint}, ::Nothing) at ./io.jl:880 (repeats 2 times)
│  [5] read_sonames() at /home/daniel/.julia/packages/BinDeps/ZEval/src/dependencies.jl:398
│  [6] lookup_soname at /home/daniel/.julia/packages/BinDeps/ZEval/src/dependencies.jl:431 [inlined]
│  [7] #_find_library#42(::Type, ::Function, ::BinDeps.LibraryDependency) at /home/daniel/.julia/packages/BinDeps/ZEval/src/dependencies.jl:708
│  [8] _find_library at /home/daniel/.julia/packages/BinDeps/ZEval/src/dependencies.jl:643 [inlined]
│  [9] JuliaLang/julia#45 at ./none:0 [inlined]
│  [10] iterate at ./generator.jl:47 [inlined]
│  [11] collect(::Base.Generator{Array{BinDeps.LibraryDependency,1},getfield(BinDeps, Symbol("##45#46"))}) at ./array.jl:606
│  [12] satisfy!(::BinDeps.LibraryGroup, ::Array{DataType,1}) at /home/daniel/.julia/packages/BinDeps/ZEval/src/dependencies.jl:806
│  [13] satisfy!(::BinDeps.LibraryGroup) at /home/daniel/.julia/packages/BinDeps/ZEval/src/dependencies.jl:874
│  [14] top-level scope at /home/daniel/.julia/packages/BinDeps/ZEval/src/dependencies.jl:977
│  [15] include at ./boot.jl:326 [inlined]
│  [16] include_relative(::Module, ::String) at ./loading.jl:1038
│  [17] include(::Module, ::String) at ./sysimg.jl:29
│  [18] include(::String) at ./client.jl:403
│  [19] top-level scope at none:0
│ in expression starting at /home/daniel/.julia/packages/Cairo/p68X8/deps/build.jl:176
└ @
```
