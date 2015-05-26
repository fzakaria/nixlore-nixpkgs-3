From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make numpy and scipy depend on openblas
Date: Tue, 26 May 2015 18:24:46 +0000
Message-ID: <7996.c105624851@nixpkgs.nixlore.dev>
In-Reply-To: <7996@nixpkgs.nixlore.dev>
References: <7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7996#issuecomment-105624851
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, here's the output I'm getting with openblas:

```
>>> import numpy
>>> numpy.test('full', verbose=10)
Running unit tests for numpy
NumPy version 1.9.2
NumPy is installed in /nix/store/mp2y8m2sdr4fvrl850wsq1kxlf87bk53-python2.7-numpy-1.9.2/lib/python2.7/site-packages/numpy
Python version 2.7.10 (default, Jan 01 1970, 00:00:01) [GCC 4.2.1 Compatible Clang 3.6.0 (tags/RELEASE_360/final)]
nose version 1.3.4
nose.config: INFO: Ignoring files matching ['^\\.', '^_', '^setup\\.py$']
nose.config: INFO: Excluding tests matching ['f2py_ext', 'f2py_f90_ext', 'gen_ext', 'pyrex_ext', 'swig_ext']
test_complex (test_abc.ABC) ... ok
test_floats (test_abc.ABC) ... ok
test_int (test_abc.ABC) ... ok
test_uint (test_abc.ABC) ... ok
test_api.test_array_array ... ok
test_api.test_fastCopyAndTranspose ... ok
test_api.test_array_astype ... ok
test_api.test_copyto_fromscalar ... ok
test_api.test_copyto ... ok
test_api.test_copyto_permut ... ok
test_api.test_copy_order ... ok
test_api.test_contiguous_flags ... ok
test_api.test_broadcast_arrays ... ok
Basic test of array2string. ... ok
Test custom format function for each element in array. ... ok
This should only apply to 0-D arrays. See #1218. ... ok
test_arrayprint.TestArrayRepr.test_nan_inf ... ok
test_str (test_arrayprint.TestComplexArray) ... ok
test_arrayprint.TestPrintOptions.test_basic ... ok
test_arrayprint.TestPrintOptions.test_formatter ... ok
test_arrayprint.TestPrintOptions.test_formatter_reset ... ok
test_arrayprint.test_unicode_object_array ... ok
Ticket 844. ... ok
test_blasdot.test_blasdot_used ... ok
test_blasdot.test_dot_2args ... [1]    22018 segmentation fault
```
