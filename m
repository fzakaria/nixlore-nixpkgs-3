From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: replace liblapack by openblas
Date: Wed, 18 Dec 2019 09:25:25 +0000
Message-ID: <75823.c566948851@nixpkgs.nixlore.dev>
In-Reply-To: <75823@nixpkgs.nixlore.dev>
References: <75823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75823#issuecomment-566948851
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@idontgetoutmuch You can find a comparison between the reference LAPACK (`liblapack` in `nixpkgs`), OpenBLAS and Intel MKL here:
https://markus-beuckelmann.de/blog/boosting-numpy-blas.html

For SUNDIALS/CVODE specifically, I did a benchmark with this [code](https://github.com/smaret/astrochem). For a system of 500 ODEs, it runs four times faster when SUNDIALS is linked against OpenBLAS rather than the reference LAPACK.
