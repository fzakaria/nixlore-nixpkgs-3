From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/btrfs: add autoBalance option
Date: Sun, 11 Oct 2026 00:17:27 +0000
Message-ID: <572642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572642
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261011001727.cfsDKa4qPttGJjJxEL8AzoRYIYusdCwTcC4IdbxR0mc@z>

This pull request takes the work done by @onny in #540675 and applies the feedback it received there since the original author has not responded since.

It ended up being pretty large, if requested I can try to split it up.

### Feedback addressed

- allow passing ranges to filters
- supporting the `limit` filter
- reuse existing logic where possible
- incorporate changes to existing services (systemd templates, escaping, hardening, tests, ...)
- solve contention problems by using `flock` (inspired by the [btrfsmaintainance](https://github.com/kdave/btrfsmaintenance/commit/93b00548b212604a491d47531f37534d7d10f0a2) project)
- do not balance metadata by default (and use default values from the [btrfsmaintainance](https://github.com/kdave/btrfsmaintenance/blob/beb9e2d166cbd856297fe8d28e89e8b36961a723/sysconfig.btrfsmaintenance#L66) project)

### Additional changes

- add assertions to check whether filters are supported ([since Kernel 3.3](https://btrfs.readthedocs.io/en/latest/Balance.html#filters))
- add assertions to check whether range argument to filters are supported ([since Kernel 4.4](https://btrfs.readthedocs.io/en/latest/Balance.html#filter-types))
- add warning when all filters are disabled (balance can take very long)
- add option to enable concurrent operations for the same filesystem (also inspired by the [btrfsmaintainance](https://github.com/kdave/btrfsmaintenance/commit/93b00548b212604a491d47531f37534d7d10f0a2) project)
- add myself as maintainer (for module and tests)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/572642
base-commit: 6f00e79a76f2e71b4aef455077b68520cd944c70
