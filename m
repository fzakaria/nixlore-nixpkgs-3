From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Fri, 22 Jan 2021 23:41:45 +0000
Message-ID: <85636.c765754129@nixpkgs.nixlore.dev>
In-Reply-To: <85636@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#issuecomment-765754129
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I copied R/default.nix and tried applying the changes directly. It didn't work at first but then I decided to just replace the two lines `--with-blas/--with-lapack` with what Intel recommended in https://software.intel.com/content/www/us/en/develop/articles/using-intel-mkl-with-r.html (I've added `mkl` to the arguments of the derivation):
```
--with-blas="-L${mkl}/lib -Wl,--no-as-needed -lmkl_gf_lp64 -Wl,--start-group -lmkl_gnu_thread  -lmkl_core  -Wl,--end-group -fopenmp  -ldl -lpthread -lm"
--with-lapack
```
and the resulting R finally showed correct results for my test (https://github.com/NixOS/nixpkgs/issues/104026). Note that there is no `=...` after `--with-lapack`. Do you think it is worth adding `RwithMKL` or something like that to nixpkgs until this generic framework is fixed?
