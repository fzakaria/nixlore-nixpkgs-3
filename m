From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nano: fix cross compilation
Date: Fri, 25 Dec 2026 15:35:27 +0000
Message-ID: <607261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607261
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
open.c: In function 'rpl_open':
open.c:231:11: error: implicit declaration of function 'close' [-Wimplicit-function-declaration]
  231 |           close (fd);
      |           ^~~~~
riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..     -Wno-cast-qual -Wno-conversion -Wno-float-equal -Wno-sign-compare -Wno-undef -Wno-unused-function -Wno-unused-parameter -Wno-float-conversion -Wimplicit-fa
llthrough -Wno-pedantic -Wno-sign-conversion -Wno-type-limits -Wno-unused-const-variable -Wno-unsuffixed-float-constants -Wno-error -g -O2 -Wall -c -o libgnu_a-stat-time.o `test -f 'stat-time.c' || echo './'`stat-t
ime.c
make[4]: *** [Makefile:5065: libgnu_a-open.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory '/build/nano-9.4/lib'
make[3]: *** [Makefile:6600: all-recursive] Error 1
make[3]: Leaving directory '/build/nano-9.4/lib'
make[2]: *** [Makefile:3188: all] Error 2
make[2]: Leaving directory '/build/nano-9.4/lib'
make[1]: *** [Makefile:2337: all-recursive] Error 1
make[1]: Leaving directory '/build/nano-9.4'
make: *** [Makefile:2278: all] Error 2
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux (pkgs.nano)
  - [X] x86_64-linux (pkgsCross.riscv64.nano)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607261
base-commit: 0bb1ef4f3160114f29e7415a39e59b752df865b4
