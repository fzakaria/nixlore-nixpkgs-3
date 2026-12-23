From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/healthchecks: wrap `healthchecks-manage` with systemd-run
Date: Wed, 23 Dec 2026 01:04:25 +0000
Message-ID: <606231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606231
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223010425.ggvxgB7UDKh7eSu1ge-s05vfFSyDxeGwQG_-3IZCqaM@z>

* `nixosTests.healthchecks` tests are broken since 2026-12-13 on unstable [1]:

  ```
  machine #   File "/nix/store/c0s93g6q0nbmnbc9lkpihfrjjv5h6625-healthchecks-5.0.3/opt/healthchecks/manage.py", line 9, in <module>
  machine #     from django.core.management import execute_from_command_line
  machine # ModuleNotFoundError: No module named 'django'
  ```
  Root cause due to changes introduced by #599597 which strip `PYTHONPATH` [2] from security wrappers. Discussed with security team and ultimately landed on migrating impl to use `systemd-run` and get rid of suid usage here.
* add `pkgs.healthchecks.meta.maintainers` to nixos test metadata

[1] Related: https://hydra.nixos.org/job/nixos/unstable/nixos.tests.healthchecks.x86_64-linux
[2] Related: https://github.com/NixOS/nixpkgs/pull/599597

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606231
base-commit: fb6e4cad429baa75c98ef909055eaa2125a606de
