From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack2nix build fails
Date: Fri, 21 Dec 2018 23:59:01 +0000
Message-ID: <52652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52652
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing stack2nix fails with:
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.                               
      package stack2nix (stack2nix-0.2.1) requires Cabal-2.2.0.1
      package language-nix (language-nix-2.1.0.1-Fhaml652p36Hk98k4yVvR0) requires Cabal-2.2.0.1                                                             
      package hpack (hpack-0.31.1-FwtPWGLJYG35eHuNIDICoo) requires Cabal-2.2.0.1                                                                            
      package hackage-db (hackage-db-2.0.1-8mzQrsZ6MDG2ZFV1iclHVt) requires Cabal-2.2.0.1                                                                   
      package distribution-nixpkgs (distribution-nixpkgs-1.1.1-1kJsUjs8DkT4FSbw7MHb5F) requires Cabal-2.2.0.1                                               
      package cabal2nix (cabal2nix-2.12-2XrT0qUegZmHdGr9OtBcvq) requires Cabal-2.2.0.1                                                                      
      package stack (stack-1.9.3-4NDIGGLEoqMFQsSlmBrj8G) requires Cabal-2.4.1.0-ALhzvdqe44A7vLWPOxSupv                                                      
      package hpack (hpack-0.31.1-6ammXyn014q9enYCGqDtho) requires Cabal-2.4.1.0-ALhzvdqe44A7vLWPOxSupv                                                     
      package hackage-security (hackage-security-0.5.3.0-DBWIzjVF6KIGjAvUcFnx2b) requires Cabal-2.4.1.0-ALhzvdqe44A7vLWPOxSupv                              
      package stack (stack-1.9.3-4NDIGGLEoqMFQsSlmBrj8G) requires hpack-0.31.1-6ammXyn014q9enYCGqDtho                                                       
      package cabal2nix (cabal2nix-2.12-2XrT0qUegZmHdGr9OtBcvq) requires hpack-0.31.1-FwtPWGLJYG35eHuNIDICoo     
```
and then
```
*** abort because of serious configure-time warning from Cabal
builder for '/nix/store/nz2i2kc91wb7mq4n981s5mza2wxniirq-stack2nix-0.2.1.drv' failed with exit code 1                                                       
error: build of '/nix/store/nz2i2kc91wb7mq4n981s5mza2wxniirq-stack2nix-0.2.1.drv' failed        
```

### Steps to reproduce
```
nix-env -iA nixpkgs.haskellPackages.stack2nix
```


## Technical details
```                           
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-693.33.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.4 (Maipo)`                                                                
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - channels(alex): `"nixpkgs-19.03pre161900.61c3169a0e1"`
 - nixpkgs: `/u/alex/.nix-defexpr/channels_alex/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52652
