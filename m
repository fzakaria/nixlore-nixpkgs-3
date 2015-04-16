From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy with openblas doesn't seem to actually use openblas
Date: Thu, 16 Apr 2015 13:58:11 +0000
Message-ID: <6772.c93740858@nixpkgs.nixlore.dev>
In-Reply-To: <6772@nixpkgs.nixlore.dev>
References: <6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6772#issuecomment-93740858
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without patch:

```
>>> np.__config__.show()
atlas_blas_threads_info:
  NOT AVAILABLE
lapack_mkl_info:
  NOT AVAILABLE
blas_info:
  NOT AVAILABLE
blas_opt_info:
  NOT AVAILABLE
openblas_info:
  NOT AVAILABLE
lapack_opt_info:
  NOT AVAILABLE
mkl_info:
  NOT AVAILABLE
atlas_info:
  NOT AVAILABLE
atlas_blas_info:
  NOT AVAILABLE
atlas_threads_info:
  NOT AVAILABLE
lapack_src_info:
  NOT AVAILABLE
blas_mkl_info:
  NOT AVAILABLE
lapack_info:
  NOT AVAILABLE
blas_src_info:
  NOT AVAILABLE
```

With patch:

```
>>> np.__config__.show()
blas_mkl_info:
  NOT AVAILABLE
lapack_opt_info:
    library_dirs = ['/nix/store/q4p2s86969nxh3icpc4k178xfydhh3zx-openblas-0.2.13/lib']
    libraries = ['openblas', 'openblas']
    language = f77
openblas_info:
    library_dirs = ['/nix/store/q4p2s86969nxh3icpc4k178xfydhh3zx-openblas-0.2.13/lib']
    libraries = ['openblas', 'openblas']
    language = f77
blas_opt_info:
    library_dirs = ['/nix/store/q4p2s86969nxh3icpc4k178xfydhh3zx-openblas-0.2.13/lib']
    libraries = ['openblas', 'openblas']
    language = f77
```
