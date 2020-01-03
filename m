From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm: use correct version of tablegen when cross compiling _8 and _9
Date: Fri, 03 Jan 2020 15:37:09 +0000
Message-ID: <76887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76887
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

llvm_8 and llvm_9 were broken in cross compilation because they were using tblgen from llvm_7.

error from `nix-build --arg crossSystem '{ system = "aarch64-linux"; }' -A llvm_9` on `x86_64-linux`:
```
Included from /build/llvm/lib/Transforms/InstCombine/InstCombineTables.td:2:
Included from /build/llvm/include/llvm/IR/Intrinsics.td:1245:
/build/llvm/include/llvm/IR/IntrinsicsNVVM.td:55:25: error: Unknown operator
  list<LLVMType> regs = !cond(
                        ^
Included from /build/llvm/lib/Transforms/InstCombine/InstCombineTables.td:2:
Included from /build/llvm/include/llvm/IR/Intrinsics.td:1245:
/build/llvm/include/llvm/IR/IntrinsicsNVVM.td:55:25: error: Unknown token when parsing a value
  list<LLVMType> regs = !cond(
                        ^
Included from /build/llvm/lib/Transforms/InstCombine/InstCombineTables.td:2:
Included from /build/llvm/include/llvm/IR/Intrinsics.td:1245:
/build/llvm/include/llvm/IR/IntrinsicsNVVM.td:55:25: error: expected ';' after declaration
  list<LLVMType> regs = !cond(
                        ^
make[2]: *** [lib/Transforms/InstCombine/CMakeFiles/InstCombineTableGen.dir/build.make:94: lib/Transforms/InstCombine/InstCombineTables.inc] Error 1
```
error from `nix-build --arg crossSystem '{ system = "aarch64-linux"; }' -A llvm_8`:
```
/build/llvm/include/llvm/IR/Intrinsics.td:95:1: error: Record `IntrCold' does not have a field named `ArgNo'!

def IntrCold : IntrinsicProperty;
^
make[2]: *** [include/llvm/IR/CMakeFiles/intrinsics_gen.dir/build.make:161: include/llvm/IR/IntrinsicEnums.inc] Error 1
```
See #52031

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76887
base-commit: f0e3140e68cc8aa48e14604c33d1d6d43f71be0b
