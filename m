From: "LoricAndre" <LoricAndre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixd
Date: Fri, 25 Dec 2026 23:19:54 +0000
Message-ID: <607435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607435
X-GitHub-Login: LoricAndre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

nixd 2.9.4 fails to build with nixpkgs rev. c6886d43ba48ee635b6fdd0959ce725b4d72efd2

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/zwdjjzql82yy8mdhiknn592wgfnlafcs-nixd-2.9.4.drv' failed with exit code 1;
       last 25 log lines:
       >       |                           ^~~~~~~~~~~~
       >       |                           |
       >       |                           const char*
       > In file included from ../include/nixd/CommandLine/Options.h:3,
       >                  from ../tools/nixd.cpp:6:
       > /nix/store/4k02pylgdrdlz8nmrmhwrvxhf21wsnfr-llvm-23.1.7-dev/include/llvm/Support/CommandLine.h:72:56: note: initializing argument 5 of 'bool llvm::cl::ParseCommand
LineOptions(int, const char* const*, llvm::StringRef, llvm::raw_ostream*, llvm::vfs::FileSystem*, const char*, bool)'
       >    72 |                                       vfs::FileSystem *VFS = nullptr,
       >       |                                       ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
       > [56/61] Compiling C++ object tools/nixd-attrset-eval.p/nixd-attrset-eval.cpp.o
       > FAILED: [code=1] tools/nixd-attrset-eval.p/nixd-attrset-eval.cpp.o
       > g++ -Itools/nixd-attrset-eval.p -Itools -I../tools -I../include -I../lspserver/include -I/nix/store/dkia8z6zp7f74jdn46azv73sy7mp2spq-nixf-2.9.4-dev/include -I/nix/
store/69fgpzmldl8bw8gnybawcg2dh7pi1jjl-nix-main-2.36.1+1-dev/include -I/nix/store/ra23dh54zda7dbf6y60222b4dc8pd6md-nix-expr-2.36.1+1-dev/include -I/nix/store/1qsw84sgri8fai
v2rlhjla4pihg5sd2j-nix-util-2.36.1+1-dev/include -I/nix/store/i06lyv3ak1pk431ni5kw2xjsgghrama4-libarchive-3.8.10-dev/include -I/nix/store/bd04ridgm8g72vf8g50103snk50r6iih-n
lohmann_json-3.12.0/include -I/nix/store/290m8dxdh9wsp25ihw56hqwn6wg5f4kv-nix-store-2.36.1+1-dev/include -I/nix/store/vgq82zda9xzan8p4190dawhbvcnjgnkq-nix-fetchers-2.36.1+1
-dev/include -I/nix/store/cq1xcbl756adgn8y23npy5zhwir4w93l-boehm-gc-8.2.12-dev/include -I/nix/store/8b1g782rsn4kyn5c2k6fskl4zspy7rjm-nix-cmd-2.36.1+1-dev/include -I/nix/sto
re/yzg12pbcgl08rmqp7bf703l2raqj2ff4-nix-flake-2.36.1+1-dev/include -I/nix/store/w3q21aq5k8b19dgma93s011xgjh04sgs-nixt-2.9.4-dev/include/nixt -I/build/source/nixd/build -fdi
agnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=gnu++20 -O3 -Werror=pragma-once-outside-header -Wno-unused-parameter -Wno-missing-field-initializers 
-pthread -std=c++23 -D_GNU_SOURCE -D_GLIBCXX_USE_CXX11_ABI=1 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -MD -MQ tools/nixd-attrset-eval.p/nixd-at
trset-eval.cpp.o -MF tools/nixd-attrset-eval.p/nixd-attrset-eval.cpp.o.d -o tools/nixd-attrset-eval.p/nixd-attrset-eval.cpp.o -c ../tools/nixd-attrset-eval.cpp
       > ../tools/nixd-attrset-eval.cpp: In function 'int main(int, const char**)':
       > ../tools/nixd-attrset-eval.cpp:63:27: error: cannot convert 'const char*' to 'llvm::vfs::FileSystem*'
       >    63 |                           "NIXD_NIXPKGS_EVAL_FLAGS");
       >       |                           ^~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                           |
       >       |                           const char*
       > In file included from ../include/nixd/CommandLine/Options.h:3,
       >                  from ../tools/nixd-attrset-eval.cpp:3:
       > /nix/store/4k02pylgdrdlz8nmrmhwrvxhf21wsnfr-llvm-23.1.7-dev/include/llvm/Support/CommandLine.h:72:56: note: initializing argument 5 of 'bool llvm::cl::ParseCommand
LineOptions(int, const char* const*, llvm::StringRef, llvm::raw_ostream*, llvm::vfs::FileSystem*, const char*, bool)'
       >    72 |                                       vfs::FileSystem *VFS = nullptr,
       >       |                                       ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
       > [57/61] Compiling C++ object lib/libnixd.a.p/Eval_AttrSetProvider.cpp.o
       > [58/61] Compiling C++ object lib/libnixd.a.p/Controller_Support.cpp.o
       > ninja: build stopped: subcommand failed.
```

### Additional context

It looks like the previous Hydra build failed with a similar error, then the next one got fixed but now it fails again with a more recent nixpkgs revision: https://hydra.nixos.org/build/358698415

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9-cachyos-lto, NixOS, 27.05 (Axolotl), 27.05.20261217.1e69be9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/loric/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/loric/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/loric/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/loric/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/loric/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4vlpgf4mjhy2jgm9fpw0pjx513glcvvi-lix-2.95.4/share`
 - nixpkgs: `/nix/store/7n0b3f9vrs5f2bacyn6rmr4gxzrp08fc-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/607435
