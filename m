From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build zopfli on macos
Date: Wed, 29 Nov 2017 15:27:26 +0000
Message-ID: <32171.c347895060@nixpkgs.nixlore.dev>
In-Reply-To: <32171@nixpkgs.nixlore.dev>
References: <32171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32171#issuecomment-347895060
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kosta `gcc -> cc` and `g++ -> c++` should be patched on Linux, to allow the package to be built via Clang. It is agnostic way to reference C and C++ compilers, respectively, so it will work with GCC.

```
  postPatch = ''
    substituteInPlace Makefile --replace gcc cc --replace g++ c++
  '' + stdenv.lib.optionalString stdenv.isDarwin ''
    substituteInPlace Makefile --replace -soname -install_name
  '';
```
