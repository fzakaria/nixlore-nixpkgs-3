From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: numexpr-2.7.0 Error during system update
Date: Tue, 07 Jan 2020 13:32:57 +0000
Message-ID: <77229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77229
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Error during system Update
```
nix-channel --update && nixos-rebuild switch
```
**To Reproduce**
Steps to reproduce the behavior:
1. Run assuming you have Python 3.7 pacvkages that depands on numexpr
```
nix-channel --update && nixos-rebuild switch
```
**Screenshots**
Full error message below
```
/build/numexpr-2.7.0                                                                                                [50/1863]
Finished executing pipInstallPhase                                                                                           
post-installation fixup                                                                                                      
shrinking RPATHs of ELF executables and libraries in /nix/store/wv4mwsc76kq7a21x7fp86k5xw9dayr07-python3.7-numexpr-2.7.0     
shrinking /nix/store/wv4mwsc76kq7a21x7fp86k5xw9dayr07-python3.7-numexpr-2.7.0/lib/python3.7/site-packages/numexpr/interpreter
.cpython-37m-x86_64-linux-gnu.so                                                                                             
strip is /nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/bin/strip                                               
stripping (with command strip and flags -S) in /nix/store/wv4mwsc76kq7a21x7fp86k5xw9dayr07-python3.7-numexpr-2.7.0/lib       
patching script interpreter paths in /nix/store/wv4mwsc76kq7a21x7fp86k5xw9dayr07-python3.7-numexpr-2.7.0                     
checking for references to /build/ in /nix/store/wv4mwsc76kq7a21x7fp86k5xw9dayr07-python3.7-numexpr-2.7.0...                 
running install tests                                                                                                        
/nix/store/wv4mwsc76kq7a21x7fp86k5xw9dayr07-python3.7-numexpr-2.7.0 /build/numexpr-2.7.0                                     
-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
Numexpr version:   2.7.0                                      
NumPy version:     1.18.0                                                                                                    Python version:    3.7.6 (default, Dec 18 2019, 19:23:55)
[GCC 9.2.0]            
Platform:          linux-x86_64-#1-NixOS SMP Sat Jan 4 18:19:19 UTC 2020             
CPU vendor:
CPU model:                                                                                                                   
CPU clock speed:    MHz                                                                                                      
VML available?     False                                                                                                     
Number of threads used by default: 8 (out of 8 detected cores) 
Maximum number of threads: 64                                                                                                -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
copying path '/nix/store/8537a9y3hr64gw3k5wc7n6j6a14bx1dd-qtwebengine-5.12.6-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/11w5idn5hq3ysv7myy64z4gxscb6i987-qtwebengine-5.12.6-dev' from 'https://cache.nixos.org'...
building '/nix/store/86f4mj6jrl4rix45zwa2hx843nch7hdd-zoom-us-3.5.336627.1216.drv'...
unpacking sources                                                                                                            
unpacking source archive /nix/store/zhzrsddpzdr5iafqmjl4kgi0pn5s3nxg-zoom_x86_64.tar.xz
.............................................EE..............................................................................
..........................................................................................................................................................................................................................................................
.............................................................................................................................
.............................................................................................................................
...............................................................................................................................................................
======================================================================                                             
ERROR: test_changing_nthreads_00_inc (numexpr.tests.test_numexpr.test_evaluate)                                    
----------------------------------------------------------------------               
Traceback (most recent call last):                                                                                           
  File "/nix/store/9jl7rqxx2x5y8x2nv5h6zi93x6aw97v7-python3.7-numpy-1.18.0/lib/python3.7/site-packages/numpy/core/function_ba
se.py", line 117, in linspace                                                                                                
    num = operator.index(num)                                                                                                TypeError: 'float' object cannot be interpreted as an integer                                                                
                                                                                                                             
During handling of the above exception, another exception occurred:                                                          
                                                                                                                             Traceback (most recent call last):                                                                                           
  File "/nix/store/wv4mwsc76kq7a21x7fp86k5xw9dayr07-python3.7-numexpr-2.7.0/lib/python3.7/site-packages/numexpr/tests/test_nu
mexpr.py", line 508, in test_changing_nthreads_00_inc                                                                        
    a = linspace(-1, 1, 1e6)                                                                                                 
  File "<__array_function__ internals>", line 6, in linspace                                                                 
  File "/nix/store/9jl7rqxx2x5y8x2nv5h6zi93x6aw97v7-python3.7-numpy-1.18.0/lib/python3.7/site-packages/numpy/core/function_ba
se.py", line 121, in linspace                                                                                                
    .format(type(num)))                                                                                                      
TypeError: object of type <class 'float'> cannot be safely interpreted as an integer.                                        
                                                                                                                             
======================================================================                                                       
ERROR: test_changing_nthreads_01_dec (numexpr.tests.test_numexpr.test_evaluate)                                              
----------------------------------------------------------------------                                                       Traceback (most recent call last):                                                                                           
  File "/nix/store/9jl7rqxx2x5y8x2nv5h6zi93x6aw97v7-python3.7-numpy-1.18.0/lib/python3.7/site-packages/numpy/core/function_ba
se.py", line 117, in linspace                                                                                                
    num = operator.index(num)                                                                                                
TypeError: 'float' object cannot be interpreted as an integer                                                                
                                                                                                                             
During handling of the above exception, another exception occurred:                                                          
                                                                                                                             
Traceback (most recent call last):                                                                                           
  File "/nix/store/wv4mwsc76kq7a21x7fp86k5xw9dayr07-python3.7-numexpr-2.7.0/lib/python3.7/site-packages/numexpr/tests/test_nu
mexpr.py", line 516, in test_changing_nthreads_01_dec                                                                        
    a = linspace(-1, 1, 1e6)                                                                                                 
  File "<__array_function__ internals>", line 6, in linspace                                                                 
  File "/nix/store/9jl7rqxx2x5y8x2nv5h6zi93x6aw97v7-python3.7-numpy-1.18.0/lib/python3.7/site-packages/numpy/core/function_ba
se.py", line 121, in linspace                                                                                                
    .format(type(num)))                                                                                                      
TypeError: object of type <class 'float'> cannot be safely interpreted as an integer.                                        
                                                                                                                             
----------------------------------------------------------------------                                                       
Ran 5522 tests in 4.512s                                                                                                     
                                                                                                                             
FAILED (errors=2)                                                                                                            
builder for '/nix/store/vsadprs0dwclbfpljjbz0qxv5if0667p-python3.7-numexpr-2.7.0.drv' failed with exit code 1                
cannot build derivation '/nix/store/yh8b27b84pqp35zykgwhvl50n1jnpw4w-python3-3.7.6-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/py44fn9i83wkrc44xzil8qcbd7bs1krj-user-environment.drv': 1 dependencies couldn't be built 
cannot build derivation '/nix/store/ylqlgny6nlv133y8pgvjhqzl9l8d2lw9-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/80kz3zhqjbkcnvb04nx7ffh1y526zm2q-nixos-system-desktop-nixos-19.09.1781.d245ff1bb9b.drv': 
1 dependencies couldn't be built                                                                                             
error: build of '/nix/store/80kz3zhqjbkcnvb04nx7ffh1y526zm2q-nixos-system-desktop-nixos-19.09.1781.d245ff1bb9b.drv' failed
```
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.8, NixOS, 19.09.1778.db3e8325a9b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"home-manager-19.09, nixos-19.09.1781.d245ff1bb9b, unstable-20.03pre208261.9beb0d1ac2e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77229
