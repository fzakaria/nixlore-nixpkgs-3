From: "justinweiss" <justinweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Tue, 26 Jul 2016 00:45:23 +0000
Message-ID: <8849.c235130032@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-235130032
X-GitHub-Login: justinweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling most of the optional dependencies, I got to the point where it'll start to build wine, but fails: 

```
~/Source/nixpkgs[master *] jweiss$ nix-env -i wine-1.9.14 -f default.nix
installing ‘wine-1.9.14’
these derivations will be built:
  /nix/store/p9g170ky9fck4nh5pzd76hnvkcnp0dji-wine-1.9.14.drv
building path(s) ‘/nix/store/8ky2vx01x1m9jyzqizd13c04pydk30pz-wine-1.9.14’
unpacking sources
unpacking source archive /nix/store/vcr5177phiz4vb0vjsg4kg62bz18pvqr-wine-1.9.14.tar.bz2
source root is wine-1.9.14
setting SOURCE_DATE_EPOCH to timestamp 1467989999 of file wine-1.9.14/tools/wrc/writeres.c
patching sources
configuring
configure flags: --prefix=/nix/store/8ky2vx01x1m9jyzqizd13c04pydk30pz-wine-1.9.14  
checking build system type... x86_64-apple-darwin15.6.0
checking host system type... x86_64-apple-darwin15.6.0
checking whether make sets $(MAKE)... yes
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking for cpp... cpp
checking for ld... ld
checking whether clang -m32 works... no
configure: error: Cannot build a 32-bit program, you need to install 32-bit development libraries.
```

It looks like on the Linux side, this was solved with `callPackage_i686` and `pkgsi686Linux`, to force the system to build 32-bit versions of the dependencies. As far as I can tell, a non-64-bit Darwin platform isn't defined in `platforms.nix`.
