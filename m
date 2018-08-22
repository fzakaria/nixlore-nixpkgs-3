From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Wed, 22 Aug 2018 11:20:43 +0000
Message-ID: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Update
I can't reproduce the problem anymore. I tried setting-up environments using previous versions of nixpkgs tree and `python -c 'import theano`'worked just fine each time. It also now works with the unstable channel. I apologize for saying that it is likely that recent commits were breaking. Apparently they were not.

## Issue description
Theano module stopped working (I am using it on a machine wthout GPU from nix-shell but I don't think the problem is specific to nix-shell). Theano compiles and links C files at runtime and I believe it is currently packaged to use nix-wrapped gcc (or ld directly) which does not allow linking with impure paths.

I am 99% sure this is caused by changes to Theano package following commit f2adf2059a8cce (Apr 2018) when I packaged `pymc3`. I see recent commits by @smatting and @twhitehead which could have changed that and, specifically, the last commit https://github.com/NixOS/nixpkgs/commit/303a3f972eabd1eda0b3fbd4051d31d258402ad3#diff-9ce4da9e817d057187c991d35f9b525d aiming to "get theano to use a captured build environment". IMO, this shouldn't be the case as long as captured environment contains nix-wrapped linker.

I think it would be ideal to enable some basic checks in the package to prevent this from happening.

@Fridh

### Steps to reproduce
```
[pymc3-env]$ nix-channel --list && nix-channel --update                                                                   
nixpkgs https://nixos.org/channels/nixpkgs-unstable                                                                                   
unpacking channels...                                                                                                                 
[pymc3-env]$ nix-shell -p 'pkgs.python36.withPackages(ps: [ps.TheanoWithoutCuda])'                                        
                                                                                                                                      
[nix-shell:~/repos/pymc3-env]$ python -c 'import theano'                                                                              
# omitted                                              
 Traceback (most recent call last):                                                                                                    
  File "<string>", line 1, in <module>                                                                                                
  File "/nix/store/5v2ixqnjrm7mdx4acw2kp0pizppz2kgf-python3-3.6.6-env/lib/python3.6/site-packages/theano/__init__.py", line 110, in <$
odule>                                                                                                                                
    from theano.compile import (                                                                                                      
  File "/nix/store/5v2ixqnjrm7mdx4acw2kp0pizppz2kgf-python3-3.6.6-env/lib/python3.6/site-packages/theano/compile/__init__.py", line 1$
, in <module>                                                                                                                         
    from theano.compile.mode import *                                                                                                 
  File "/nix/store/5v2ixqnjrm7mdx4acw2kp0pizppz2kgf-python3-3.6.6-env/lib/python3.6/site-packages/theano/compile/mode.py", line 11, in
 <module>
    import theano.gof.vm
  File "/nix/store/5v2ixqnjrm7mdx4acw2kp0pizppz2kgf-python3-3.6.6-env/lib/python3.6/site-packages/theano/gof/vm.py", line 674, in <mod
ule>
    from . import lazylinker_c
  File "/nix/store/5v2ixqnjrm7mdx4acw2kp0pizppz2kgf-python3-3.6.6-env/lib/python3.6/site-packages/theano/gof/lazylinker_c.py", line 14
0, in <module>
    preargs=args)
  File "/nix/store/5v2ixqnjrm7mdx4acw2kp0pizppz2kgf-python3-3.6.6-env/lib/python3.6/site-packages/theano/gof/cmodule.py", line 2388, i
n compile_str
    (status, compile_stderr.replace('\n', '. ')))
Exception: Compilation failed (return status=1): impure path `/raid/data1/home/ilya/.theano/compiledir_Linux-3.10-el7.x86_64-x86_64-wi
th-centos-7.5.1804-Core--3.6.6-64/lazylinker_ext/lazylinker_ext.so' used in link. collect2: error: ld returned 1 exit status.
```
The path of the wrapped linker is hardcoded in installed theano package and is not introduced by nix-shell:
```
[nix-shell:~/repos/pymc3-env]$ which ld
/nix/store/kbzrrfix320x71icljxg0vpgiqq8f55a-gcc-wrapper-7.3.0/bin/ld

[nix-shell:~/repos/pymc3-env]$ PATH=$(echo $PATH | tr ':' '\n' | grep -v wrapper | tr '\n' ':')

[nix-shell:~/repos/pymc3-env]$ which ld
/nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/ld

[nix-shell:~/repos/pymc3-env]$ python -c 'import theano'
# same error
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-693.11.6.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(ilya): `"nixpkgs"`
 - nixpkgs: `/home/ilya/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45463
