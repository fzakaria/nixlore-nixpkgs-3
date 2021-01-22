From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Fri, 22 Jan 2021 18:24:43 +0000
Message-ID: <85636.c765602408@nixpkgs.nixlore.dev>
In-Reply-To: <85636@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#issuecomment-765602408
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from R/default.nix
```
      --with-blas="-L${blas}/lib -lblas"
```
should be something like
```
      --with-blas="-L${blas}/lib -lblas ${blas.configureFlags}"
```
in mkl/default.nix
```
  passthru = {
    tests = ...;
    configureFlags = "-lmkl_gf_lp64 -lmkl_gnu_thread -lmkl_core "
  };
```
in alternative/blas/default.nix
```
  passthru = {
    inherit isILP64;
    provider = blasProvider;
    implementation = blasImplementation;
    configureFlags = blasProvider.configureFlags or "";
  };
```

If we did go this route, probably would want to do the same for lapack. And I would probably make the flags an array, as string are kind of "messy".
