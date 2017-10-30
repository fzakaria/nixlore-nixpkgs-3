From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Mon, 30 Oct 2017 16:08:14 +0000
Message-ID: <30670.c340494676@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-340494676
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having a similar instance of this. Given this in my `shell.nix` file:
```

stdenv.mkDerivation rec {
  name = "abl-live-dev";
  buildInputs = [
    ccache
    git
    libcxx
    libcxxabi
    llvm_4
    ninja
    python
    clang_4
  ];
```

Then 
```
NIX_CXXSTDLIB_COMPILE= -isystem /nix/store/jy2nwdl03d20wnjk7hrfksqazx46b2wg-libc++-4.0.1/include/c++/v1-isystem /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0 -isystem /nix/store/rww78vdn2rkayrnqsjl8ib5iq2vfm3sw-gcc-6.4.0/include/c++/6.4.0/x86_64-unknown-linux-gnu
```

Notice how the second `-isystem` flag has somewhat ended up being merged into the previous one, with the sad result of the path being broken and Clang not being able to find the package. Is there a workaround this?
