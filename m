From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] vscodium-from-source: init 1.143.17232 ; and nixos/vscodium-server module
Date: Thu, 26 Nov 2026 19:56:12 +0000
Message-ID: <593801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593801
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126195612.VuCN1CQxUaEWa5v7sCWBKzCY4Mq_Tebz7TXP6tf4BiY@z>


I'm meaning to get rid of openvscode-server, because it hasn't seen updates for 9 months now, despite regular upstream updates. I've been maintaining my own patchset for it, but that's not much fun either and I'm not meaning to take over its maintenance.

However, before deprecating openvscode-server, we need suitable replacement for its use case: A from-source build of a vscode server.

vscodium fits the bill: it's a build harness and patch set for upstream vscode. currently, nixpkgs only has a repackaged binary, so here is a from-source build, inspired by the openvscode-server package (which is also in large parts written by me).

this has the desktop build (based on our nixpkgs-shipped electron),
as well as a `web` output and nixos module, that can replace openvscode-server

I've been running this on my servers for several releases, also with the more efficient build infra from https://github.com/NixOS/nixpkgs/pull/545734, but I've backported it to our regular `prefetch-npm-deps`, currently in nixpkgs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/593801
base-commit: 09dc63daaa2c3f5e96acefafb2203d287b7b958b
