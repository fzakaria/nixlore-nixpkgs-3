From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.scipy fails to build
Date: Sun, 19 Apr 2020 15:11:34 +0000
Message-ID: <76499.c616158134@nixpkgs.nixlore.dev>
In-Reply-To: <76499@nixpkgs.nixlore.dev>
References: <76499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76499#issuecomment-616158134
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python2Packages.scipy` doesn't build on latest master:
```
customize UnixCCompiler
  libraries mkl_rt not found in ['/nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib']
  NOT AVAILABLE

openblas_lapack_info:
customize UnixCCompiler
customize UnixCCompiler
  libraries openblas not found in ['/nix/store/3gia15f4i46fvxxr6n4n3jlp8di2rxyw-blas-3/lib', '/nix/store/qrfg733cck2znlfp7bagrlqsrjxja9bm-lapack-3/lib']
  NOT AVAILABLE

openblas_clapack_info:
customize UnixCCompiler
customize UnixCCompiler
  libraries openblas,lapack not found in ['/nix/store/3gia15f4i46fvxxr6n4n3jlp8di2rxyw-blas-3/lib', '/nix/store/qrfg733cck2znlfp7bagrlqsrjxja9bm-lapack-3/lib']
  NOT AVAILABLE

atlas_3_10_threads_info:
Setting PTATLAS=ATLAS
customize UnixCCompiler
  libraries lapack_atlas not found in /nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib
customize UnixCCompiler
  libraries tatlas,tatlas not found in /nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib
<class 'numpy.distutils.system_info.atlas_3_10_threads_info'>
  NOT AVAILABLE

atlas_3_10_info:
customize UnixCCompiler
  libraries lapack_atlas not found in /nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib
customize UnixCCompiler
  libraries satlas,satlas not found in /nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib
<class 'numpy.distutils.system_info.atlas_3_10_info'>
  NOT AVAILABLE

atlas_threads_info:
Setting PTATLAS=ATLAS
customize UnixCCompiler
  libraries lapack_atlas not found in /nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib
customize UnixCCompiler
  libraries ptf77blas,ptcblas,atlas not found in /nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib
<class 'numpy.distutils.system_info.atlas_threads_info'>
  NOT AVAILABLE

atlas_info:
customize UnixCCompiler
  libraries lapack_atlas not found in /nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib
customize UnixCCompiler
  libraries f77blas,cblas,atlas not found in /nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib
<class 'numpy.distutils.system_info.atlas_info'>
  NOT AVAILABLE

accelerate_info:
  NOT AVAILABLE

/nix/store/1z0m3xcdyvl7q2rfmmh8imfllqpsw2yj-python2.7-numpy-1.16.5/lib/python2.7/site-packages/numpy/distutils/system_info.py:639: UserWarning:
    Atlas (http://math-atlas.sourceforge.net/) libraries not found.
    Directories to search for the libraries can be specified in the
    numpy/distutils/site.cfg file (section [atlas]) or by setting
    the ATLAS environment variable.
  self.calc_info()
lapack_info:
customize UnixCCompiler
  libraries lapack not found in ['/nix/store/8f6kdvqkdb2g7pr8x68lm9hjbw29gf7k-python-2.7.17/lib']
  NOT AVAILABLE

/nix/store/1z0m3xcdyvl7q2rfmmh8imfllqpsw2yj-python2.7-numpy-1.16.5/lib/python2.7/site-packages/numpy/distutils/system_info.py:639: UserWarning:
    Lapack (http://www.netlib.org/lapack/) libraries not found.
    Directories to search for the libraries can be specified in the
    numpy/distutils/site.cfg file (section [lapack]) or by setting
    the LAPACK environment variable.
  self.calc_info()
lapack_src_info:
  NOT AVAILABLE

/nix/store/1z0m3xcdyvl7q2rfmmh8imfllqpsw2yj-python2.7-numpy-1.16.5/lib/python2.7/site-packages/numpy/distutils/system_info.py:639: UserWarning:
    Lapack (http://www.netlib.org/lapack/) sources not found.
    Directories to search for the sources can be specified in the
    numpy/distutils/site.cfg file (section [lapack_src]) or by setting
    the LAPACK_SRC environment variable.
  self.calc_info()
  NOT AVAILABLE

Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 492, in <module>
    setup_package()
  File "setup.py", line 488, in setup_package
    setup(**metadata)
  File "/nix/store/1z0m3xcdyvl7q2rfmmh8imfllqpsw2yj-python2.7-numpy-1.16.5/lib/python2.7/site-packages/numpy/distutils/core.py", line 137, in setup
    config = configuration()
  File "setup.py", line 395, in configuration
    raise NotFoundError(msg)
numpy.distutils.system_info.NotFoundError: No lapack/blas resources found.
builder for '/nix/store/61kq516hvbfzl8mdhs7wdf64wp5cqihp-python2.7-scipy-1.2.2.drv' failed with exit code 1
error: build of '/nix/store/61kq516hvbfzl8mdhs7wdf64wp5cqihp-python2.7-scipy-1.2.2.drv' failed
```
Relevant for example: Gnuradio, gqrx (just putting these as examples for anyone else to find this issue).
