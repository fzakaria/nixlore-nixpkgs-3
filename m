From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvmPackages_23.compiler-rt (armv7l host)
Date: Tue, 08 Dec 2026 17:03:51 +0000
Message-ID: <599492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599492
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208170351.LXpzrob9cvCgGXKHdi5XiYZXfLVcYhD4s_Lu-KYP21Q@z>

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

Cross compile a NixOS system for `armv7l`. 

`nixos-generate-config` pulls `bcachefs-tools` which pull this package via `rust-bindgen`. Currently `llvm 23`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[269/765] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins-armhf.dir/arm/divdf3.S.o
FAILED: [code=1] lib/builtins/CMakeFiles/clang_rt.builtins-armhf.dir/arm/divdf3.S.o 
/nix/store/cm1apvb0yia90ncvqs9skdzwpl8w24nn-armv7l-unknown-linux-gnueabihf-gcc-wrapper-16.2.0/bin/armv7l-unknown-linux-gnueabihf-gcc -DVISIBILITY_HIDDEN -I/build/compiler-rt-src-23.1.5/compiler-rt/lib/builtins/../../../third-party/siphash/include -O3 -DNDEBUG -fno-lto -Werror=array-bounds -Werror=uninitialized -Werror=shadow -Werror=empty-body -Werror=sizeof-pointer-memaccess -Werror=sizeof-array-argument -Wformat -nostdinc++ -Werror=builtin-declaration-mismatch -Wno-c2y-extensions -fPIC -fno-builtin -fvisibility=hidden -fomit-frame-pointer -DCOMPILER_RT_ARMHF_TARGET -Wa,-mimplicit-it=always -MD -MT lib/builtins/CMakeFiles/clang_rt.builtins-armhf.dir/arm/divdf3.S.o -MF lib/builtins/CMakeFiles/clang_rt.builtins-armhf.dir/arm/divdf3.S.o.d -o lib/builtins/CMakeFiles/clang_rt.builtins-armhf.dir/arm/divdf3.S.o -c /build/compiler-rt-src-23.1.5/compiler-rt/lib/builtins/arm/divdf3.S
/build/ccxBOjPu.s: Assembler messages:
/build/compiler-rt-src-23.1.5/compiler-rt/lib/builtins/arm/divdf3.S:166: Error: syntax error -- `ldr r6,=(.L_reciptbl-0x80)-(.L_get_reciptbl+8)'
```

### Additional context

_No response_

### System metadata

Not applicable

### Notify maintainers

cc @NixOS/llvm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599492
