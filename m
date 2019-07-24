From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 24 Jul 2019 20:03:34 +0000
Message-ID: <65041.rc306996731@nixpkgs.nixlore.dev>
In-Reply-To: <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r306996731
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -72,6 +67,12 @@ in buildPythonPackage rec {
>    PYTORCH_BUILD_VERSION = version;
>    PYTORCH_BUILD_NUMBER = 0;
>  
> +  USE_FBGEMM = 0; # this can't build because of CMAKE downloads
> +  USE_MKLDNN = 0; # mkl with cuda is broken

MKL with cuda is _not_ broken, actually -- just MKLDNN. The problem seems to be a warning which is treated as an error:
```
/build/source/third_party/ideep/mkl-dnn/src/cpu/jit_uni_reorder_utils.cpp: In function ‘void mkldnn::impl::cpu::tr::prb_normalize(mkldnn::impl::cpu::tr::prb_t&)’:
/build/source/third_party/ideep/mkl-dnn/src/cpu/jit_uni_reorder_utils.cpp:273:29: error: array subscript is above array bounds [-Werror=array-bounds]
                 || p.nodes[j].os < p.nodes[min_pos].os
                    ~~~~~~~~~^
/build/source/third_party/ideep/mkl-dnn/src/cpu/jit_uni_reorder_utils.cpp:276:37: error: array subscript is above array bounds [-Werror=array-bounds]
                         && p.nodes[j].n < p.nodes[min_pos].n);
                            ~~~~~~~~~^
cc1plus: all warnings being treated as errors
make[2]: *** [third_party/ideep/mkl-dnn/src/CMakeFiles/mkldnn.dir/build.make:1272: third_party/ideep/mkl-dnn/src/CMakeFiles/mkldnn.dir/cpu/jit_uni_reorder_utils.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```
