From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixd: pin to llvmPackages_21 to fix the build
Date: Thu, 24 Dec 2026 09:31:29 +0000
Message-ID: <606829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606829
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as https://hydra.nixos.org/build/358266659:
```
FAILED: [code=1] tools/nixd-attrset-eval.p/nixd-attrset-eval.cpp.o
g++ -Itools/nixd-attrset-eval.p -Itools -I../tools -I../include -I../lspserver/include -I/nix/store/dkia8z6zp7f74jdn46azv73sy7mp2spq-nixf-2.9.4-dev/include -I/nix/store/69fgpzmldl8bw8gnybawcg2dh7pi1jjl-nix-main-2.36.1+1-dev/include -I/nix/store/ra23dh54zda7dbf6y60222b4dc8pd6md-nix-expr-2.36.1+1-dev/include -I/nix/store/1qsw84sgri8faiv2rlhjla4pihg5sd2j-nix-util-2.36.1+1-dev/include -I/nix/store/i06lyv3ak1pk431ni5kw2xjsgghrama4-libarchive-3.8.10-dev/include -I/nix/store/bd04ridgm8g72vf8g50103snk50r6iih-nlohmann_json-3.12.0/include -I/nix/store/290m8dxdh9wsp25ihw56hqwn6wg5f4kv-nix-store-2.36.1+1-dev/include -I/nix/store/vgq82zda9xzan8p4190dawhbvcnjgnkq-nix-fetchers-2.36.1+1-dev/include -I/nix/store/cq1xcbl756adgn8y23npy5zhwir4w93l-boehm-gc-8.2.12-dev/include -I/nix/store/8b1g782rsn4kyn5c2k6fskl4zspy7rjm-nix-cmd-2.36.1+1-dev/include -I/nix/store/yzg12pbcgl08rmqp7bf703l2raqj2ff4-nix-flake-2.36.1+1-dev/include -I/nix/store/w3q21aq5k8b19dgma93s011xgjh04sgs-nixt-2.9.4-dev/include/nixt -I/build/source/nixd/build -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=gnu++20 -O3 -Werror=pragma-once-outside-header -Wno-unused-parameter -Wno-missing-field-initializers -pthread -std=c++23 -D_GNU_SOURCE -D_GLIBCXX_USE_CXX11_ABI=1 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -MD -MQ tools/nixd-attrset-eval.p/nixd-attrset-eval.cpp.o -MF tools/nixd-attrset-eval.p/nixd-attrset-eval.cpp.o.d -o tools/nixd-attrset-eval.p/nixd-attrset-eval.cpp.o -c ../tools/nixd-attrset-eval.cpp
../tools/nixd-attrset-eval.cpp: In function 'int main(int, const char**)':
../tools/nixd-attrset-eval.cpp:63:27: error: cannot convert 'const char*' to 'llvm::vfs::FileSystem*'
   63 |                           "NIXD_NIXPKGS_EVAL_FLAGS");
      |                           ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                           |
      |                           const char*
In file included from ../include/nixd/CommandLine/Options.h:3,
                 from ../tools/nixd-attrset-eval.cpp:3:
/nix/store/4k02pylgdrdlz8nmrmhwrvxhf21wsnfr-llvm-23.1.7-dev/include/llvm/Support/CommandLine.h:72:56: note: initializing argument 5 of 'bool llvm::cl::ParseCommandLineOptions(int, const char* const*, llvm::StringRef, llvm::raw_ostream*, llvm::vfs::FileSystem*, const char*, bool)'
   72 |                                       vfs::FileSystem *VFS = nullptr,
      |                                       ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606829
base-commit: 1b133afd5a9591a561795907161fd8448cc75422
