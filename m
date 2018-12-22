From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix sfml build on Darwin
Date: Sat, 22 Dec 2018 21:27:15 +0000
Message-ID: <52705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52705
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building sfml fails on Darwin at link stage:
```
[ 48%] Linking CXX shared library ../../../lib/libsfml-window.dylib
Undefined symbols for architecture x86_64:
  "_NSDefaultRunLoopMode", referenced from:
      +[SFApplication processEvent] in SFApplication.m.o
  "_OBJC_CLASS_$_NSArray", referenced from:
      objc-class-ref in ClipboardImpl.mm.o
      objc-class-ref in SFOpenGLView+keyboard.mm.o
  "_OBJC_CLASS_$_NSDate", referenced from:
      objc-class-ref in SFApplication.m.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/SFML/Window/CMakeFiles/sfml-window.dir/build.make:655: lib/libsfml-window.2.5.1.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:176: src/SFML/Window/CMakeFiles/sfml-window.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52705
base-commit: db39f9def124c45200f31e7cbdf8e47b38c94d47
