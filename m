From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ponyc: fix linking on non-x86_64 systems
Date: Mon, 14 Dec 2026 23:27:12 +0000
Message-ID: <602558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602558
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214232712.ifEMU6Z2J6DuKwBxUaD_zutDExHgvb9azfLV5gL7UZo@z>

from hydra: https://hydra.nixos.org/build/357074065/step/1/log/tail
```
/build/source/build/libs/lib64/libgtest.a(gtest-all.cc.o): in function `testing::internal::StackLowerThanAddress(void const*, bool*)':
gtest-all.cc:(.text+0x18): relocation truncated to fit: R_AARCH64_LD64_GOTPAGE_LO15 against symbol `__stack_chk_guard@@GLIBC_2.17' defined in .data.rel.ro section in /nix/store/amkplj84nzrafnrxdczmffbk89pw8h8r-glibc-2.44-79/lib/ld-linux-aarch64.so.1
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: gtest-all.cc:(.text+0x18): warning: too many GOT entries for -fpic, please recompile with -fPIC
/nix/store/02i8fyv4bvj9w8m6lh5qqwxi2zg3n5lf-binutils-2.46/bin/ld.bfd: final link failed
collect2: error: ld returned 1 exit status
```
not gonna try building this right now due to hydra's advertised >5 hour build time before this error - might do that later if required / helpful

this change matches what's said by:
- the error above
- the GCC manpage (locked this behind non-x86 systems, even though it shouldn't have an effect on those)
- pony's docs on installing this on 64-bit raspberry pis (I'm guessing it won't hurt on other aarch64 systems)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602558
base-commit: 4ff744ffbf5fd38975f48773e0830365847eaa71
