From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.2.15 -> 0.2.17
Date: Mon, 28 Mar 2016 16:33:30 +0000
Message-ID: <14267.c202474164@nixpkgs.nixlore.dev>
In-Reply-To: <14267@nixpkgs.nixlore.dev>
References: <14267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14267#issuecomment-202474164
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure when building, due to cudatoolkit and gcc:
```
gcc    -O3 -fexceptions -fPIC -DNPARTITION -DLONGBLAS=int64_t -DNPARTITION -DDLONG -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I../../CCOLAMD/Include -I../../CAMD/Include -I../Include -I../../SuiteSparse_config ../Modify/cholmod_rowdel.c -o cholmod_l_rowdel.o
NVCC src/caffe/util/im2col.cu
In file included from /nix/store/5cvqgnhnj2mpw9jq2cyk5vj1jrcwmly8-cudatoolkit-7.0.28/include/cuda_runtime.h:62:0,
                 from <command-line>:0:
/nix/store/5cvqgnhnj2mpw9jq2cyk5vj1jrcwmly8-cudatoolkit-7.0.28/include/host_config.h:105:2: error: #error -- unsupported GNU version! gcc 4.10 and up are not supported!
 #error -- unsupported GNU version! gcc 4.10 and up are not supported!
```
