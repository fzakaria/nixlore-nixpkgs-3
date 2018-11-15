From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Thu, 15 Nov 2018 02:49:57 +0000
Message-ID: <48926.c438897615@nixpkgs.nixlore.dev>
In-Reply-To: <48926@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#issuecomment-438897615
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use these changes to compile Julia with MKL, but I unfortunately I still see 

```
/build/source/usr/bin/julia: symbol lookup error: /nix/store/82brdma6j2yjfx8vi1mkm8v8fyx6h1rv-mkl-2019.0.117/lib/libmkl_intel_thread.so: undefined symbol: omp_get_num_procs
```

@bhipple any thoughts?

https://github.com/tbenst/nixpkgs/blob/master/pkgs/development/compilers/julia-mkl/shared.nix

Edit: I believe this happens during the test phase. It seems like Julia itself compiles ok, but when testing the various .jl files, Julia spits this out when it tries to compile .jl code using MKL
