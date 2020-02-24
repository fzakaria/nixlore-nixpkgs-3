From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: 1.1 -> 1.3
Date: Mon, 24 Feb 2020 21:51:42 +0000
Message-ID: <79174.c590566953@nixpkgs.nixlore.dev>
In-Reply-To: <79174@nixpkgs.nixlore.dev>
References: <79174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79174#issuecomment-590566953
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Parallel builds are enabled for julia_1.3. Can you check the environment variable `NIX_BUILD_CORES` and see how many cores you have enabled for building nix expressions?
> 
> And I unfortunately do not know how to skip tests.

before building LLVM(it did my cup core number), when compiling Julia that did a single thread. 
```
/build/source/src/codegen.cpp:6415:34: warning: 'retval' may be used uninitialized in this function [-Wmaybe-uninitialized]              
 6415 |             ctx.builder.CreateRet(retval);                                                                                       
      |             ~~~~~~~~~~~~~~~~~~~~~^~~~~~~~                                                                                        
    LINK usr/lib/libjulia.so.1.3                                                                                                         
Warning: git information unavailable; versioning information limited                                                                     
    CC ui/repl.o                                                                                                                         
    LINK usr/bin/julia                                                                                                                   
Warning: git information unavailable; versioning information limited                                                                     
    JULIA usr/lib/julia/corecompiler.ji    


///////////////       it's going to  single thread                                                                                  
essentials.jl                                                                                                                            
ctypes.jl                                                                                                                                
generator.jl                                                                                                                             
reflection.jl                                                                                                                            
options.jl                                                                                                                               
promotion.jl                                                                                                                             
tuple.jl                                                                                                                                 
pair.jl                                                                                                                                  
traits.jl                      
```
