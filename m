From: "steinitznavican" <steinitznavican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Tue, 30 Jul 2019 12:14:56 +0000
Message-ID: <64195.c516393104@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-516393104
X-GitHub-Login: steinitznavican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works

```
cmake -DLAPACK_ENABLE=ON \
-DLAPACK_LIBRARIES="/usr/local/opt/openblas/lib/libblas.dylib;/usr/local/opt/openblas/lib/liblapack.dylib" \
-DSUNDIALS_INDEX_TYPE=int32_t \
-DCMAKE_INSTALL_PREFIX=/Users/dominic.steinitz/MySundials/instdir \
-DEXAMPLES_INSTALL_PATH=/Users/dominic.steinitz/MySundials/instdir/examples \
-DEXAMPLES_INSTALL=ON \
-DEXAMPLES_ENABLE_C=ON \
/Users/dominic.steinitz/sundials-3.1.1
```

```
-- The Fortran compiler identification is GNU 9.1.0
-- Searching for a Fortran compiler... /usr/local/bin/gfortran
-- Checking whether Fortran compiler has -isysroot
-- Checking whether Fortran compiler has -isysroot - yes
-- Checking whether Fortran compiler supports OSX deployment target flag
-- Checking whether Fortran compiler supports OSX deployment target flag - yes
-- Trying to compile and link a simple Fortran program... OK
-- Determining Fortran name-mangling scheme... OK
-- Looking for LAPACK libraries... OK
-- Checking if LAPACK works... OK
-- Added NVECTOR_SERIAL module
-- Added SUNMATRIX_DENSE module
-- Added SUNMATRIX_BAND module
-- Added SUNMATRIX_SPARSE module
-- Added SUNLINSOL_BAND module
-- Added SUNLINSOL_DENSE module
-- Added SUNLINSOL_LAPACKBAND module
-- Added SUNLINSOL_LAPACKDENSE module
-- Added SUNLINSOL_SPGMR module
-- Added SUNLINSOL_SPFGMR module
-- Added SUNLINSOL_SPBCGS module
-- Added SUNLINSOL_SPTFQMR module
-- Added SUNLINSOL_PCG module
-- Added ARKODE module
-- Added CVODE module
-- Added CVODES module
-- Added IDA module
-- Added IDAS module
-- Added KINSOL module
-- Configuring done
CMake Warning (dev):
  Policy CMP0042 is not set: MACOSX_RPATH is enabled by default.  Run "cmake
  --help-policy CMP0042" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

  MACOSX_RPATH is not specified for the following targets:

   sundials_arkode_shared
   sundials_cvode_shared
   sundials_cvodes_shared
   sundials_ida_shared
   sundials_idas_shared
   sundials_kinsol_shared
   sundials_nvecserial_shared
   sundials_sunlinsolband_shared
   sundials_sunlinsoldense_shared
   sundials_sunlinsollapackband_shared
   sundials_sunlinsollapackdense_shared
   sundials_sunlinsolpcg_shared
   sundials_sunlinsolspbcgs_shared
   sundials_sunlinsolspfgmr_shared
   sundials_sunlinsolspgmr_shared
   sundials_sunlinsolsptfqmr_shared
   sundials_sunmatrixband_shared
   sundials_sunmatrixdense_shared
   sundials_sunmatrixsparse_shared

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Generating done
-- Build files have been written to: /Users/dominic.steinitz/mySundials-3.1.1
```

```
bash-3.2$ make test
make test
Running tests...
Test project /Users/dominic.steinitz/mySundials-3.1.1
      Start  1: ark_analytic
 1/49 Test  #1: ark_analytic ......................................   Passed    0.11 sec
      Start  2: ark_robertson
 2/49 Test  #2: ark_robertson .....................................   Passed    0.07 sec
      Start  3: cvRoberts_dns
 3/49 Test  #3: cvRoberts_dns .....................................   Passed    0.06 sec
      Start  4: cvsRoberts_dns
 4/49 Test  #4: cvsRoberts_dns ....................................   Passed    0.06 sec
      Start  5: idaRoberts_dns
 5/49 Test  #5: idaRoberts_dns ....................................   Passed    0.06 sec
      Start  6: idasRoberts_dns
 6/49 Test  #6: idasRoberts_dns ...................................   Passed    0.06 sec
      Start  7: kinRoberts_fp
 7/49 Test  #7: kinRoberts_fp .....................................   Passed    0.07 sec
      Start  8: test_nvector_serial_1000_0
 8/49 Test  #8: test_nvector_serial_1000_0 ........................   Passed    0.06 sec
      Start  9: test_nvector_serial_10000_0
 9/49 Test  #9: test_nvector_serial_10000_0 .......................   Passed    0.07 sec
      Start 10: test_sunmatrix_dense_100_100_0
10/49 Test #10: test_sunmatrix_dense_100_100_0 ....................   Passed    0.06 sec
      Start 11: test_sunmatrix_dense_200_1000_0
11/49 Test #11: test_sunmatrix_dense_200_1000_0 ...................   Passed    0.07 sec
      Start 12: test_sunmatrix_dense_2000_100_0
12/49 Test #12: test_sunmatrix_dense_2000_100_0 ...................   Passed    0.07 sec
      Start 13: test_sunmatrix_band_10_2_3_0
13/49 Test #13: test_sunmatrix_band_10_2_3_0 ......................   Passed    0.06 sec
      Start 14: test_sunmatrix_band_300_7_4_0
14/49 Test #14: test_sunmatrix_band_300_7_4_0 .....................   Passed    0.06 sec
      Start 15: test_sunmatrix_band_1000_8_8_0
15/49 Test #15: test_sunmatrix_band_1000_8_8_0 ....................   Passed    0.06 sec
      Start 16: test_sunmatrix_band_5000_3_20_0
16/49 Test #16: test_sunmatrix_band_5000_3_20_0 ...................   Passed    0.08 sec
      Start 17: test_sunmatrix_sparse_400_400_0_0
17/49 Test #17: test_sunmatrix_sparse_400_400_0_0 .................   Passed    0.06 sec
      Start 18: test_sunmatrix_sparse_450_450_1_0
18/49 Test #18: test_sunmatrix_sparse_450_450_1_0 .................   Passed    0.07 sec
      Start 19: test_sunmatrix_sparse_200_1000_0_0
19/49 Test #19: test_sunmatrix_sparse_200_1000_0_0 ................   Passed    0.06 sec
      Start 20: test_sunmatrix_sparse_6000_350_0_0
20/49 Test #20: test_sunmatrix_sparse_6000_350_0_0 ................   Passed    0.10 sec
      Start 21: test_sunmatrix_sparse_500_5000_1_0
21/49 Test #21: test_sunmatrix_sparse_500_5000_1_0 ................   Passed    0.13 sec
      Start 22: test_sunmatrix_sparse_4000_800_1_0
22/49 Test #22: test_sunmatrix_sparse_4000_800_1_0 ................   Passed    0.14 sec
      Start 23: test_sunlinsol_band_10_2_3_0
23/49 Test #23: test_sunlinsol_band_10_2_3_0 ......................   Passed    0.06 sec
      Start 24: test_sunlinsol_band_300_7_4_0
24/49 Test #24: test_sunlinsol_band_300_7_4_0 .....................   Passed    0.06 sec
      Start 25: test_sunlinsol_band_1000_8_8_0
25/49 Test #25: test_sunlinsol_band_1000_8_8_0 ....................   Passed    0.06 sec
      Start 26: test_sunlinsol_band_5000_3_100_0
26/49 Test #26: test_sunlinsol_band_5000_3_100_0 ..................   Passed    0.09 sec
      Start 27: test_sunlinsol_dense_10_0
27/49 Test #27: test_sunlinsol_dense_10_0 .........................   Passed    0.06 sec
      Start 28: test_sunlinsol_dense_100_0
28/49 Test #28: test_sunlinsol_dense_100_0 ........................   Passed    0.06 sec
      Start 29: test_sunlinsol_dense_500_0
29/49 Test #29: test_sunlinsol_dense_500_0 ........................   Passed    0.15 sec
      Start 30: test_sunlinsol_dense_1000_0
30/49 Test #30: test_sunlinsol_dense_1000_0 .......................   Passed    0.69 sec
      Start 31: test_sunlinsol_lapackband_10_2_3_0
31/49 Test #31: test_sunlinsol_lapackband_10_2_3_0 ................   Passed    0.07 sec
      Start 32: test_sunlinsol_lapackband_300_7_4_0
32/49 Test #32: test_sunlinsol_lapackband_300_7_4_0 ...............   Passed    0.06 sec
      Start 33: test_sunlinsol_lapackband_1000_8_8_0
33/49 Test #33: test_sunlinsol_lapackband_1000_8_8_0 ..............   Passed    0.06 sec
      Start 34: test_sunlinsol_lapackband_5000_3_100_0
34/49 Test #34: test_sunlinsol_lapackband_5000_3_100_0 ............   Passed    0.08 sec
      Start 35: test_sunlinsol_lapackdense_10_0
35/49 Test #35: test_sunlinsol_lapackdense_10_0 ...................   Passed    0.06 sec
      Start 36: test_sunlinsol_lapackdense_100_0
36/49 Test #36: test_sunlinsol_lapackdense_100_0 ..................   Passed    0.06 sec
      Start 37: test_sunlinsol_lapackdense_500_0
37/49 Test #37: test_sunlinsol_lapackdense_500_0 ..................   Passed    0.08 sec
      Start 38: test_sunlinsol_lapackdense_1000_0
38/49 Test #38: test_sunlinsol_lapackdense_1000_0 .................   Passed    0.13 sec
      Start 39: test_sunlinsol_spgmr_serial_100_1_1_100_1e-13_0
39/49 Test #39: test_sunlinsol_spgmr_serial_100_1_1_100_1e-13_0 ...   Passed    0.06 sec
      Start 40: test_sunlinsol_spgmr_serial_100_2_1_100_1e-13_0
40/49 Test #40: test_sunlinsol_spgmr_serial_100_2_1_100_1e-13_0 ...   Passed    0.06 sec
      Start 41: test_sunlinsol_spgmr_serial_100_1_2_100_1e-13_0
41/49 Test #41: test_sunlinsol_spgmr_serial_100_1_2_100_1e-13_0 ...   Passed    0.06 sec
      Start 42: test_sunlinsol_spgmr_serial_100_2_2_100_1e-13_0
42/49 Test #42: test_sunlinsol_spgmr_serial_100_2_2_100_1e-13_0 ...   Passed    0.06 sec
      Start 43: test_sunlinsol_spfgmr_serial_100_1_100_1e-13_0
43/49 Test #43: test_sunlinsol_spfgmr_serial_100_1_100_1e-13_0 ....   Passed    0.06 sec
      Start 44: test_sunlinsol_spfgmr_serial_100_2_100_1e-13_0
44/49 Test #44: test_sunlinsol_spfgmr_serial_100_2_100_1e-13_0 ....   Passed    0.06 sec
      Start 45: test_sunlinsol_spbcgs_serial_100_1_100_1e-13_0
45/49 Test #45: test_sunlinsol_spbcgs_serial_100_1_100_1e-13_0 ....   Passed    0.06 sec
      Start 46: test_sunlinsol_spbcgs_serial_100_2_100_1e-13_0
46/49 Test #46: test_sunlinsol_spbcgs_serial_100_2_100_1e-13_0 ....   Passed    0.06 sec
      Start 47: test_sunlinsol_sptfqmr_serial_100_1_100_1e-13_0
47/49 Test #47: test_sunlinsol_sptfqmr_serial_100_1_100_1e-13_0 ...   Passed    0.06 sec
      Start 48: test_sunlinsol_sptfqmr_serial_100_2_100_1e-13_0
48/49 Test #48: test_sunlinsol_sptfqmr_serial_100_2_100_1e-13_0 ...   Passed    0.06 sec
      Start 49: test_sunlinsol_pcg_serial_100_200_1e-13_0
49/49 Test #49: test_sunlinsol_pcg_serial_100_200_1e-13_0 .........   Passed    0.06 sec

100% tests passed, 0 tests failed out of 49

Total Test time (real) =   4.20 sec
```
