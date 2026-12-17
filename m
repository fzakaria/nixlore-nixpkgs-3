From: "Shrub24" <Shrub24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] opentodo: init at 1.29.0
Date: Thu, 17 Dec 2026 00:44:30 +0000
Message-ID: <603465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603465
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217004430.mIghIHwA9PEv5QS_W69aV7L2h37AEkroMmgocQaLAX4@z>

This PR initialises the OpenTodo package, cli and nixos module at v1.29.0.

[OpenTodo](https://github.com/OpenTodoApp/OpenTodo) is a self-hosted, offline-first task manager under AGPL-3.0, a single Go server with an embedded web app. Users install the web app on their phones, and the server also offers CalDAV and MCP, and also ships ot, a command-line client. I've asked the upstream maintainer for their input and permission in https://github.com/OpenTodoApp/OpenTodo/issues/3136

The PR adds:
- opentodo: the server (cmd/opentodo), with the web app built from source and embedded.
- opentodo-cli: the ot client (cmd/ot). It takes its version, source and vendorHash from opentodo
- services.opentodo: a NixOS module with a VM test.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603465
base-commit: fe26bfef8c0855b6797f103d4354c25645fef303
