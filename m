From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia-0.5.1: Build fails
Date: Mon, 17 Jul 2017 01:36:51 +0000
Message-ID: <27438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27438
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
LoadError("sysimg.jl",152,LoadError("show.jl",1238,ErrorException("error compiling Type: error compiling Type: error compiling compile: error compiling compile: could not load library \"libpcre2-8\"\ndlopen(libpcre2-8.dylib, 1): image not found")))
*** This error is usually fixed by running `make clean`. If the error persists, try `make cleanall`. ***
make[1]: *** [Makefile:229: /private/tmp/nix-build-julia-0.5.1.drv-0/julia-0.5.1/usr/lib/julia/sys.o] Error 1
make: *** [Makefile:99: julia-sysimg-release] Error 2
builder for ‘/nix/store/aw3grmaqz2jfh34z2i33xzkqbp6bz7jn-julia-0.5.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/1jkpp8yh9j24f5g9nmd92aazgvbb28yq-julia-0.5.1-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1jkpp8yh9j24f5g9nmd92aazgvbb28yq-julia-0.5.1-env.drv’ failed
```
### Steps to reproduce
```
nix-env -f '<nixpkgs>' -iA julia_05
```
## Technical details

* System: macOS Sierra
* Nix version: 1.11.12
* Nixpkgs version: "17.09pre-git"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27438
