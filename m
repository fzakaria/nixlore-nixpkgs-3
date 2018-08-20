From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Mon, 20 Aug 2018 03:56:18 +0000
Message-ID: <45364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want `sage` to build on `darwin`. Lot's of packages just need their platforms updated.

Right now, I'm having trouble getting `sagelib` to build, failing with an error
```
clang++ -bundle -undefined dynamic_lookup build/temp.macosx-10.10-x86_64-2.7/build/cythonized/sage/libs/linbox/linbox.o -L/nix/store/5w9j23h0qsar813vdvsi1dyhg73iczlh-givaro-4.0.4/lib -L/nix/store/l3xnp9rniv92n69m2mls4ww0s14jqln0-linbox-1.5.2/lib -L/private/tmp/nix-build-python2.7-sagelib-8.3.drv-1/sage-src-8.3/lib -L/nix/store/xkksa1sdiddm4m7hd2mx87acvbs3rzjd-python-2.7.15/lib -llinbox -llinboxsage -lblas -lgivaro -lgmp -lgmpxx -lstdc++ -o build/lib.macosx-10.10-x86_64-2.7/sage/libs/linbox/linbox.so
ld: warning: directory not found for option '-L/private/tmp/nix-build-python2.7-sagelib-8.3.drv-1/sage-src-8.3/lib'
ld: library not found for -lblas
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
```
I know it's `blas` related, but there's a lot of `blas` stuff going on in `pkgs/applications/science/math/sage/sagelib.nix`. @timokau any thoughts?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45364
base-commit: 3387a16c2f938f825a4ca29e350b1a21cacc10d7
