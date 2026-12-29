From: "ariscript" <ariscript@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gitstatus.romkatv_libgit2: disable clang compile error
Date: Tue, 29 Dec 2026 21:50:48 +0000
Message-ID: <609150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609150
X-GitHub-Login: ariscript
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229215048.2Iv-Ehv6GhfVkp-18fDyupHn4TxoL21_vxRZ5Wg-k38@z>

Resolves #608442

On aarch64-darwin, building `romkatv_libgit2` fails with a compiler error:
```
       > /nix/var/nix/builds/nix-1748-213712240/source/src/config_file.c:340:35: error: incompatible pointer types passing 'git_config_entries **' (aka 'struct git_config_entries **') to parameter of type 'void **' [-Wincompatible-pointer-types]
       >   340 |   __atomic_store(&entry->payload, &entries, __ATOMIC_RELAXED);
       >       |                                   ^~~~~~~~
       > 6 warnings generated.
       > 1 error generated.
```
The program successfully built previously and started failing recently as noted in the issue above. Removing the error keeps it working as before. Disabling this error also affects other platforms currently, which is intended to cover for compilers on Linux that start emitting this error as well. It can be changed to only affect Darwin platforms if that is desired.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609150
base-commit: 3976c64806bb44ecc0757cbeeb9395046fa5f8da
