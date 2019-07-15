From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: suitesparse: CUDA support broken
Date: Mon, 15 Jul 2019 13:26:04 +0000
Message-ID: <64799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64799
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Building suitesparse with CUDA support enabled fails with missing `nvcc`

### Steps to reproduce
```
$ nix-build -E 'with import <nixpkgs> { config.allowUnfree=true; }; suitesparse.override {enableCuda=true;}'
...
gcc -DBLAS64   -O3 -fexceptions -fPIC -fopenmp -I/include -DGPU_BLAS -DCHOLMOD_OMP_NUM_THREADS=48 -DNPARTITION -DNPARTITION -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/tmp/nix-build-suitesparse-5.4.0.drv-0/SuiteSparse/CCOLAMD/Include -I/tmp/nix-build-suitesparse-5.4.0.drv-0/SuiteSparse/CAMD/Include -I../Include -I../../SuiteSparse_config  ../Supernodal/cholmod_super_symbolic.c
gcc -DBLAS64   -O3 -fexceptions -fPIC -fopenmp -I/include -DGPU_BLAS -DCHOLMOD_OMP_NUM_THREADS=48 -DNPARTITION -DNPARTITION -c -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/tmp/nix-build-suitesparse-5.4.0.drv-0/SuiteSparse/CCOLAMD/Include -I/tmp/nix-build-suitesparse-5.4.0.drv-0/SuiteSparse/CAMD/Include -I../Include -I../../SuiteSparse_config  ../GPU/cholmod_gpu.c
/bin/nvcc -I../../AMD/Include -I../../AMD/Source -I../../COLAMD/Include -I/tmp/nix-build-suitesparse-5.4.0.drv-0/SuiteSparse/CCOLAMD/Include -I/tmp/nix-build-suitesparse-5.4.0.drv-0/SuiteSparse/CAMD/Include -I../Include -I../../SuiteSparse_config   -O3 -gencode=arch=compute_20,code=sm_20 -gencode=arch=compute_30,code=sm_30 -gencode=arch=compute_35,code=sm_35 -gencode=arch=compute_60,code=sm_60 -c ../GPU/cholmod_gpu_kernels.cu
make[3]: /bin/nvcc: Command not found
make[3]: *** [Makefile:527: cholmod_gpu_kernels.o] Error 127
make[3]: Leaving directory '/tmp/nix-build-suitesparse-5.4.0.drv-0/SuiteSparse/CHOLMOD/Lib'
make[2]: *** [Makefile:31: library] Error 2
make[2]: Leaving directory '/tmp/nix-build-suitesparse-5.4.0.drv-0/SuiteSparse/CHOLMOD/Lib'
make[1]: *** [Makefile:19: library] Error 2
make[1]: Leaving directory '/tmp/nix-build-suitesparse-5.4.0.drv-0/SuiteSparse/CHOLMOD'
make: *** [Makefile:126: library] Error 2
builder for '/nix/store/4a4652sgysdnbnbinzli8xbl564vqk54-suitesparse-5.4.0.drv' failed with exit code 2
error: build of '/nix/store/4a4652sgysdnbnbinzli8xbl564vqk54-suitesparse-5.4.0.drv' failed
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-957.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixpkgs-19.09pre184398.d98a165de78"`
 - channels(nix): `"stable-19.03.173068.9ec7625cee5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64799
