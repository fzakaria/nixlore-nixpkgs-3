From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Mon, 21 Dec 2026 22:08:43 +0000
Message-ID: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220843.O_mFn0qiDXMq3EcXi64oUumyOJQ1mn1r311Az4YnerQ@z>

This PR adds packages and NixOS modules for the self-hostable services of [Tangled](https://tangled.org), the code hosting platform based on ATProto. All three are built from [tangled.org/core](https://tangled.org/tangled.org/core) at `v1.20.2`:

  - `tangled-knot`: the git server that stores repositories (`knot-server`), plus `knot-migrate` for moving from the old Go knot. Module: `services.tangled-knot`.
  - `tangled-bobbin`: the network index behind the Tangled API. It reuses knot's source and vendored crates, since both come from the same Cargo workspace and release. Module: `services.tangled-bobbin`.
  - `tangled-spindle`: the CI runner, with the Docker/Nixery engine. Module: `services.tangled-spindle`. It links `hydrant-ffi`, a static library from [ptr.pet/hydrant](https://tangled.org/ptr.pet/hydrant), which is packaged in the same commit and pinned to the commit spindle's  `go.mod` requires.

The modules are adapted from upstream's own modules to follow nixpkgs conventions: `mkPackageOption`, `openFirewall` off by default, freeform `settings`, secrets through `environmentFile`, and systemd hardening.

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
base-commit: 053ad506fb3ba97b02ead675d95432790c2f7dd6
