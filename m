From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 05 Oct 2019 02:16:21 +0000
Message-ID: <65041.c538608017@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538608017
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've pushed up the assert statements to resolve @jonringer's concerns, fixed the type of `meta.platforms`, and also added the same `preConfigure` hook to magma to ensure that it doesn't fail for `pytorchWithCuda` (ie -- [I've made sure magma builds correctly with cudatoolkit9.2](https://github.com/NixOS/nixpkgs/pull/65041/commits/6213c2821b0ec03e3f792c0a0a320f31edc4d583#diff-c050e4bcc21558e68cf9774a3123d8aeR27-R30)). @vladmaraev can you confirm one last time this is working for you (as you are currently having the most trouble).

I have tested with the following:
```
$ nix-shell \
  -I nixpkgs=/home/stites/git/nixpkgs \
  -p '(python37.withPackages (ps: [ps.pytorch]))' \
  --run 'python -c "import torch; print(torch.__version__); import platform; print(platform.platform())"'
```
and
```
$ nix-shell \
  -I nixpkgs=/home/stites/git/nixpkgs \
  -p '(python37.withPackages (ps: [ps.pytorchWithCuda]))' \
  --run 'python -c "import torch; print(torch.__version__); import platform; print(platform.platform())"'
```

I am also rebuilding the latest pytorch-world -- all derivations build with the new asserts and I'm just doing one final pass with the new magma script. I've been building with pytorch-3.6+cuda-9.0 and pytorch-3.6+cuda10.0 -- I've added a pytorch-3.7+cuda9.2 build as well which has already passed.
