From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Tue, 02 Apr 2019 20:52:05 +0000
Message-ID: <57947.c479196488@nixpkgs.nixlore.dev>
In-Reply-To: <57947@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#issuecomment-479196488
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact the Darwin and Linux derivations do not contain the same libraries:

- Linux:
```
% tree result
result
|-- include
|   |-- fftw
|   |   |-- fftw.h
|   |   |-- fftw3-mpi.h
|   |   |-- fftw3-mpi_mkl.h
|   |   |-- fftw3.h
|   |   |-- fftw3_mkl.h
|   |   |-- fftw3_mkl_f77.h
|   |   |-- fftw_mpi.h
|   |   |-- fftw_threads.h
|   |   |-- rfftw.h
|   |   |-- rfftw_mpi.h
|   |   `-- rfftw_threads.h
|   |-- i_malloc.h
|   |-- mkl.h
|   |-- mkl_blacs.h
|   |-- mkl_blas.h
|   |-- mkl_cblas.h
|   |-- mkl_cdft.h
|   |-- mkl_cdft_types.h
|   |-- mkl_cluster_sparse_solver.h
|   |-- mkl_compact.h
|   |-- mkl_df.h
|   |-- mkl_df_defines.h
|   |-- mkl_df_functions.h
|   |-- mkl_df_types.h
|   |-- mkl_dfti.h
|   |-- mkl_direct_blas.h
|   |-- mkl_direct_blas_kernels.h
|   |-- mkl_direct_call.h
|   |-- mkl_direct_lapack.h
|   |-- mkl_direct_types.h
|   |-- mkl_dnn.h
|   |-- mkl_dnn_types.h
|   |-- mkl_dss.h
|   |-- mkl_lapack.h
|   |-- mkl_lapacke.h
|   |-- mkl_pardiso.h
|   |-- mkl_pblas.h
|   |-- mkl_poisson.h
|   |-- mkl_rci.h
|   |-- mkl_scalapack.h
|   |-- mkl_service.h
|   |-- mkl_solvers_ee.h
|   |-- mkl_sparse_handle.h
|   |-- mkl_sparse_qr.h
|   |-- mkl_spblas.h
|   |-- mkl_trans.h
|   |-- mkl_trig_transforms.h
|   |-- mkl_types.h
|   |-- mkl_version.h
|   |-- mkl_vml.h
|   |-- mkl_vml_defines.h
|   |-- mkl_vml_functions.h
|   |-- mkl_vml_types.h
|   |-- mkl_vsl.h
|   |-- mkl_vsl_defines.h
|   |-- mkl_vsl_functions.h
|   `-- mkl_vsl_types.h
`-- lib
    |-- libiomp5.a
    |-- libiomp5.dbg
    |-- libiomp5.so
    |-- libiomp5_db.so
    |-- libiompstubs5.a
    |-- libiompstubs5.so
    |-- libmkl_avx.so
    |-- libmkl_avx2.so
    |-- libmkl_avx512.so
    |-- libmkl_avx512_mic.so
    |-- libmkl_core.so
    |-- libmkl_def.so
    |-- libmkl_intel_ilp64.so
    |-- libmkl_intel_lp64.so
    |-- libmkl_intel_thread.so
    |-- libmkl_mc.so
    |-- libmkl_mc3.so
    |-- libmkl_rt.so
    |-- libmkl_sequential.so
    |-- libmkl_vml_avx.so
    |-- libmkl_vml_avx2.so
    |-- libmkl_vml_avx512.so
    |-- libmkl_vml_avx512_mic.so
    |-- libmkl_vml_cmpt.so
    |-- libmkl_vml_def.so
    |-- libmkl_vml_mc.so
    |-- libmkl_vml_mc2.so
    |-- libmkl_vml_mc3.so
    |-- license.txt
    `-- locale
        |-- en_US
        |   `-- mkl_msg.cat
        `-- ja_JP
            |-- libiomp5.cat
            `-- mkl_msg.cat

6 directories, 89 files
```
 
- Darwin:
```
result
├── include
│   ├── blas.f90
│   ├── fftw
│   │   ├── fftw.h
│   │   ├── fftw3-mpi.f03
│   │   ├── fftw3-mpi.h
│   │   ├── fftw3-mpi_mkl.h
│   │   ├── fftw3.f
│   │   ├── fftw3.f03
│   │   ├── fftw3.h
│   │   ├── fftw3_mkl.f
│   │   ├── fftw3_mkl.h
│   │   ├── fftw3_mkl_f77.h
│   │   ├── fftw_f77.i
│   │   ├── fftw_mpi.h
│   │   ├── fftw_threads.h
│   │   ├── rfftw.h
│   │   ├── rfftw_mpi.h
│   │   └── rfftw_threads.h
│   ├── i_malloc.h
│   ├── intel64
│   │   ├── ilp64
│   │   │   ├── blas95.mod
│   │   │   ├── f95_precision.mod
│   │   │   ├── lapack95.mod
│   │   │   └── mkl_service.mod
│   │   └── lp64
│   │       ├── blas95.mod
│   │       ├── f95_precision.mod
│   │       ├── lapack95.mod
│   │       └── mkl_service.mod
│   ├── lapack.f90
│   ├── mkl.fi
│   ├── mkl.h
│   ├── mkl_blacs.h
│   ├── mkl_blas.f90
│   ├── mkl_blas.fi
│   ├── mkl_blas.h
│   ├── mkl_cblas.h
│   ├── mkl_cdft.f90
│   ├── mkl_cdft.h
│   ├── mkl_cdft_types.h
│   ├── mkl_cluster_sparse_solver.f90
│   ├── mkl_cluster_sparse_solver.fi
│   ├── mkl_cluster_sparse_solver.h
│   ├── mkl_compact.h
│   ├── mkl_df.f90
│   ├── mkl_df.h
│   ├── mkl_df_defines.h
│   ├── mkl_df_functions.h
│   ├── mkl_df_types.h
│   ├── mkl_dfti.f90
│   ├── mkl_dfti.h
│   ├── mkl_direct_blas.h
│   ├── mkl_direct_blas_kernels.h
│   ├── mkl_direct_call.fi
│   ├── mkl_direct_call.h
│   ├── mkl_direct_lapack.h
│   ├── mkl_direct_types.h
│   ├── mkl_dnn.h
│   ├── mkl_dnn_types.h
│   ├── mkl_dss.f90
│   ├── mkl_dss.fi
│   ├── mkl_dss.h
│   ├── mkl_lapack.fi
│   ├── mkl_lapack.h
│   ├── mkl_lapacke.h
│   ├── mkl_pardiso.f90
│   ├── mkl_pardiso.fi
│   ├── mkl_pardiso.h
│   ├── mkl_pblas.h
│   ├── mkl_poisson.f90
│   ├── mkl_poisson.h
│   ├── mkl_rci.f90
│   ├── mkl_rci.fi
│   ├── mkl_rci.h
│   ├── mkl_scalapack.h
│   ├── mkl_service.f90
│   ├── mkl_service.fi
│   ├── mkl_service.h
│   ├── mkl_solvers_ee.f90
│   ├── mkl_solvers_ee.fi
│   ├── mkl_solvers_ee.h
│   ├── mkl_sparse_handle.f90
│   ├── mkl_sparse_handle.fi
│   ├── mkl_sparse_handle.h
│   ├── mkl_sparse_qr.f90
│   ├── mkl_sparse_qr.h
│   ├── mkl_spblas.f90
│   ├── mkl_spblas.fi
│   ├── mkl_spblas.h
│   ├── mkl_trans.fi
│   ├── mkl_trans.h
│   ├── mkl_trig_transforms.f90
│   ├── mkl_trig_transforms.h
│   ├── mkl_types.h
│   ├── mkl_version.h
│   ├── mkl_vml.f90
│   ├── mkl_vml.fi
│   ├── mkl_vml.h
│   ├── mkl_vml_defines.h
│   ├── mkl_vml_functions.h
│   ├── mkl_vml_types.h
│   ├── mkl_vsl.f90
│   ├── mkl_vsl.fi
│   ├── mkl_vsl.h
│   ├── mkl_vsl_defines.h
│   ├── mkl_vsl_functions.h
│   ├── mkl_vsl_subroutine.fi
│   └── mkl_vsl_types.h
└── lib
    ├── libiomp5.a
    ├── libiomp5.dylib
    ├── libiomp5_db.dylib
    ├── libiompstubs5.a
    ├── libiompstubs5.dylib
    ├── libmkl_avx.dylib
    ├── libmkl_avx2.dylib
    ├── libmkl_avx512.dylib
    ├── libmkl_blacs_mpich_ilp64.a
    ├── libmkl_blacs_mpich_ilp64.dylib
    ├── libmkl_blacs_mpich_lp64.a
    ├── libmkl_blacs_mpich_lp64.dylib
    ├── libmkl_blas95_ilp64.a
    ├── libmkl_blas95_lp64.a
    ├── libmkl_cdft_core.a
    ├── libmkl_cdft_core.dylib
    ├── libmkl_core.a
    ├── libmkl_core.dylib
    ├── libmkl_intel_ilp64.a
    ├── libmkl_intel_ilp64.dylib
    ├── libmkl_intel_lp64.a
    ├── libmkl_intel_lp64.dylib
    ├── libmkl_intel_thread.a
    ├── libmkl_intel_thread.dylib
    ├── libmkl_lapack95_ilp64.a
    ├── libmkl_lapack95_lp64.a
    ├── libmkl_mc.dylib
    ├── libmkl_mc3.dylib
    ├── libmkl_pgi_thread.a
    ├── libmkl_rt.dylib
    ├── libmkl_scalapack_ilp64.a
    ├── libmkl_scalapack_ilp64.dylib
    ├── libmkl_scalapack_lp64.a
    ├── libmkl_scalapack_lp64.dylib
    ├── libmkl_sequential.a
    ├── libmkl_sequential.dylib
    ├── libmkl_tbb_thread.a
    ├── libmkl_tbb_thread.dylib
    ├── libmkl_vml_avx.dylib
    ├── libmkl_vml_avx2.dylib
    ├── libmkl_vml_avx512.dylib
    ├── libmkl_vml_mc.dylib
    ├── libmkl_vml_mc2.dylib
    ├── libmkl_vml_mc3.dylib
    ├── license.txt
    └── locale
        └── en_US
            └── mkl_msg.cat

8 directories, 151 files
```

Note that the `libmkl_blacs_mpich`, `libmkl_blas95`, `libmkl_cdft_core`, `libmkl_scalapack`, `libmkl_lapack95`, `libmkl_scalapack` and `libmkl_tbb_thread` are in the Darwin derivation only.
