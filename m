From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Tue, 04 Oct 2016 19:17:14 +0000
Message-ID: <18067.c251485343@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-251485343
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer: The python2.7-Cython build can be fixed by adding:

```
NIX_CFLAGS_COMPILE = stdenv.lib.optionalString (stdenv.cc.isClang) "-I${pkgs.libcxx}/include/c++/v1";
```

The problem is that distutils does not seem to properly honor the difference between CC and CXX. `gcc` does not complain when compiling C++ code, but nix-`clang` cannot find the C++ headers.
I however do suspect that all the packages that depend on cython would also need this extra include flag. What's your opinion on a simpler solution? Should we add the C++ headers to nix-clang itself by default? I think the Apple supplied clang uses this already.
