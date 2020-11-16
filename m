From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Mon, 16 Nov 2020 22:50:50 +0000
Message-ID: <83888.c728377663@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#issuecomment-728377663
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have built R using MKL for both blas and lapack:
```
self: super: {
  blas = super.blas.override { blasProvider = self.mkl; };
  lapack = super.lapack.override { lapackProvider = self.mkl; };
}
```
Now matrix multiplication for large matrices produces almost random results:
```
> res <- rep(0, 30)
> mat <- matrix(data = rep(1,30000), nrow = 10000, ncol = 3)
> vect <- c(1,-1,3)
> for (i in 1:1000) { r <- (mat %*% vect)[1]; res[[r]] <- res[[r]] + 1 }
> res
 [1]   0   0  26   0   0  51   0   0  82   0   0 143   0   0  96   0   0 114   0
[20]   0 146   0   0 342   0   0   0   0   0   0
```
For comparison, Microsoft R Open, also with MKL, produces correct results:
```
> for (i in 1:1000) { r <- (mat %*% vect)[1]; res[[r]] <- res[[r]] + 1 }
> res
 [1]    0    0 1000    0    0    0    0    0    0    0    0    0    0    0    0
[16]    0    0    0    0    0    0    0    0    0    0    0    0    0    0    0
```
