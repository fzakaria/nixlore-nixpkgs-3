From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-1.1.0
Date: Wed, 17 Jul 2019 02:12:36 +0000
Message-ID: <63073.c512072546@nixpkgs.nixlore.dev>
In-Reply-To: <63073@nixpkgs.nixlore.dev>
References: <63073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63073#issuecomment-512072546
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have built pytorch-1.1 and passed all testing but sidestepped a few features. Things I disabled:
- For expediency, I've disabled FBGEMM (I believe GEMM will simply get substituted with a different library). I tried to work with your WIP @tbenst, but I couldn't get cmake to read source environment variables. I also tried to drop down to just building dependencies, but ran into some issues where cmake couldn't find a googlebench VERSION variable.
- I've had to bump magma to magma-2.4.0 (but not 2.5.0) with cuda-10 -- cuda-9 throws out some undefined reference errors.
- I added mkl support (with an `mklSupport ? false`), but mkl doesn't seem to play nice with CUDA. I've confirmed that mkl + mkldnn works without cuda, but this all needs to be disabled (explicitly with USE_MKLDNN=0) when adding cuda support.

Most unfortunate: I've had to disable multi-gpu (nccl) and distributed libraries (gloo, I think, with `USE_DISTRIBUTED=0` -- this was a paranoia move) -- so pytorch is single-gpu only : ( I view this as a huge loss and could use some help patching this up.

---

The error I could use help with is when building the nccl_external dependency. It's a little hard to figure out the root cause since the cmake logs are asynchrnous (It was a multi-hour build), but I've noticed that there are a large number of undefined reference errors like the following:
```
nvlink error   : Undefined reference to '_Z24ncclReduceTreeLL_sum_f32P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_30)
```
@jyp, @akamaus, @thoughtpolice I've read #46032 a few times -- would you have any pointers here with respect to these build errors? I am using `pkgs.nccl_cudatoolkit_10` (ie, I'm using cuda 10) and I was thinking that, perhaps, nccl deps need to be merged or stubbed in the same way that cudnn and cudatoolkit are -- does that sound about right? I would imagine the tensorflow package does the same sort of thing.

Also, an aside, is there a lighter-weight way to build projects like this? My successful build took just under two hours and I'm pretty sure the multi-gpu and (maybe) distributed build errors happen around 1h30m.

I'll submit a PR soon.
