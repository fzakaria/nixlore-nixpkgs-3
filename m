From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: 3.8.0 -> 3.9.0
Date: Sun, 24 Nov 2019 23:00:15 +0000
Message-ID: <73958.r321993521@nixpkgs.nixlore.dev>
In-Reply-To: <73958@nixpkgs.nixlore.dev>
References: <73958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73958#pullrequestreview-321993521
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Went though https://github.com/Reference-LAPACK/lapack/compare/v3.8.0...v3.9.0 and nothing stuck out as a potential breaking change. It seems like they did some improvements for discovery using cmake, but I don't think that there is much existing software that uses on that.

Ran nix-review on x86-64_darwin (without sandboxing):
```
1 package are marked as broken and were skipped:
openmodelica

9 package failed to build:
framac giac-with-xcas python27Packages.fipy python27Packages.scikits-odes python37Packages.optuna python37Packages.pytorchWithCuda python38Packages.pytorchWithCuda why3 xfitter

30 package were build:
compcert coqPackages.contribs.containers coqPackages.contribs.zorns-lemma coq_8_10 coq_8_5 coq_8_6 coq_8_7 coq_8_8 coq_8_9 csdp giac haskellPackages.lapack-carray haskellPackages.lapack-comfort-array haskellPackages.lapack-ffi liblapack magma mxnet petsc python27Packages.mxnet python27Packages.pysparse python37Packages.mxnet python37Packages.scikits-odes python38Packages.mxnet python38Packages.scikits-odes sage sageWithDoc satallax scs sundials sundials_3
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
