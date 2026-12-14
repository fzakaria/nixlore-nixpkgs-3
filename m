From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pam_xdg: fix manpage directory and build on aarch64
Date: Mon, 14 Dec 2026 23:17:25 +0000
Message-ID: <602553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602553
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the flag in that arm patch gives this error: https://hydra.nixos.org/build/357057664/step/1/log/tail
```
Running phase: unpackPhase
unpacking source archive /nix/store/79h650rwsdz6w1yi4snhdwyg18ia5scf-pam_xdg-0.8.5.tar.gz
source root is pam_xdg-0.8.5
setting SOURCE_DATE_EPOCH to timestamp 1732747988 of file "pam_xdg-0.8.5/pam_xdg.c"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/jqs61fdb9mwq6bxh4q48la40yv66s0yh-bash-5.3p20/bin/bash PREFIX=\$\(out\)
gcc -DNDEBUG -O2 -W -Wall -Wextra -pedantic -Wno-uninitialized -Wno-unused-result -Wno-unused-value -fno-asynchronous-unwind-tables -fno-unwind-tables -fno-common -fstrict-aliasing -fstrict-overflow -fstack-protector-strong -D_FORTIFY_SOURCE=3 -fcf-protection=full -fPIE -fPIC -D XDG_CONFIG_DIR=/etc -D XDG_DATA_DIR_LOCAL=/usr/local -D XDG_RUNTIME_DIR_OUTER=/run  $(x=$(uname); [ "${x}" = "${x#Sun*}" ] && echo "" || echo "") -shared -o pam_xdg.so pam_xdg.c -lpam
cc1: error: '[-fcf-protection=full](https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Instrumentation-Options.html#index-fcf-protection)' is not supported for this target
make: *** [makefile:49: pam_xdg.so] Error 1
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602553
base-commit: 8d6fe94ee7f9af88c9621c777a6f12f5d90aec31
