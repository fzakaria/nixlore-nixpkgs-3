From: "fulsomenko" <fulsomenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kanban: allow local networking in the darwin sandbox
Date: Fri, 25 Dec 2026 14:32:41 +0000
Message-ID: <607238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607238
X-GitHub-Login: fulsomenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225143241.Y76Ar0GfqVLAKjMGdq61zXmWvMQNN0V07nKCNt_czps@z>

The kanban test suite binds loopback sockets — `kanban-server`'s `TestServer` / stub-server harness (`TcpListener::bind("127.0.0.1:0")` in `test_helpers/stub_server.rs`) and the `kanban-backend-http` stub servers. Under the darwin sandbox (`sandbox-exec`, as used by the nixpkgs-review runners) loopback binds are denied with `EPERM`, so **checkPhase** fails on sandboxed `aarch64-darwin` builders while `x86_64-linux` and `aarch64-linux` build fine. That is why the auto-update PRs (e.g. #594918) go red on `aarch64-darwin` only.

`__darwinAllowLocalNetworking` permits loopback under the darwin sandbox — the same escape hatch hundreds of other packages use. It is a darwin-only attribute (no effect on Linux builds) and version-independent, so it applies to the current package and to every future version bump; it is orthogonal to the version/hash changes in auto-update PRs like #604843.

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
[NixOS Release Notes]: https://nixos.org/manual/nixos/unstable/index.html#sec-release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607238
base-commit: fbf417ac3463da9dce9ac913fa8cc1ac06b6746f
