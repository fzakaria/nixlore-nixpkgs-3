From: "Ruixi-rebirth" <Ruixi-rebirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] binance: init at 2.6.1
Date: Fri, 18 Dec 2026 16:32:01 +0000
Message-ID: <604289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218163201.Y8ghmZBNj3lnvMBLOaW99NIOAFTUD-rmNUzEhSg04aM@z>

Add the Binance desktop client (`2.6.1`) packaged from the upstream Linux `.deb` release.

Homepage: https://www.binance.com

- Packaged under `pkgs/by-name/bi/binance/package.nix` for `x86_64-linux`
- Disabled built-in auto-update (`app-update.yml` and `package-type`)
- Wrapped with Wayland/Ozone and input method flags, plus `commandLineArgs`

> Related to #302179
>
> Note: upstream `2.6.1` now bundles `Electron/42.3.3`, a major bump from `26.6.10` mentioned in #302179, though Electron 42 recently reached EOL (2026-10-20).
>
> ```console
>by-name/bi/binance master 󱄅 
>❯ ls 
>package.nix  result
>
>by-name/bi/binance master 󱄅 
>❯ strings ./result/lib/binance/binance | grep -m1 -oE 'Electron/[0-9]+\.[0-9]+\.[0-9]+'
>Electron/42.3.3
> ```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604289
base-commit: 63eac685f2beb6e28e96bc91d3ae71005c374ffb
