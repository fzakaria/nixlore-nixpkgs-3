From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Wed, 17 Jun 2020 06:00:33 +0000
Message-ID: <85636.c645169598@nixpkgs.nixlore.dev>
In-Reply-To: <85636@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#issuecomment-645169598
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer am I missing something or is there no way to have an application rely on MKL, while rest of system is on whatever a user wants? Previously, I could write an application that does:
```nix
let
  pythonOverrides = python-self: python-super: {
    # openblas does not work https://github.com/AlexEMG/DeepLabCut/issues/637#issuecomment-606893058
    numpy = python-super.numpy.override { blas = mkl; };
  };

  python = python3.override {
    packageOverrides = pythonOverrides;
  };
  py = python.pkgs;
in
py.toPythonApplication [...]
```

There are scientific applications that [only work with MKL](https://github.com/AlexEMG/DeepLabCut/issues/637#issuecomment-606893058), or [only get correct results with OpenBLAS](https://github.com/scikit-learn/scikit-learn/issues/16097) for example. How should I specify this as a package maintainer?
