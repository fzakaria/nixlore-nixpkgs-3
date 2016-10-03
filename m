From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Mon, 03 Oct 2016 22:23:04 +0000
Message-ID: <18729.c251244773@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-251244773
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that 

```
buildInputs = with self; [ pkgs.pkgconfig pkgs.gdb ] ++ optional (stdenv.isDarwin) pkgs.libcxx;
NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${pkgs.libcxx}/include/c++/v1";
```

makes it compile. Still need to test full functionality. However I'm wondering if this search path should be added to `clang` itself. At least on my machine the Apple supplied `clang` is forgiving enough to search for C++ headers if invoked via `clang` instead of `clang++`
