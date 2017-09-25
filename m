From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail to build scikitlearn
Date: Mon, 25 Sep 2017 18:43:50 +0000
Message-ID: <29780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29780
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hello, I tried to use scikit learn with nix.
There is the code I have:

I used the command:
```
nix-shell . 
```
With the following content into my `default.nix`:
```nix
let
  callPackage = pkgs.lib.callPackageWith (pkgs // pkgs.xlibs // self);
  self = rec {
   jupyter_env=pkgs.stdenv.mkDerivation {
        name = "expe";
        propagatedBuildInputs =
        [   
          pkgs.python35
          pkgs.python35Packages.jupyter
          pkgs.python35Packages.pyqt5
          pkgs.python35Packages.pandas
          pkgs.python35Packages.docopt
          pkgs.python35Packages.matplotlib
          pkgs.python35Packages.pip
          pkgs.python35Packages.Keras
          pkgs.python35Packages.tensorflow
          pkgs.python35Packages.scikitlearn
        ];  
      };  
  };  
in
  self
```
Unfortunately, I get the following error:
```
======================================================================                                                 
FAIL: sklearn.gaussian_process.tests.test_kernels.test_kernel_diag                                                     
----------------------------------------------------------------------                                                 
Traceback (most recent call last):                         
  File "/nix/store/jaw88abdzrwda04kx4jp4ai2kqc6h6r5-python3.5-nose-1.3.7/lib/python3.5/site-packages/nose/case.py", line 197, in runTest                                                                                                       
    self.test(*self.arg)                                   
  File "/nix/store/9kspia1i165i3c8xlxpqmr65a9bbdl73-python3.5-scikit-learn-0.18.1/lib/python3.5/site-packages/sklearn/gaussian_process/tests/test_kernels.py", line 142, in test_kernel_diag                                                   
    assert_almost_equal(K_call_diag, K_diag, 5)            
  File "/nix/store/68g50pjr6iaxl3jv3gcjgmi9ff3sk6k0-python3.5-numpy-1.13.1/lib/python3.5/site-packages/numpy/testing/utils.py", line 563, in assert_almost_equal                                                                               
    return assert_array_almost_equal(actual, desired, decimal, err_msg)                                                
  File "/nix/store/68g50pjr6iaxl3jv3gcjgmi9ff3sk6k0-python3.5-numpy-1.13.1/lib/python3.5/site-packages/numpy/testing/utils.py", line 962, in assert_array_almost_equal                                                                         
    precision=decimal)                                     
  File "/nix/store/68g50pjr6iaxl3jv3gcjgmi9ff3sk6k0-python3.5-numpy-1.13.1/lib/python3.5/site-packages/numpy/testing/utils.py", line 715, in assert_array_compare                                                                              
    raise AssertionError(msg)                              
AssertionError:                                            
Arrays are not almost equal to 5 decimals                  

(shapes (5,), (5, 1) mismatch)                             
 x: array([  2.84495e+06,   1.71974e+07,   7.08257e+06,   6.79164e+04,                                                 
         6.60218e+02])                                     
 y: array([[  2.84495e+06],                                
       [  1.71974e+07],                                    
       [  7.08257e+06],...                                 
>>  raise AssertionError('\nArrays are not almost equal to 5 decimals\n\n(shapes (5,), (5, 1) mismatch)\n x: array([  2.84495e+06,   1.71974e+07,   7.08257e+06,   6.79164e+04,\n         6.60218e+02])\n y: array([[  2.84495e+06],\n       [  1.71974e+07],\n       [  7.08257e+06],...')
                                                           

======================================================================                                                 
FAIL: sklearn.model_selection.tests.test_split.test_cv_iterable_wrapper                                                
----------------------------------------------------------------------                                                 
Traceback (most recent call last):                         
  File "/nix/store/jaw88abdzrwda04kx4jp4ai2kqc6h6r5-python3.5-nose-1.3.7/lib/python3.5/site-packages/nose/case.py", line 197, in runTest                                                                                                       
    self.test(*self.arg)                                   
  File "/nix/store/9kspia1i165i3c8xlxpqmr65a9bbdl73-python3.5-scikit-learn-0.18.1/lib/python3.5/site-packages/sklearn/model_selection/tests/test_split.py", line 1032, in test_cv_iterable_wrapper                                             
    list(kf_iter_wrapped.split(X, y)))                     
  File "/nix/store/68g50pjr6iaxl3jv3gcjgmi9ff3sk6k0-python3.5-numpy-1.13.1/lib/python3.5/site-packages/numpy/testing/utils.py", line 854, in assert_array_equal                                                                                
    verbose=verbose, header='Arrays are not equal')        
  File "/nix/store/68g50pjr6iaxl3jv3gcjgmi9ff3sk6k0-python3.5-numpy-1.13.1/lib/python3.5/site-packages/numpy/testing/utils.py", line 778, in assert_array_compare                                                                              
    raise AssertionError(msg)                              
AssertionError:                                            
Arrays are not equal                                       

(mismatch 100.0%)                                          
 x: array([[array([2, 3, 4, 5, 6, 7, 8, 9]), array([0, 1])],                                                           
       [array([0, 1, 4, 5, 6, 7, 8, 9]), array([2, 3])],   
       [array([0, 1, 2, 3, 6, 7, 8, 9]), array([4, 5])],...                                                            
 y: array([[array([2, 3, 4, 5, 6, 7, 8, 9]), array([0, 1])],                                                           
       [array([0, 1, 4, 5, 6, 7, 8, 9]), array([2, 3])],   
       [array([0, 1, 2, 3, 6, 7, 8, 9]), array([4, 5])],...                                                            
>>  raise AssertionError('\nArrays are not equal\n\n(mismatch 100.0%)\n x: array([[array([2, 3, 4, 5, 6, 7, 8, 9]), array([0, 1])],\n       [array([0, 1, 4, 5, 6, 7, 8, 9]), array([2, 3])],\n       [array([0, 1, 2, 3, 6, 7, 8, 9]), array([4, 5])],...\n y: array([[array([2, 3, 4, 5, 6, 7, 8, 9]), array([0, 1])],\n       [array([0, 1, 4, 5, 6, 7, 8, 9]), array([2, 3])],\n       [array([0, 1, 2, 3, 6, 7, 8, 9]), array([4, 5])],...')
                                                           

----------------------------------------------------------------------                                                 
Ran 7358 tests in 144.801s                                 

FAILED (SKIP=18, failures=2)                               
builder for ‘/nix/store/c365mbl8q15hadg0p07mvr24llq7y2kv-python3.5-scikit-learn-0.18.1.drv’ failed with exit code 1    
error: build of ‘/nix/store/c365mbl8q15hadg0p07mvr24llq7y2kv-python3.5-scikit-learn-0.18.1.drv’ failed  
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$lsb_release -a                                                                                                                                                                                                                                                                                                                                          LSB Version:    1.4
Distributor ID: Arch
Description:    Arch Linux
Release:        rolling
Codename:       n/a
```
* Nix version: (run `nix-env --version`)
```
nix-env --version
nix-env (Nix) 1.11.13
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09pre112229.e619ace733"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
grep build-use-sandbox /etc/nix/nix.conf
grep: /etc/nix/nix.conf: No such file or directory
```
Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29780
