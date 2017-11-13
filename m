From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Permission denied.
Date: Mon, 13 Nov 2017 10:02:53 +0000
Message-ID: <31597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31597
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Can't complite package.
```
[100] root@nixos_laptop> nix-build my_crystal.nix
these derivations will be built:
  /nix/store/p79m165sjwkhn8qaq21sg91bhnabwbz1-crystal.drv
building path(s) ‘/nix/store/jhxi5g9qgxdsp7xm6b9m80cakmzg0mhq-crystal’
unpacking sources
unpacking source archive /nix/store/0ks0jiih2ximvpp7phn3vlsw39bjj8py-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/bash
/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/bash: /dev/stderr: Permission denied
g++ -c  -o src/llvm/ext/llvm_ext.o src/llvm/ext/llvm_ext.cc `/nix/store/xzw6whzxd1y23y9yl4p465ii2sd7m7xv-llvm-4.0.1/bin/llvm-config --cxxflags`
gcc -fPIC    -c -o src/ext/sigfault.o src/ext/sigfault.c
ar -rcs src/ext/libcrystal.a src/ext/sigfault.o
CRYSTAL_CONFIG_PATH=`pwd`/src ./bin/crystal build  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/bash: ./bin/crystal: Permission denied
make: *** [Makefile:118: .build/crystal] Error 126
builder for ‘/nix/store/p79m165sjwkhn8qaq21sg91bhnabwbz1-crystal.drv’ failed with exit code 2
error: build of ‘/nix/store/p79m165sjwkhn8qaq21sg91bhnabwbz1-crystal.drv’ failed
```
### Steps to reproduce
```Crystal
with import <nixpkgs> {};

stdenv.mkDerivation {
	name = "crystal";

	src = fetchFromGitHub {
		owner		= "crystal-lang";
		repo		= "crystal";
		rev		= "c9fac5645af477f1be5aedf885e3cd8202cb4803";
		sha256		= "0syb63m8jk32493whv2d712dl7j5mhxmd86ga0z5d6pk5zmdxdpc";
	};

	buildInputs = [
		llvm
	];

	meta = with stdenv.lib; {
		description = "The Crystal Programming Language";
		platforms = platforms.linux;
	};
}
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`18.03pre120031.7ebacd1a43 (Impala)`
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.15`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"18.03pre120031.7ebacd1a43"`
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31597
