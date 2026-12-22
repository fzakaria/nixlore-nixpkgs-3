From: "EntropyRoot" <EntropyRoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cfssl: set default on ca and caKey options
Date: Tue, 22 Dec 2026 22:25:32 +0000
Message-ID: <606173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606173
X-GitHub-Login: EntropyRoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222222532.pEyWBO4wKxsrNYs-qrkc6OLZtLXkJawnb52VWKxA_YI@z>

`services.cfssl.ca` and `services.cfssl.caKey` declared [`defaultText` without `default`](https://github.com/NixOS/nixpkgs/blob/124239c7d93580d6d944dc7f377637e4b21b0ef6/nixos/modules/services/security/cfssl.nix#L42-L52). Evaluating either option failed when CFSSL was disabled.
Move the defaults from the [`lib.mkDefault` block](https://github.com/NixOS/nixpkgs/blob/124239c7d93580d6d944dc7f377637e4b21b0ef6/nixos/modules/services/security/cfssl.nix#L230-L233) under [`lib.mkIf cfg.enable`](https://github.com/NixOS/nixpkgs/blob/124239c7d93580d6d944dc7f377637e4b21b0ef6/nixos/modules/services/security/cfssl.nix#L168) directly onto the [`lib.mkOption` declarations](https://github.com/NixOS/nixpkgs/blob/a6a82baef252190234db2ed4ba6bd5e939d93a66/nixos/modules/services/security/cfssl.nix#L42-L54). [`ExecStart`](https://github.com/NixOS/nixpkgs/blob/a6a82baef252190234db2ed4ba6bd5e939d93a66/nixos/modules/services/security/cfssl.nix#L194-L204) is unchanged.
Use `config.services.cfssl.dataDir` instead of `cfg.dataDir` in `defaultText` so the docs are self-contained, and drop the optional `file:` prefix to match the actual `caKey` default.

Fixes #605208

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests]. Verified `config.services.cfssl.ca` and `caKey` with `enable = false` and `true`. Checked `options` and `manualHTML`. `nixosTests.cfssl` and `nixfmt --check` passed.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606173
base-commit: 0ecbabcd1b101212c5aa9c0754155d2e3912975a
