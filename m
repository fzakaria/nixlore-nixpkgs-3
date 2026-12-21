From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Mon, 21 Dec 2026 22:08:43 +0000
Message-ID: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220843.U89WTZlOiwntpb0et2jYqUY5DTlvV4SpX9BGrKtj0lM@z>

This PR adds packages and NixOS modules for the self-hostable services of [Tangled](https://tangled.org), the code hosting platform based on ATProto. `tangled-knot` and `tangled-bobbin` are built from [tangled.org/core](https://tangled.org/tangled.org/core) at `knot-v1.21.0` and `tangled-spindle` from `v.1.20.2`:

  - `tangled-knot`: the git server that stores repositories (`knot-server`), plus `knot-migrate` for moving from the old Go knot. Module: `services.tangled-knot`.
  - `tangled-bobbin`: the network index behind the Tangled API. It reuses knot's source and vendored crates, since both come from the same Cargo workspace and release. Module: `services.tangled-bobbin`.
  - `tangled-spindle`: the CI runner, with the Docker/Nixery engine. Module: `services.tangled-spindle`.

The modules are adapted from upstream's own modules to follow nixpkgs conventions: `mkPackageOption`, `openFirewall` off by default, freeform `settings`, secrets through `environmentFile`, and systemd hardening.

The `tangled-spindle` commit was prepared with AI assistance (Claude Code) and reviewed by me. Tested on x86_64-linux only.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605737
base-commit: a39fe55bcd9694bec71f5370aa6f32cbdcce3bc9
