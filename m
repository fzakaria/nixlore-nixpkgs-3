From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't build magma
Date: Sun, 12 May 2019 04:43:04 +0000
Message-ID: <61338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61338
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On recent Turing GPUs, need Cuda 10, which means magma must be updated. 


### Steps to reproduce
Change magma version to 2.5.0. use sha `0czspk93cv1fy37zyrrc9k306q4yzfxkhy1y4lj937dx8rz5rm2g`. try to build
https://gist.github.com/tbenst/9fe0a37dfefaee5ac2afd2d1ccfc3d18


## Technical details

The pertinent lines of the build are: 
```
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: lib/libmagma_sparse.a(magma_sparse_generated_magma_ssampleselect.cu.o): in function `magma_ssampleselect':
tmpxft_0000238a_00000000-5_magma_ssampleselect.compute_60.cudafe1.cpp:(.text+0x134): undefined reference to `magma_sampleselect::sampleselect_alloc_size(int)'
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: tmpxft_0000238a_00000000-5_magma_ssampleselect.compute_60.cudafe1.cpp:(.text+0x149): undefined reference to `magma_sampleselect::realloc_if_necessary(void**, int*, int)'
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: tmpxft_0000238a_00000000-5_magma_ssampleselect.compute_60.cudafe1.cpp:(.text+0x28e): undefined reference to `magma_sampleselect::sampleselect(float*, float*, float*, int*, int, int, float*)'
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: lib/libmagma_sparse.a(magma_sparse_generated_magma_ssampleselect.cu.o): in function `magma_ssampleselect_approx':
tmpxft_0000238a_00000000-5_magma_ssampleselect.compute_60.cudafe1.cpp:(.text+0x326): undefined reference to `magma_sampleselect::realloc_if_necessary(void**, int*, int)'
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: tmpxft_0000238a_00000000-5_magma_ssampleselect.compute_60.cudafe1.cpp:(.text+0x567): undefined reference to `magma_sampleselect::sampleselect_findbucket(int*, int, unsigned int*, int*)'
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: tmpxft_0000238a_00000000-5_magma_ssampleselect.compute_60.cudafe1.cpp:(.text+0x588): undefined reference to `magma_sampleselect::reduce_counts(int const*, int*, int)'
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: tmpxft_0000238a_00000000-5_magma_ssampleselect.compute_60.cudafe1.cpp:(.text+0x5be): undefined reference to `magma_sampleselect::count_buckets(float const*, float const*, int*, int, int)'
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: tmpxft_0000238a_00000000-5_magma_ssampleselect.compute_60.cudafe1.cpp:(.text+0x5d9): undefined reference to `magma_sampleselect::build_searchtree(float const*, float*, int)'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/testing_ssolver.dir/build.make:96: sparse/testing/testing_ssolver] Error 1
make[1]: *** [CMakeFiles/Makefile2:356: CMakeFiles/testing_ssolver.dir/all] Error 2
```
I tried this suggestion to no avail: https://stackoverflow.com/questions/55876346/why-isnt-magma-2-5-compilable

@ianwookim any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61338
