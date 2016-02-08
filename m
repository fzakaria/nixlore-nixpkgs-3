From: "fxfactorial" <fxfactorial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell: what is needed to get -p to work? Are there extra implicit packages?
Date: Mon, 08 Feb 2016 20:22:11 +0000
Message-ID: <12880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12880
X-GitHub-Login: fxfactorial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to built some C++ code that needs a C++ library, specifically Facebook's folly library.
I'm still iterating so I don't need to add this in nixpkgs yet, so I am looking at the folly library and trying to use with with nix-shell like so:
```
nix-shell -p boost libevent stdenv folly google-gflags clang glog double_conversion gnumake41 libcxx libiberty clangStdenv
```
1) I had to provide many other packages other than folly, why doesn't nix-shell -p folly just full in all its dependencies?
2) This craps out with
```
/nix/store/ka8wj4qfsb6mkk6b58pgfvdyyfnry4wa-folly-0.57.0/include/folly/Portability.h:230:10: fatal error: 
      'bits/functexcept.h' file not found
#include <bits/functexcept.h>
         ^
1 error generated.
Makefile:13: recipe for target 'all' failed
make: *** [all] Error 1
```
Which makes no sense since its in the folly directory and I have used all the packages that the nix expression for folly said it wanted.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12880
