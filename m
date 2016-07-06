From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: init at 7.200.1b
Date: Wed, 06 Jul 2016 18:41:40 +0000
Message-ID: <16158.c230865913@nixpkgs.nixlore.dev>
In-Reply-To: <16158@nixpkgs.nixlore.dev>
References: <16158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16158#issuecomment-230865913
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I just found out what used to be the problem with my armadillo build.
It was that by default the standard BLAS integer-size is assumed in armadillo. However the `openblas` integers in nixpkgs are 64bit.
There are multiple options to fixing my commit https://github.com/knedlsepp/nixpkgs/commit/1ce45b127f004f96bf526b5b105e8571f0de0957:
- use `openblasCompat` instead of `openblas`
- there is also the armadillo options: `ARMA_BLAS_LONG` and `ARMA_BLAS_LONG_LONG`

```
// #define ARMA_BLAS_LONG
//// Uncomment the above line if your BLAS and LAPACK libraries use "long" instead of "int"

// #define ARMA_BLAS_LONG_LONG
//// Uncomment the above line if your BLAS and LAPACK libraries use "long long" instead of "int"
```

By applying a patch that uncomments one of those lines in `config.hpp.cmake`, the build seems to work. What is odd however is that both of the options seem to be working. So I'm not really sure which is the correct one.
