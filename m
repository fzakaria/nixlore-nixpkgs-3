From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] git: compress closure
Date: Sat, 10 Oct 2026 20:49:52 +0000
Message-ID: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010204952.JRU3YEr0aGtlTaqiCIcTkcNUegiovHoPqUygvIKL7Zw@z>

Since nixpkgs has a mix of packages referring to git, and others to
gitMinimal, it's common to end up with both in your system closure,
growing the closure by another 110 MiB each time.

This series of patches re-organizes the package construction to make
gitMinimal one of the outputs of git. With that change, both can be installed
side-by-side and not cause any duplicates in the system closure.

To remove the references to the docs, I had to add a small patch to git for it
to lookup the doc in $XDG_DATA_DIRS.

| | paths | closure | git's own outputs |
|---|---:|---:|---:|
| **Before** | | | |
| `git` (`out`, which refers to `doc`) | 88 | 388.7 MiB | 56.5 MiB |
| `gitMinimal` | 34 | 161.6 MiB | 54.0 MiB |
| `git` + `gitMinimal` | 89 | **442.7 MiB** | 110.5 MiB |
| **After** | | | |
| `git.bin` = `gitMinimal` = `"${git}"` | 31 | **151.4 MiB** | 55.1 MiB |
| `git.out` | 88 | 373.1 MiB | 1.4 MiB |
| `git` as installed (`out` + `doc`) | 89 | 388.7 MiB | 17.0 MiB |
| `git` + `gitMinimal` | 89 | **388.7 MiB** | 72.1 MiB |

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572595
base-commit: a21bf212e63837d5012d890508f6ce1639c86ffc
