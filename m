From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Thu, 20 Jul 2017 20:19:58 +0000
Message-ID: <27505.c316818422@nixpkgs.nixlore.dev>
In-Reply-To: <27505@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#issuecomment-316818422
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems armadillo doesn't know about openBLAS's lapack functionality yet. I've filed an issue:
https://github.com/conradsnicta/armadillo-code/issues/30
In the meantime we could fix the armadillo build via:
```
  cmakeFlags = let
    libSuff = if stdenv.isDarwin then "dylib" else "so"; 
  in [ 
    "-DLAPACK_LIBRARY=${openblasCompat}/lib/libopenblas.${libSuff}"
    "-DDETECT_HDF5=ON" 
  ];
```
I've created a PR for this: https://github.com/NixOS/nixpkgs/pull/27528
