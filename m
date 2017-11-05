From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Sun, 05 Nov 2017 20:10:55 +0000
Message-ID: <26580.c342001410@nixpkgs.nixlore.dev>
In-Reply-To: <26580@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#issuecomment-342001410
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay.  Had to make some serious progress on some other projects.  I see master has now picked up its own merged CUDA and non-CUDA versions.  I gave this one a try and it doesn't work.  Here is the test code (lifted from the Theano GPU documentation)
```bash
cat temp.py
```
```python
from theano import function, config, shared, tensor
import numpy
import time

vlen = 10 * 30 * 768  # 10 x #cores x # threads per core
iters = 1000

rng = numpy.random.RandomState(22)
x = shared(numpy.asarray(rng.rand(vlen), config.floatX))
f = function([], tensor.exp(x))
print(f.maker.fgraph.toposort())
t0 = time.time()
for i in range(iters):
    r = f()
t1 = time.time()
print("Looping %d times took %f seconds" % (iters, t1 - t0))
print("Result is %s" % (r,))
if numpy.any([isinstance(x.op, tensor.Elemwise) and
              ('Gpu' not in type(x.op).__name__)
              for x in f.maker.fgraph.toposort()]):
    print('Used the cpu')
else:
    print('Used the gpu')
```
commands (note that `TheanoWithoutCuda` and `TheanoWithCuda` are backwards in master) and results
```bash
nix-build -E '(import <nixpkgs> { }).TheanoWithoutCuda'
THEANO_FLAGS='device=cuda' ./result/bin/python temp.py
```
```
...
Problem occurred during compilation with the command line below:
/nix/store/dn8rmk842arvn8nggiqzla72bbw9a1wy-g++/bin/g++ -shared -g -O3 -fno-math-errno -Wno-unused-label -Wno-unused-variable -Wno-write-strings -Wl,-rpath,"/opt/sharcnet/cuda/7.5.18/lib64" -march=haswell -mmmx -mno-3dnow -msse -msse2 -msse3 -mssse3 -mno-sse4a -mcx16 -msahf -mmovbe -maes -mno-sha -mpclmul -mpopcnt -mabm -mno-lwp -mfma -mno-fma4 -mno-xop -mbmi -mbmi2 -mno-tbm -mavx -mavx2 -msse4.2 -msse4.1 -mlzcnt -mno-rtm -mno-hle -mrdrnd -mf16c -mfsgsbase -mno-rdseed -mno-prfchw -mno-adx -mfxsr -mxsave -mxsaveopt -mno-avx512f -mno-avx512er -mno-avx512cd -mno-avx512pf -mno-prefetchwt1 -mno-clflushopt -mno-xsavec -mno-xsaves -mno-avx512dq -mno-avx512bw -mno-avx512vl -mno-avx512ifma -mno-avx512vbmi -mno-clwb -mno-mwaitx -mno-clzero -mno-pku --param l1-cache-size=32 --param l1-cache-line-size=64 --param l2-cache-size=20480 -mtune=haswell -DNPY_NO_DEPRECATED_API=NPY_1_7_API_VERSION -m64 -fPIC -I/opt/sharcnet/cuda/7.5.18/include -I/nix/store/aq6nbc2v4inzlnmwwdxn6yi72z4yyvhb-python-2.7.14-env/lib/python2.7/site-packages/numpy/core/include -I/nix/store/aq6nbc2v4inzlnmwwdxn6yi72z4yyvhb-python-2.7.14-env/include/python2.7 -I/nix/store/aq6nbc2v4inzlnmwwdxn6yi72z4yyvhb-python-2.7.14-env/lib/python2.7/site-packages/theano/gof -L/opt/sharcnet/cuda/7.5.18/lib64 -L/nix/store/5nb6vmj382dh9dddkk82d4pwkmvxmgwh-python-2.7.14/lib -L/nix/store/aq6nbc2v4inzlnmwwdxn6yi72z4yyvhb-python-2.7.14-env/lib -fvisibility=hidden -o /home/tyson/.theano/compiledir_Linux-2.6-el6.x86_64-x86_64-with-centos-6.8-Final-x86_64-2.7.14-64/tmpNX_tXh/11617ef9bd367a3818a3537ffe37d382.so /home/tyson/.theano/compiledir_Linux-2.6-el6.x86_64-x86_64-with-centos-6.8-Final-x86_64-2.7.14-64/tmpNX_tXh/mod.cpp -lcudnn -lpython2.7
/home/tyson/.theano/compiledir_Linux-2.6-el6.x86_64-x86_64-with-centos-6.8-Final-x86_64-2.7.14-64/tmpNX_tXh/mod.cpp:4:19: fatal error: cudnn.h: No such file or directory
 #include "cudnn.h"
                   ^
compilation terminated.

ERROR (theano.gpuarray): Could not initialize pygpu, support disabled
...
Exception: ('The following error happened while compiling the node', DnnVersion(), '\n', 'Compilation failed (return status=1): /home/tyson/.theano/compiledir_Linux-2.6-el6.x86_64-x86_64-with-centos-6.8-Final-x86_64-2.7.14-64/tmpNX_tXh/mod.cpp:4:19: fatal error: cudnn.h: No such file or directory.  #include "cudnn.h".                    ^. compilation terminated.. ', '[DnnVersion()]')
```
I've merged it with mine to produce something that works.  I also finally fixed the dependencies so the non-CUDA one is no longer needlessly pulling in CUDA dependencies.

Thanks!  -Tyson

PS:  At least the following problems exist in the merged Theano in master which are addressed with this pull

1. `TheanoWithCuda` and `TheanoWithoutCuda` are reversed (i.e., with is really without and vice versa).
2. The runtime compiler isn't being invoked in away that successfully compiles code (as seen above).
3. Theano won't work with python < 3 without the `future` dependency which was stripped out.
4. Theano won't work with cudnn > 6 and spews a warning for cudnn > 5.
5. Theano won't work with cuda > 7.5.
