From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] treewide: add support for Elbrus 2000 (e2k) architecture
Date: Sat, 05 Dec 2026 09:44:58 +0000
Message-ID: <597868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597868
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205094458.ugXR1hqUVj9M0gzSLWSbENZWYNEq5MSYzJ9GYDIghU0@z>

Elbrus 2000 (e2k) is a Russian ISA developed by the [Moscow Center of SPARC Technologies](https://en.wikipedia.org/wiki/MCST) (despite the name, it is not SPARC, it's just that MCST used to make SPARC CPUs).

This PR adds support for the e2k architecture. I was able to compile and run (in QEMU) `hello` and `nano`. ~~Most applications do not build due to missing C++ support.~~

The only compiler that targets Elbrus is the "Elbrus C Compiler" (`lcc`), which is proprietary. I've made it so that all the component that can be built from source (`bintools`, `glibc`) are. The sources can be found on [MCST's website](https://dev.mcst.ru/download/) (due to it using the Russian CA, you'll get a certificate error).

I don't really know how to package compilers, especially proprietary ones, in nixpkgs, so this is a bit janky.

AI use: Google's search AI suggested some fixes and provided code snippets, but I believe the packages have since "Ship of Theseus"ed their way into being original again. No files outside `pkgs/development/mcst` ever had AI code added. All documentation is written by me.

## Not implemented

This ISA is versioned similarly to x86. The upstream's currently supported versions are ~`v2`~ `v3` to `v6`. `lcc` also provides some CPU-specific versions, such as `e2k-8c2`. These appear to generate highly-optimized code that will only run on that particular CPU. ~Currently I only support `e2k-v6`.~ I support all versions from `v3` to `v6`, and have checked that GNU hello compiles and runs on all of them. Tuning for specific CPUs is currently unsupported as I don't have hardware to test it on (yet).

The ALT Linux Wiki [claims](https://www.altlinux.org/%D0%AD%D0%BB%D1%8C%D0%B1%D1%80%D1%83%D1%81/%D1%81%D0%BE%D0%B2%D0%BC%D0%B5%D1%81%D1%82%D0%B8%D0%BC%D0%BE%D1%81%D1%82%D1%8C) that newer version are backwards compatible with older ones:
> На более новых версиях [системы команд](https://www.altlinux.org/%D0%AD%D0%BB%D1%8C%D0%B1%D1%80%D1%83%D1%81/%D0%B0%D1%80%D1%85%D0%B8%D1%82%D0%B5%D0%BA%D1%82%D1%83%D1%80%D0%B0#%D0%A1%D0%BE%D0%B2%D0%BC%D0%B5%D1%81%D1%82%D0%B8%D0%BC%D0%BE%D1%81%D1%82%D1%8C) работают бинарники, собранные для предыдущих ([с -march, не -mtune](https://www.altlinux.org/%D0%AD%D0%BB%D1%8C%D0%B1%D1%80%D1%83%D1%81/%D0%BE%D0%BF%D1%82%D0%B8%D0%BC%D0%B8%D0%B7%D0%B0%D1%86%D0%B8%D1%8F#-march/-mtune)).

> Newer versions of the [ISA](https://www.altlinux.org/%D0%AD%D0%BB%D1%8C%D0%B1%D1%80%D1%83%D1%81/%D0%B0%D1%80%D1%85%D0%B8%D1%82%D0%B5%D0%BA%D1%82%D1%83%D1%80%D0%B0#%D0%A1%D0%BE%D0%B2%D0%BC%D0%B5%D1%81%D1%82%D0%B8%D0%BC%D0%BE%D1%81%D1%82%D1%8C) can run binaries built for older ones ([with -march, not -mtune](https://www.altlinux.org/%D0%AD%D0%BB%D1%8C%D0%B1%D1%80%D1%83%D1%81/%D0%BE%D0%BF%D1%82%D0%B8%D0%BC%D0%B8%D0%B7%D0%B0%D1%86%D0%B8%D1%8F#-march/-mtune)).

There're versions of the C library for 32, 64 and 128-bit machines. I don't understand what the deal is with them. `ptr128` seems to be the "Secure Computation" mode. I only support `ptr64`.

## TODO

- [x] fix c++
- [x] add a proper `meta` to all the packages
- [x] clean up `mcst.glibc`
- [x] actually specify the e2k version (it's named `v6` in `pkgsCross`, but I forgot to add the compiler options)
```
[nixer@whitebox] nixpkgs
> qemu-e2k ./result/bin/hello
Hello, world!

[nixer@whitebox] nixpkgs
> qemu-e2k ./result/bin/uname -a
Linux whitebox 6.18.66 #1-NixOS SMP PREEMPT_DYNAMIC @1796039645 e2k GNU/Linux
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597868
base-commit: 8433a1d779e61882a85185eeab6d8605c6cab56e
