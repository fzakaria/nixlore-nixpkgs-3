From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Thu, 25 Jul 2019 16:53:26 +0000
Message-ID: <65041.c515122092@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-515122092
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just rebased this on top of master, which means I need to cherry-pick and remove the #61347 commit (65494f2) before this is finalized. I don't think this should be a problem since I believe everything needs to be squashed anyways.

I've updated the PR with the following:
- NCCL support is back
- DISTRIBUTED is turned back on
- OpenMPI support is now available (I needed to get the latest master so that I could update it's `default.nix` with CUDA support). I am tempted to change `openMPISupport` to `distributedSupport` since they seem synonymous.
- SHA has been corrected
- mkl support is synced with numpy and correctly builds MKL_DNN
- ninja and setuptools have been added to the build (pytorch makes them optional, but I think this speeds up the build a bit).

Things that still need to be worked on (a check means that I have these working locally and/or in libtorch-nix).
- [ ] FBGEMM support
- [x] syncing mkl support with Magma (mentioned in https://github.com/NixOS/nixpkgs/pull/61347#issuecomment-515099304).
- [x] multiprocessing tests fail with OpenMPI+CUDA due to a failed runtime lookup of libmpi

For updates on this work please check out https://github.com/stites/libtorch-nix. @tscholak is also experimentally building the C++ `libtorch` on darwin and might also be able to verify pytorch compatibility on OSX (possibly disabling cuda support).
