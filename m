From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvm8: support c++ in cross case
Date: Fri, 12 Apr 2019 01:00:00 +0000
Message-ID: <59338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59338
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this adds libc++ to the LLVM cross, giving us access to the full
Nixpkgs set. This requires 4 stages of wrapped compilers:

- Clang with no libraries
- Clang with just compiler-rt
- Clang with Libc, and compiler-rt
- Clang with Libc++, Libc, and compiler-rt

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Test:
```
with import ./default.nix {
  crossSystem = (import ./lib).systems.examples.aarch64-multiplatform-musl // {useLLVM = true;};
};
let
cpp = builtins.toFile "test.c++" ''
#include <iostream>

int main() {
  std::cout << "Hello world!" << std::endl;
}
'';
testdrv = { callPackage, stdenv, llvmPackages_8 }: stdenv.mkDerivation
    {
        name = "cross-test";
        version = "0.1";
        unpackPhase = "true";
        buildInputs = [llvmPackages_8.libunwind];
        buildPhase = ''
            $CXX -lunwind -o test ${cpp}
        '';
        installPhase = ''
            mkdir -p $out/bin
            cp test $out/bin/test
            ${stdenv.hostPlatform.emulator buildPackages} $out/bin/test
        '';
    };
in callPackage testdrv {}
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59338
base-commit: 628ba24e77b2c6f82f4c2d9e8a31d93fa06f2743
