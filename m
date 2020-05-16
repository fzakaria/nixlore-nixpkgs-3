From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Sat, 16 May 2020 17:25:30 +0000
Message-ID: <75827.c629679830@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-629679830
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what is the best way to get `pytorchWithCuda` working on NixOS?
> currently, the build fails with
> 
> ```
>     from torch._C import *
> ImportError: /nix/store/a29i85licwqsbvysansiyd67zwlkianb-python3.7-pytorch-1.4.1/lib/python3.7/site-packages/torch/lib/libtorch_python.so: undefined symbol: _ZN5torch4cuda4nccl6detail16throw_nccl_errorE12ncclResult_t
> ```
> 
> for now I will try to follow [#75827 (comment)](https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-582350469)

I tried a few things but couldn't make it work with the current version. 
However, it builds with CUDA when I change the version to 1.5.0 and remove the `patches` list. I tested it with the examples in transformers' quickstart guide and it worked fine with my GPU. My build uses `cudnn_cudatoolkit_10_2`.
I think it was bug in pytorch 1.4.1 and they fixed in 1.5.0.
