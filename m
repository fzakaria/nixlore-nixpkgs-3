From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Wed, 05 Feb 2020 10:51:09 +0000
Message-ID: <75827.c582350469@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-582350469
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk @jonringer it looks like `-fpermissive` warnings are not suppressible -- is there an implicit `-Werr` in nix, or do I need to wait until pytorch-1.4.1?

In my local PyTorch derivation I use something like:

```
  preConfigure = (if cudaSupport then ''
    export TORCH_CUDA_ARCH_LIST="${lib.strings.concatStringsSep ";" final_cudaArchList}"
    export CC=${cudatoolkit.cc}/bin/gcc CXX=${cudatoolkit.cc}/bin/g++
  '' else ''
    export CC=${gcc8Stdenv.cc}/bin/gcc CXX=${gcc8Stdenv.cc}/bin/g++
  '') + lib.optionalString (cudaSupport && cudnn != null) ''
    export CUDNN_INCLUDE_DIR=${cudnn}/include
  '';
```

It's ugly, but does the job for the time being ;).
